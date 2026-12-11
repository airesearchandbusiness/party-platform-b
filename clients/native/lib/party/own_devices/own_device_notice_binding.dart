import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/own_devices/own_device_conflict.dart';
import 'package:fluxer_app/party/own_devices/own_device_disconnect.dart';
import 'package:fluxer_app/party/own_devices/own_device_playback_guard.dart';
import 'package:fluxer_dart/gateway.dart';

/// How long the notice stays up: long enough to be seen between rounds.
const Duration kPartyOwnDeviceNoticeDuration = Duration(seconds: 10);

/// How long "Leave there" waits for the other connection to leave the
/// voice-state list before saying it failed. Matches upstream's own wait
/// after "Switch to this device".
final Provider<Duration> partyOwnDeviceConfirmTimeoutProvider =
    Provider<Duration>(
      (Ref ref) => const Duration(seconds: 3),
      name: 'partyOwnDeviceConfirmTimeoutProvider',
    );

/// The call this device is in, as far as the notice cares.
typedef _CallInputs = ({
  bool connected,
  bool reconnecting,
  String? guildId,
  String? channelId,
  String? connectionId,
});

_CallInputs _callInputs(VoiceSessionState s) => (
  // An app recovery reconnect clears isConnected while it runs; it is still
  // the same call, so it must not forget the devices already answered.
  connected: s.isConnected || s.isReconnecting,
  reconnecting: s.isReconnecting,
  guildId: s.guildId,
  channelId: s.channelId,
  connectionId: s.activeConnectionId,
);

/// The guild channel's name for the notice, or null (a DM, unnamed, not
/// loaded yet).
final Provider<String?> _ownDeviceChannelNameProvider = Provider<String?>((
  Ref ref,
) {
  final (String? guildId, String? channelId) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.guildId, s.channelId),
    ),
  );
  if (guildId == null || channelId == null || channelId.isEmpty) {
    return null;
  }
  return ref.watch(
    channelByIdProvider(channelId).select((AsyncValue<Channel?> value) {
      final String? name = value.value?.name.trim();
      return name == null || name.isEmpty ? null : name;
    }),
  );
}, name: '_ownDeviceChannelNameProvider');

/// Shell binding: when this device is in a call and the player joins the
/// same call on another device, shows one notice, "You're also in #squad on
/// another device. Party isn't playing it here.", with "Leave there", which
/// disconnects the other connection through the gateway. If it is still
/// listed after [partyOwnDeviceConfirmTimeoutProvider], or the request
/// cannot be sent, upstream's "Couldn't disconnect your other devices"
/// message replaces it.
///
/// No notice for devices that were already in the call when this one
/// joined (upstream's join prompt asked on this device), while reconnecting,
/// or with upstream's "suppress new device alerts" on.
final Provider<void> partyOwnDeviceNoticeBindingProvider = Provider<void>((
  Ref ref,
) {
  Set<String> seen = <String>{};
  String? callKey;
  FluxerToast? shown;
  Set<String> shownIds = <String>{};
  Timer? confirmTimer;
  Set<String> confirmIds = <String>{};
  bool disposed = false;

  // Kept only for onDispose, where ref can no longer be read.
  final Toast disposeToasts = ref.read(toastProvider.notifier);
  Toast toasts() => ref.read(toastProvider.notifier);
  // Not readAccountUserId: that throws without a signed-in user, and a
  // binding's build must not throw.
  final String? accountUserId = accountUserIdOrNull(ref);

  void hideNotice() {
    final FluxerToast? toast = shown;
    shown = null;
    shownIds = <String>{};
    if (toast != null) {
      toasts().hide(toast);
    }
  }

  void cancelConfirm() {
    confirmTimer?.cancel();
    confirmTimer = null;
    confirmIds = <String>{};
  }

  void showFailure() {
    cancelConfirm();
    hideNotice();
    toasts().show(
      FluxerToast(
        message: ref
            .read(appLocalizationsProvider)
            .voiceMultiDeviceDisconnectFailed,
        variant: FluxerToastVariant.danger,
      ),
    );
  }

  String? readGatewaySessionId() {
    try {
      return ref.read(gatewayConnectionProvider).sessionId;
    } on Object catch (_) {
      // Without an auth token the gateway provider throws: not connected.
      return null;
    }
  }

  List<VoiceState> currentOthers(_CallInputs call) {
    final String? accountId = accountUserId;
    if (!call.connected || accountId == null) {
      return const <VoiceState>[];
    }
    return partyOwnOtherDeviceConnections(
      voiceStates: ref.read(voiceStatesMapProvider(accountId)),
      guildId: call.guildId,
      channelId: call.channelId,
      currentUserId: ref.read(currentUserIdProvider),
      localConnectionId: call.connectionId,
      gatewaySessionId: readGatewaySessionId(),
    );
  }

  Set<String> idsOf(List<VoiceState> states) => <String>{
    for (final VoiceState vs in states)
      if (vs.connectionId case final String id) id,
  };

  void leaveThere(String forCallKey, List<VoiceState> newcomers) {
    if (disposed || callKey == null || callKey != forCallKey) {
      // The call ended or changed since the notice was shown.
      return;
    }
    final _CallInputs call = _callInputs(ref.read(voiceSessionProvider));
    final Set<String> listed = idsOf(currentOthers(call));
    final List<String> targets = <String>[
      for (final VoiceState vs in newcomers)
        if (vs.connectionId case final String id when listed.contains(id)) id,
    ];
    hideNotice();
    if (targets.isEmpty) {
      return;
    }
    if (readGatewaySessionId() == null) {
      showFailure();
      return;
    }
    final PartyOwnDeviceDisconnect disconnect = ref.read(
      partyOwnDeviceDisconnectProvider,
    );
    bool sent = true;
    for (final String id in targets) {
      try {
        if (!disconnect(guildId: call.guildId, connectionId: id)) {
          sent = false;
        }
      } on Object catch (error, stackTrace) {
        talker.warning(
          '[Party] Own-device disconnect failed: $error',
          error,
          stackTrace,
        );
        sent = false;
      }
    }
    if (!sent) {
      showFailure();
      return;
    }
    cancelConfirm();
    confirmIds = targets.toSet();
    confirmTimer = Timer(ref.read(partyOwnDeviceConfirmTimeoutProvider), () {
      confirmTimer = null;
      if (disposed) {
        return;
      }
      final Set<String> still = idsOf(
        currentOthers(_callInputs(ref.read(voiceSessionProvider))),
      );
      if (confirmIds.any(still.contains)) {
        showFailure();
      }
      confirmIds = <String>{};
    });
  }

  void showNotice(String forCallKey, List<VoiceState> newcomers) {
    hideNotice();
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    final String? channelName = ref.read(_ownDeviceChannelNameProvider);
    final String message = partyOwnDeviceNoticeText(
      l10n,
      channelLabel: channelName == null
          ? l10n.partyOwnDeviceThisCall
          : '#$channelName',
      count: newcomers.length,
      guardOn: ref.read(partyOwnDevicePlaybackGuardProvider),
      productName: ref.read(instanceRuntimeConfigProvider).productName,
    );
    final FluxerToast toast = FluxerToast(
      message: message,
      variant: FluxerToastVariant.warning,
      duration: kPartyOwnDeviceNoticeDuration,
      action: FluxerToastAction(
        label: l10n.partyOwnDeviceLeaveThereAction,
        onPressed: () => leaveThere(forCallKey, newcomers),
      ),
    );
    shown = toast;
    shownIds = idsOf(newcomers);
    toasts().show(toast);
  }

  void evaluate() {
    final _CallInputs call = _callInputs(ref.read(voiceSessionProvider));
    final String? channelId = call.channelId;
    final String? connectionId = call.connectionId;
    final String? nextCallKey =
        call.connected && channelId != null && connectionId != null
        ? partyOwnDeviceCallKey(
            guildId: call.guildId,
            channelId: channelId,
            localConnectionId: connectionId,
          )
        : null;
    final List<VoiceState> others = currentOthers(call);
    final PartyOwnDeviceNoticeDecision decision = partyOwnDeviceNoticeDecision(
      connected: call.connected,
      reconnecting: call.reconnecting,
      alertsSuppressed: ref.read(
        voiceSettingsProvider.select(
          (VoiceSettingsState s) => s.suppressNewDeviceAlerts,
        ),
      ),
      callKey: nextCallKey,
      previousCallKey: callKey,
      seenConnectionIds: seen,
      others: others,
    );
    final bool callChanged = decision.callKey != callKey;
    seen = decision.nextSeen;
    callKey = decision.callKey;
    if (callKey == null || callChanged) {
      hideNotice();
      cancelConfirm();
    }
    final Set<String> listed = idsOf(others);
    if (shown != null && !shownIds.any(listed.contains)) {
      hideNotice();
    }
    if (confirmTimer != null && !confirmIds.any(listed.contains)) {
      cancelConfirm();
    }
    final String? key = callKey;
    if (decision.show && key != null) {
      showNotice(key, decision.newcomers);
    }
  }

  void safeEvaluate() {
    try {
      evaluate();
    } on Object catch (error, stackTrace) {
      // A bug here must never break the shell or voice.
      talker.warning(
        '[Party] Own-device notice failed: $error',
        error,
        stackTrace,
      );
    }
  }

  ref
    ..onDispose(() {
      disposed = true;
      confirmTimer?.cancel();
      confirmTimer = null;
      final FluxerToast? toast = shown;
      shown = null;
      if (toast != null) {
        try {
          disposeToasts.hide(toast);
        } on Object catch (_) {
          // The toast host is already gone with the container.
        }
      }
    })
    ..listen<_CallInputs>(
      voiceSessionProvider.select(_callInputs),
      (_, _) => safeEvaluate(),
    )
    ..listen<String?>(currentUserIdProvider, (_, _) => safeEvaluate())
    ..listen<bool>(
      voiceSettingsProvider.select(
        (VoiceSettingsState s) => s.suppressNewDeviceAlerts,
      ),
      (_, _) => safeEvaluate(),
    )
    // Kept alive so the name is loaded when the notice needs it.
    ..listen<String?>(_ownDeviceChannelNameProvider, (_, _) {});
  if (accountUserId != null) {
    ref.listen<Map<String, VoiceState>>(
      voiceStatesMapProvider(accountUserId),
      (_, _) => safeEvaluate(),
    );
  }
  safeEvaluate();
}, name: 'partyOwnDeviceNoticeBindingProvider');
