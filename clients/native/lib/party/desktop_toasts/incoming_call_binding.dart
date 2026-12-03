import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_voice_calls_provider.dart';
import 'package:fluxer_app/features/voice/utils/callkit/incoming_call_actions.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';
import 'package:fluxer_app/party/desktop_toasts/taskbar_attention.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

/// How many times the taskbar button flashes for a new call. Windows then
/// keeps it highlighted until Party is activated or the ring stops.
const int kPartyCallFlashCount = 3;

/// Whether this device shows call alerts outside the window (Windows).
bool get _callAlertsSupported =>
    defaultTargetPlatform == TargetPlatform.windows;

/// How a ringing call reaches the player right now; see [decideCallAlert].
final Provider<CallAlertDecision>
partyCallAlertDecisionProvider = Provider<CallAlertDecision>((Ref ref) {
  final bool supported = _callAlertsSupported;
  final StreamerModeState streamer = ref.watch(streamerModeProvider);
  return decideCallAlert(
    pending: ref.watch(pendingIncomingVoiceChannelIdsProvider).isNotEmpty,
    attention: ref.watch(windowAttentionProvider),
    streamerDisablesNotifications: streamer.shouldDisableNotifications,
    hidePersonalInfo: streamer.shouldHidePersonalInformation,
    callToastEnabled:
        supported && ref.watch(partySettingProvider(kPartyCallToastEnabled)),
    flashEnabled:
        supported && ref.watch(partySettingProvider(kPartyCallFlashEnabled)),
  );
}, name: 'partyCallAlertDecision');

final NotifierProvider<PartyCallVisualFailures, Set<String>>
partyCallVisualFailuresProvider =
    NotifierProvider<PartyCallVisualFailures, Set<String>>(
      PartyCallVisualFailures.new,
      name: 'partyCallVisualFailures',
    );

/// Calls whose planned notification and flash both failed to reach the
/// player, so the ring guard must not count on them.
class PartyCallVisualFailures extends Notifier<Set<String>> {
  @override
  Set<String> build() => const <String>{};

  /// Records that nothing visible reached the player for [channelId].
  void markFailed(String channelId) {
    if (!state.contains(channelId)) {
      state = <String>{...state, channelId};
    }
  }

  /// Forgets calls that stopped ringing.
  void retain(Iterable<String> pending) {
    final Set<String> next = state.intersection(pending.toSet());
    if (next.length != state.length) {
      state = next;
    }
  }
}

/// Whether Party's own ring may loop now; the guard in upstream's incoming
/// ring binding. See [incomingCallRingAllowed]: the ring is only skipped
/// under streamer mode, with "Ring for calls in streamer mode" off, while a
/// notification or flash reaches the player for every ringing call.
final Provider<bool> partyIncomingRingAllowedProvider = Provider<bool>((
  Ref ref,
) {
  final bool streamerDisablesSounds = ref.watch(
    streamerModeProvider.select((StreamerModeState s) => s.shouldDisableSounds),
  );
  if (!streamerDisablesSounds) {
    return true;
  }
  final bool ringInStreamerMode = ref.watch(
    partySettingProvider(kPartyRingInStreamerMode),
  );
  if (ringInStreamerMode) {
    return true;
  }
  // The visual is only promised while the binding that delivers it runs.
  ref.watch(partyIncomingCallToastBindingProvider);
  final List<String> pending = ref.watch(
    pendingIncomingVoiceChannelIdsProvider,
  );
  final CallAlertDecision decision = ref.watch(partyCallAlertDecisionProvider);
  final Set<String> failed = ref.watch(partyCallVisualFailuresProvider);
  final bool visualDelivered =
      decision.visual &&
      pending.isNotEmpty &&
      pending.every((String id) => !failed.contains(id));
  return incomingCallRingAllowed(
    streamerDisablesSounds: streamerDisablesSounds,
    ringInStreamerMode: ringInStreamerMode,
    visualDelivered: visualDelivered,
  );
}, name: 'partyIncomingRingAllowed');

/// What the call notification's buttons do. Overridable in tests.
class PartyCallToastActions {
  const PartyCallToastActions({
    required this.reveal,
    required this.answer,
    required this.decline,
  });

  /// Brings Party's window forward (only after the player clicked).
  final void Function() reveal;

  /// Answers the call in a channel.
  final Future<void> Function(String channelId) answer;

  /// Declines the call in a channel.
  final Future<void> Function(String channelId) decline;
}

final Provider<PartyCallToastActions> partyCallToastActionsProvider =
    Provider<PartyCallToastActions>(
      (Ref ref) => PartyCallToastActions(
        reveal: revealDesktopMainWindow,
        answer: (String channelId) =>
            executeAcceptIncomingVoiceCallCore(ref, channelId),
        decline: (String channelId) =>
            executeDeclineIncomingVoiceCallFromCallKit(ref, channelId),
      ),
      name: 'partyCallToastActions',
    );

/// The caller shown on the notification for a call in a channel: the DM's
/// name or the channel's, null when unknown. Overridable in tests.
final Provider<String? Function(String channelId)> partyCallerNameProvider =
    Provider<String? Function(String channelId)>((Ref ref) {
      return (String channelId) {
        final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
        final DmConversation? dm = findDmById(
          ref.read(dmViewModelProvider).conversations,
          channelId,
        );
        if (dm != null) {
          return dmConversationDisplayName(l10n, dm);
        }
        final Channel? channel = ref.read(channelByIdProvider(channelId)).value;
        final String? name = channel?.name;
        return name == null || name.isEmpty ? null : name;
      };
    }, name: 'partyCallerName');

/// Shows ringing calls outside the window: a Windows call notification
/// with Answer and Decline, and a taskbar flash. Both go away when the call
/// stops ringing or the player looks at Party.
class PartyIncomingCallAlerts {
  PartyIncomingCallAlerts(
    this._ref, {
    required this.enabled,
    LocalPushNotifications? notifications,
  }) : _notifications = notifications ?? LocalPushNotifications();

  final Ref _ref;
  final LocalPushNotifications _notifications;

  /// False off Windows: then nothing is shown.
  final bool enabled;

  final Set<String> _toasted = <String>{};
  Set<String> _flashedFor = <String>{};

  /// The calls with a notification on screen.
  @visibleForTesting
  Set<String> get toasted => Set<String>.unmodifiable(_toasted);

  /// Brings what is shown in line with the ringing calls and the decision.
  void sync() {
    if (!enabled) {
      return;
    }
    final List<String> pending = _ref.read(
      pendingIncomingVoiceChannelIdsProvider,
    );
    final CallAlertDecision decision = _ref.read(
      partyCallAlertDecisionProvider,
    );
    final PartyCallVisualFailures failures = _ref.read(
      partyCallVisualFailuresProvider.notifier,
    )..retain(pending);

    for (final String id in _toasted.toList()) {
      if (!decision.toast || !pending.contains(id)) {
        _toasted.remove(id);
        unawaited(_notifications.cancelIds(<int>[partyCallToastId(id)]));
      }
    }

    final TaskbarAttention taskbar = _ref.read(taskbarAttentionProvider);
    if (decision.flash) {
      if (pending.any((String id) => !_flashedFor.contains(id))) {
        taskbar.flash(kPartyCallFlashCount);
      }
      _flashedFor = pending.toSet();
    } else {
      _flashedFor = <String>{};
      taskbar.stopFlash();
    }
    final bool flashing = decision.flash && taskbar.flashing;

    for (final String id in pending) {
      if (decision.toast) {
        if (_toasted.add(id)) {
          unawaited(_show(id, redact: decision.redact, flashing: flashing));
        }
      } else if (decision.flash && !flashing) {
        failures.markFailed(id);
      }
    }
  }

  Future<void> _show(
    String channelId, {
    required bool redact,
    required bool flashing,
  }) async {
    bool shown = false;
    try {
      final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
      final String? caller = redact
          ? null
          : _ref.read(partyCallerNameProvider)(channelId);
      shown = await _notifications.showDesktopIncomingCall(
        id: partyCallToastId(channelId),
        channelId: channelId,
        title: caller ?? l10n.partyCallToastIncoming,
        body: l10n.partyCallToastBody(
          _ref.read(instanceRuntimeConfigProvider).productName,
        ),
        answerLabel: l10n.partyCallToastAnswer,
        declineLabel: l10n.partyCallToastDecline,
      );
    } on Object catch (error, stackTrace) {
      talker.error('[CallToast] show failed', error, stackTrace);
    }
    if (!_ref.mounted) {
      return;
    }
    if (!shown) {
      _toasted.remove(channelId);
      if (!flashing) {
        _ref
            .read(partyCallVisualFailuresProvider.notifier)
            .markFailed(channelId);
      }
      return;
    }
    // The call stopped ringing, or the player came back, while it showed.
    final bool stillWanted =
        _ref.read(partyCallAlertDecisionProvider).toast &&
        _ref.read(pendingIncomingVoiceChannelIdsProvider).contains(channelId);
    if (!stillWanted || !_toasted.contains(channelId)) {
      _toasted.remove(channelId);
      unawaited(_notifications.cancelIds(<int>[partyCallToastId(channelId)]));
    }
  }

  /// Handles a click on the call notification or one of its buttons.
  void handle(PartyCallToastResponse response) {
    final PartyCallToastActions actions = _ref.read(
      partyCallToastActionsProvider,
    );
    final bool ringing = _ref
        .read(pendingIncomingVoiceChannelIdsProvider)
        .contains(response.channelId);
    switch (response.action) {
      case PartyCallToastAction.answer:
        // Reveal first: a P2P or encrypted call may ask for consent in the
        // window.
        actions.reveal();
        if (ringing) {
          unawaited(_guard(actions.answer(response.channelId)));
        }
      case PartyCallToastAction.decline:
        if (ringing) {
          unawaited(_guard(actions.decline(response.channelId)));
        }
      case PartyCallToastAction.open:
        actions.reveal();
    }
  }

  Future<void> _guard(Future<void> action) async {
    try {
      await action;
    } on Object catch (error, stackTrace) {
      talker.error('[CallToast] action failed', error, stackTrace);
    }
  }
}

/// The [PartyIncomingCallAlerts] of the signed-in session. Kept running by
/// [partyCallAlertsShellBindingProvider].
final Provider<PartyIncomingCallAlerts> partyIncomingCallToastBindingProvider =
    Provider<PartyIncomingCallAlerts>((Ref ref) {
      final bool enabled = _callAlertsSupported;
      final PartyIncomingCallAlerts alerts = PartyIncomingCallAlerts(
        ref,
        enabled: enabled,
      );
      if (!enabled) {
        return alerts;
      }
      try {
        final LocalPushNotifications notifications = LocalPushNotifications();
        final void Function(PartyCallToastResponse) handler = alerts.handle;
        notifications.onDesktopCallAction = handler;
        unawaited(notifications.ensureInitialized());
        ref
          ..onDispose(() {
            if (identical(notifications.onDesktopCallAction, handler)) {
              notifications.onDesktopCallAction = null;
            }
          })
          ..listen<List<String>>(
            pendingIncomingVoiceChannelIdsProvider,
            (List<String>? _, List<String> _) => alerts.sync(),
          )
          ..listen<CallAlertDecision>(
            partyCallAlertDecisionProvider,
            (CallAlertDecision? _, CallAlertDecision _) => alerts.sync(),
          );
        // Not during this build: a sync may record a failed visual, and a
        // provider must not change another while it is built.
        scheduleMicrotask(() {
          if (ref.mounted) {
            alerts.sync();
          }
        });
      } on Object catch (error, stackTrace) {
        talker.error('[CallToast] binding failed', error, stackTrace);
      }
      return alerts;
    }, name: 'partyIncomingCallToastBinding');

/// Keeps the call alerts and the ring guard running while the signed-in
/// shell is mounted. Registered in `partyShellBindings`: a provider that is
/// only read stops hearing the changes it listens to, and the ring binding
/// (a startup binding) must hear the guard change when the player looks at
/// Party or a notification fails to show.
final Provider<void> partyCallAlertsShellBindingProvider = Provider<void>((
  Ref ref,
) {
  ref
    ..watch(partyIncomingCallToastBindingProvider)
    ..listen<bool>(partyIncomingRingAllowedProvider, (bool? _, bool _) {});
}, name: 'partyCallAlertsShellBinding');
