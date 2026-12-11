import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

/// Reads whether the player may join a voice channel.
typedef PartyVoiceEligibilityReader =
    Future<VoiceJoinEligibility> Function(WidgetRef ref, String channelId);

/// Loads a guild channel by id; null when it is unknown.
typedef PartyChannelLoader =
    Future<Channel?> Function(WidgetRef ref, String channelId);

/// Joins [channel] after the switcher has closed. [container] was captured
/// while the switcher was still open, for navigation once [context] is gone.
typedef PartyVoiceJoiner =
    Future<void> Function({
      required BuildContext context,
      required WidgetRef ref,
      required ProviderContainer container,
      required String guildId,
      required Channel channel,
    });

/// Party's copy of upstream's private `_readVoiceJoinEligibility`.
Future<VoiceJoinEligibility> partyReadVoiceEligibility(
  WidgetRef ref,
  String channelId,
) async {
  final ProviderSubscription<Future<VoiceJoinEligibility>> subscription = ref
      .listenManual(voiceJoinEligibilityProvider(channelId).future, (_, _) {});
  try {
    return await subscription.read();
  } finally {
    subscription.close();
  }
}

/// Joins through upstream's public join, which still asks first when the
/// player turned on "confirm before joining voice channels", then opens the
/// channel the way upstream's own voice join does. It does not go through
/// `openGuildChannelContent`, which would try to join a second time.
Future<void> partyDefaultVoiceJoiner({
  required BuildContext context,
  required WidgetRef ref,
  required ProviderContainer container,
  required String guildId,
  required Channel channel,
}) async {
  final VoiceJoinResult result = await joinVoiceChannelWithConfirmation(
    ref: ref,
    context: context,
    guildId: guildId,
    channelId: channel.id,
    channel: channel,
  );
  if (!result.shouldOpenChannel) {
    return;
  }
  final String path = RoutePaths.guildChannel(guildId, channel.id);
  switchChatAheadOfNavigation(container, channel);
  if (context.mounted) {
    navigateToContent(context, path);
    return;
  }
  navigateToContentViaContainer(container, path);
}

/// What Ctrl+Enter on a voice row runs: [joinVoiceFromQuickSwitcher].
typedef PartyQuickSwitcherJoinAction =
    Future<void> Function({
      required BuildContext context,
      required WidgetRef ref,
      required QuickSwitcherVoiceChannelResult result,
      required VoidCallback onClose,
      required void Function(String message) announce,
    });

Future<void> _defaultJoinAction({
  required BuildContext context,
  required WidgetRef ref,
  required QuickSwitcherVoiceChannelResult result,
  required VoidCallback onClose,
  required void Function(String message) announce,
}) => joinVoiceFromQuickSwitcher(
  context: context,
  ref: ref,
  result: result,
  onClose: onClose,
  announce: announce,
);

/// The Ctrl+Enter join; overridden in widget tests.
final Provider<PartyQuickSwitcherJoinAction>
partyQuickSwitcherJoinActionProvider = Provider<PartyQuickSwitcherJoinAction>(
  (Ref ref) => _defaultJoinAction,
  name: 'partyQuickSwitcherJoinAction',
);

bool _joinInFlight = false;

/// Clears the in-flight guard between tests.
@visibleForTesting
void debugResetPartyQuickSwitcherJoin() {
  _joinInFlight = false;
}

/// Ctrl+Enter on a voice row. Every slow check runs while the switcher is
/// still open; when the channel cannot be joined the switcher stays open
/// and [announce] says so. Otherwise it closes the switcher, then joins.
/// A second call while one is still checking returns at once.
Future<void> joinVoiceFromQuickSwitcher({
  required BuildContext context,
  required WidgetRef ref,
  required QuickSwitcherVoiceChannelResult result,
  required VoidCallback onClose,
  required void Function(String message) announce,
  PartyVoiceEligibilityReader readEligibility = partyReadVoiceEligibility,
  PartyChannelLoader loadChannel = loadGuildChannelById,
  PartyVoiceJoiner joiner = partyDefaultVoiceJoiner,
}) async {
  if (_joinInFlight) {
    return;
  }
  _joinInFlight = true;
  final Future<void> join;
  try {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ProviderContainer container = ref.container;
    bool canJoin;
    try {
      canJoin = (await readEligibility(ref, result.channelId)).canJoin;
    } on Object {
      canJoin = false;
    }
    Channel? channel;
    if (canJoin) {
      try {
        channel = await loadChannel(ref, result.channelId);
      } on Object {
        channel = null;
      }
    }
    if (!canJoin || channel == null) {
      announce(l10n.partyQuickSwitcherVoiceJoinUnavailable(result.title));
      return;
    }
    if (!context.mounted) {
      return;
    }
    onClose();
    join = joiner(
      context: context,
      ref: ref,
      container: container,
      guildId: result.guildId,
      channel: channel,
    );
  } finally {
    _joinInFlight = false;
  }
  await join;
}
