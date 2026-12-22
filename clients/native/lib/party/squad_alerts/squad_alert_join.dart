import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart'
    show switchChatAheadOfNavigation;
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_binding.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_presenter.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_text.dart';

/// How long the Join button of a notification works. After that the player
/// meant something else: the squad may be long gone.
const Duration kSquadJoinMaxAge = Duration(minutes: 10);

/// Joins a server voice channel from an alert.
typedef SquadJoinAction =
    Future<void> Function({required String guildId, required String channelId});

/// The slow or outside steps of a join, replaceable in tests.
@immutable
class SquadJoinSteps {
  const SquadJoinSteps({
    required this.loadChannel,
    required this.canJoin,
    required this.join,
    required this.open,
  });

  /// The real steps, reading through [ref].
  factory SquadJoinSteps.live(Ref ref) => SquadJoinSteps(
    loadChannel: (String channelId) async {
      final db.Channel? row = await ref
          .read(fluxerDatabaseProvider)
          .channelDao
          .getChannelById(channelId);
      return row == null ? null : Channel.fromRow(row);
    },
    canJoin: (String channelId) async {
      // The provider is autoDispose: keep it listened to until it answers.
      final ProviderSubscription<Future<VoiceJoinEligibility>> subscription =
          ref.container.listen(
            voiceJoinEligibilityProvider(channelId).future,
            (_, _) {},
          );
      try {
        return (await subscription.read()).canJoin;
      } finally {
        subscription.close();
      }
    },
    join: (Channel channel) async {
      final BuildContext? context = rootNavigatorKey.currentContext;
      if (context == null || !context.mounted) {
        return VoiceJoinResult.cancelled;
      }
      return await joinVoiceChannelWithConfirmation(
        context: context,
        guildId: channel.guildId,
        channelId: channel.id,
        channel: channel,
      );
    },
    open:
        ({
          required String guildId,
          required String channelId,
          Channel? channel,
        }) {
          if (channel != null) {
            switchChatAheadOfNavigation(ref.container, channel);
          }
          navigateToContentViaContainer(
            ref.container,
            RoutePaths.guildChannel(guildId, channelId),
          );
        },
  );

  /// The channel as this device knows it; null when it does not.
  final Future<Channel?> Function(String channelId) loadChannel;

  final Future<bool> Function(String channelId) canJoin;

  /// Upstream's own join, with every question it asks.
  final Future<VoiceJoinResult> Function(Channel channel) join;

  /// Shows the channel without joining it.
  final void Function({
    required String guildId,
    required String channelId,
    Channel? channel,
  })
  open;
}

final Provider<SquadJoinSteps> squadJoinStepsProvider =
    Provider<SquadJoinSteps>(SquadJoinSteps.live, name: 'squadJoinSteps');

/// Runs one join at a time, however often Join is pressed.
class SquadJoiner {
  SquadJoiner(this._ref);

  final Ref _ref;
  bool _inFlight = false;

  Future<void> call({
    required String guildId,
    required String channelId,
  }) async {
    if (_inFlight) {
      return;
    }
    _inFlight = true;
    try {
      await _join(guildId, channelId);
    } on Object catch (error, stackTrace) {
      talker.error('[SquadAlerts] join failed', error, stackTrace);
    } finally {
      _inFlight = false;
    }
  }

  Future<void> _join(String guildId, String channelId) async {
    final SquadJoinSteps steps = _ref.read(squadJoinStepsProvider);
    final String? accountId = accountUserIdOrNull(_ref);
    bool sameAccount() =>
        _ref.mounted && accountUserIdOrNull(_ref) == accountId;

    if (_ref
        .read(voiceSessionProvider)
        .isInCall(channelId: channelId, guildId: guildId)) {
      steps.open(guildId: guildId, channelId: channelId);
      return;
    }
    Channel? channel;
    bool joinable = false;
    try {
      channel = await steps.loadChannel(channelId);
      joinable = channel != null && await steps.canJoin(channelId);
    } on Object catch (error, stackTrace) {
      talker.warning('[SquadAlerts] join check failed', error, stackTrace);
    }
    if (!sameAccount()) {
      return;
    }
    if (channel == null || !joinable) {
      steps.open(guildId: guildId, channelId: channelId, channel: channel);
      _showUnavailable(channel);
      return;
    }
    final VoiceJoinResult result = await steps.join(channel);
    if (sameAccount() && result.shouldOpenChannel) {
      steps.open(guildId: guildId, channelId: channelId, channel: channel);
    }
  }

  void _showUnavailable(Channel? channel) {
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    final String name = cleanSquadName(
      channel?.name ?? '',
      max: kSquadPlaceNameMax,
    );
    final bool named =
        name.isNotEmpty &&
        !_ref.read(streamerModeProvider).shouldHidePersonalInformation;
    _ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: named
                ? l10n.partySquadAlertCannotJoin(name)
                : l10n.partySquadAlertCannotJoinUnnamed,
            variant: FluxerToastVariant.warning,
          ),
        );
  }
}

/// What Join does, from the notification and from the toast.
final Provider<SquadJoinAction> squadJoinActionProvider =
    Provider<SquadJoinAction>(
      (Ref ref) => SquadJoiner(ref).call,
      name: 'squadJoinAction',
    );

/// Handles a click on the Join button of a squad notification. Returns false
/// when it must not join, so that the usual path opens the channel instead
/// (and switches account if needed): an old notification, or one from before
/// a restart, must never drop someone into voice.
bool handleSquadJoinTap(Ref ref, Map<String, String> payload) {
  final String? guildId = payload['guild_id'];
  final String? channelId = payload['channel_id'];
  final String? target = payload['target_user_id'];
  final int? issuedAtMs = int.tryParse(payload[kSquadIssuedAtKey] ?? '');
  if (guildId == null ||
      guildId.isEmpty ||
      channelId == null ||
      channelId.isEmpty ||
      target == null ||
      target.isEmpty ||
      issuedAtMs == null) {
    return false;
  }
  final int ageMs =
      ref.read(squadAlertClockProvider)().millisecondsSinceEpoch - issuedAtMs;
  if (ageMs < 0 || ageMs > kSquadJoinMaxAge.inMilliseconds) {
    return false;
  }
  if (target != accountUserIdOrNull(ref) ||
      rootNavigatorKey.currentContext == null ||
      !ref.read(gatewayReadyProvider)) {
    return false;
  }
  unawaited(
    ref.read(squadJoinActionProvider)(guildId: guildId, channelId: channelId),
  );
  return true;
}
