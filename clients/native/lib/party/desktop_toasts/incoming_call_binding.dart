import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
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
import 'package:fluxer_app/party/attention/window_attention.dart';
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

/// [decideCallAlert] over its inputs, read with [get] (`ref.watch` in a
/// provider, `ref.read` in a listener).
///
/// The binding and the ring guard compute it from the inputs rather than
/// reading [partyCallAlertDecisionProvider]: inside a listener of the
/// ringing calls, that provider can still hold the value from before the
/// call arrived.
CallAlertDecision _currentCallAlert(T Function<T>(ProviderListenable<T>) get) {
  final bool supported = _callAlertsSupported;
  final StreamerModeState streamer = get(streamerModeProvider);
  return decideCallAlert(
    pending: get(pendingIncomingVoiceChannelIdsProvider).isNotEmpty,
    attention: get(windowAttentionProvider),
    streamerDisablesNotifications: streamer.shouldDisableNotifications,
    hidePersonalInfo: streamer.shouldHidePersonalInformation,
    callToastEnabled:
        supported && get(partySettingProvider(kPartyCallToastEnabled)),
    flashEnabled:
        supported && get(partySettingProvider(kPartyCallFlashEnabled)),
  );
}

/// How a ringing call reaches the player right now; see [decideCallAlert].
final Provider<CallAlertDecision> partyCallAlertDecisionProvider =
    Provider<CallAlertDecision>(
      (Ref ref) => _currentCallAlert(ref.watch),
      name: 'partyCallAlertDecision',
    );

final NotifierProvider<PartyCallVisualOutcomes, Map<String, bool>>
partyCallVisualOutcomesProvider =
    NotifierProvider<PartyCallVisualOutcomes, Map<String, bool>>(
      PartyCallVisualOutcomes.new,
      name: 'partyCallVisualOutcomes',
    );

/// Per ringing call, whether a visual the ring guard can count on reached
/// the player: true once its taskbar flash was shown on a visible taskbar
/// button, false when it was not (no flash, the window hidden to the tray,
/// or Party focused when the call arrived, so the ring plays as usual). The
/// first outcome of a call is kept until it stops ringing, so the ring does
/// not start or stop as the player moves between the game and Party.
///
/// A call notification alone does not count: Windows can hold it back
/// silently while a game runs (Focus Assist), and the plugin cannot tell.
class PartyCallVisualOutcomes extends Notifier<Map<String, bool>> {
  @override
  Map<String, bool> build() => const <String, bool>{};

  /// Records the outcome for [channelId] unless one is already recorded.
  void settle(String channelId, {required bool delivered}) {
    if (!state.containsKey(channelId)) {
      state = <String, bool>{...state, channelId: delivered};
    }
  }

  /// Forgets calls that stopped ringing.
  void retain(Iterable<String> pending) {
    final Set<String> keep = pending.toSet();
    if (state.keys.every(keep.contains)) {
      return;
    }
    state = <String, bool>{
      for (final MapEntry<String, bool> entry in state.entries)
        if (keep.contains(entry.key)) entry.key: entry.value,
    };
  }
}

/// Whether Party's own ring may loop now; the guard in upstream's incoming
/// ring binding. See [incomingCallRingAllowed]: the ring is only skipped
/// under streamer mode, with "Ring for calls in streamer mode" off, while
/// every ringing call got a visible taskbar flash
/// ([partyCallVisualOutcomesProvider]).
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
  final Map<String, bool> outcomes = ref.watch(partyCallVisualOutcomesProvider);
  final CallAlertDecision decision = _currentCallAlert(ref.watch);
  // A call the binding has not handled yet (it does so in the same event)
  // is expected to flash when the decision says so; a flash that cannot be
  // seen then records false and the ring starts. This keeps the ring from
  // starting for an instant before the flash.
  final bool visualDelivered =
      pending.isNotEmpty &&
      pending.every((String id) => outcomes[id] ?? decision.flash);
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
/// with Accept and Reject, and a taskbar flash. Both go away when the call
/// stops ringing or the player looks at Party, and do not come back for a
/// call the player already saw in Party.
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
  final Set<String> _flashedFor = <String>{};

  /// Calls whose notification on screen names the caller. When "Hide
  /// personal information" turns on mid-ring they are shown again, redacted,
  /// under the same id: Windows replaces a notification in place, so there
  /// is no cancel that could race the new one and leave nothing on screen.
  final Set<String> _named = <String>{};

  /// Calls that rang while Party was focused: the player saw the in-window
  /// call sheet, so leaving Party does not alert them again.
  final Set<String> _seen = <String>{};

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
    final CallAlertDecision decision = _currentCallAlert(_ref.read);
    final bool focused =
        _ref.read(windowAttentionProvider) == WindowAttention.focused;
    final PartyCallVisualOutcomes outcomes = _ref.read(
      partyCallVisualOutcomesProvider.notifier,
    )..retain(pending);
    _seen.retainAll(pending);
    _flashedFor.retainAll(pending);
    if (focused) {
      _seen.addAll(pending);
    }

    for (final String id in _toasted.toList()) {
      if (!decision.toast || !pending.contains(id)) {
        _toasted.remove(id);
        unawaited(_notifications.cancelIds(<int>[partyCallToastId(id)]));
      }
    }
    _named.retainAll(_toasted);
    if (decision.toast && decision.redact) {
      for (final String id in _named.toList()) {
        _named.remove(id);
        unawaited(_show(id, redact: true, replacing: true));
      }
    }

    final List<String> fresh = <String>[
      for (final String id in pending)
        if (!_seen.contains(id)) id,
    ];

    final TaskbarAttention taskbar = _ref.read(taskbarAttentionProvider);
    if (decision.flash) {
      final List<String> unflashed = <String>[
        for (final String id in fresh)
          if (!_flashedFor.contains(id)) id,
      ];
      if (unflashed.isNotEmpty) {
        final bool visible = taskbar.flash(kPartyCallFlashCount);
        _flashedFor.addAll(unflashed);
        for (final String id in unflashed) {
          outcomes.settle(id, delivered: visible);
        }
      }
    } else {
      taskbar.stopFlash();
    }
    // Focused, or no flash wanted: nothing the guard can count on.
    for (final String id in pending) {
      if (focused || !decision.flash) {
        outcomes.settle(id, delivered: false);
      }
    }

    if (decision.toast) {
      for (final String id in fresh) {
        if (_toasted.add(id)) {
          unawaited(_show(id, redact: decision.redact));
        }
      }
    }
  }

  /// Shows the notification for [channelId]. [replacing] is true when it
  /// re-shows, redacted, a notification that named the caller.
  Future<void> _show(
    String channelId, {
    required bool redact,
    bool replacing = false,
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
        title: caller ?? l10n.incomingVoiceCallLabel,
        body: l10n.partyCallToastBody(
          _ref.read(instanceRuntimeConfigProvider).productName,
        ),
        answerLabel: l10n.incomingVoiceCallAccept,
        declineLabel: l10n.incomingVoiceCallDecline,
      );
    } on Object catch (error, stackTrace) {
      talker.error('[CallToast] show failed', error, stackTrace);
    }
    if (!_ref.mounted) {
      return;
    }
    if (!shown) {
      // The ring guard never counted on it; try again on the next change.
      _toasted.remove(channelId);
      if (replacing) {
        // The one that names the caller must not stay up instead.
        unawaited(_notifications.cancelIds(<int>[partyCallToastId(channelId)]));
      }
      return;
    }
    // The call stopped ringing, or the player came back, while it showed.
    final bool stillWanted =
        _currentCallAlert(_ref.read).toast &&
        _ref.read(pendingIncomingVoiceChannelIdsProvider).contains(channelId);
    if (!stillWanted || !_toasted.contains(channelId)) {
      _toasted.remove(channelId);
      unawaited(_notifications.cancelIds(<int>[partyCallToastId(channelId)]));
      return;
    }
    if (!redact) {
      if (_currentCallAlert(_ref.read).redact) {
        // Hiding turned on while it showed; the sync then did not know it
        // named the caller.
        unawaited(_show(channelId, redact: true, replacing: true));
      } else {
        _named.add(channelId);
      }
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
          )
          // The decision can stay the same while focus changes (both
          // switches off); the calls seen in Party still need recording.
          ..listen<WindowAttention>(
            windowAttentionProvider,
            (WindowAttention? _, WindowAttention _) => alerts.sync(),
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
/// (a startup binding) must hear the guard change when a flash cannot be
/// seen.
final Provider<void> partyCallAlertsShellBindingProvider = Provider<void>((
  Ref ref,
) {
  ref
    ..watch(partyIncomingCallToastBindingProvider)
    ..listen<bool>(partyIncomingRingAllowedProvider, (bool? _, bool _) {});
}, name: 'partyCallAlertsShellBinding');
