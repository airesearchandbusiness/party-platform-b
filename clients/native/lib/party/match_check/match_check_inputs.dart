import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/push_notification_permission_status_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/party/audio_devices/android_mic_silenced.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/audio_devices/preferred_audio_devices.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/match_check/match_check_controller.dart';
import 'package:fluxer_app/party/match_check/match_check_evaluator.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_push_to_talk.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_status.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayConnection, GatewayState;
import 'package:fluxer_macos/fluxer_macos.dart';
import 'package:permission_handler/permission_handler.dart';

/// The system the check runs on; tests override it.
final Provider<TargetPlatform> matchCheckPlatformProvider =
    Provider<TargetPlatform>(
      (Ref ref) => defaultTargetPlatform,
      name: 'matchCheckPlatform',
    );

/// Reads the microphone permission. Never asks the player for it.
final Provider<Future<MicPermissionReading> Function()>
matchCheckMicPermissionReaderProvider =
    Provider<Future<MicPermissionReading> Function()>((Ref ref) {
      final TargetPlatform platform = ref.watch(matchCheckPlatformProvider);
      return () => readMicPermission(platform);
    }, name: 'matchCheckMicPermissionReader');

/// The microphone permission on [platform], where the system has an answer
/// worth trusting; otherwise, and on any error, unknown.
Future<MicPermissionReading> readMicPermission(TargetPlatform platform) async {
  try {
    switch (platform) {
      case TargetPlatform.android || TargetPlatform.iOS:
        final PermissionStatus status = await Permission.microphone.status;
        if (status.isGranted || status.isLimited || status.isProvisional) {
          return MicPermissionReading.granted;
        }
        return status.isPermanentlyDenied || status.isRestricted
            ? MicPermissionReading.blocked
            : MicPermissionReading.denied;
      case TargetPlatform.macOS:
        return switch (await macPermissions.refreshKind(
          MacPermissionKind.microphone,
        )) {
          MacPermissionStatus.granted => MicPermissionReading.granted,
          MacPermissionStatus.notDetermined => MicPermissionReading.denied,
          MacPermissionStatus.denied => MicPermissionReading.blocked,
          MacPermissionStatus.unsupported => MicPermissionReading.unknown,
        };
      // Windows reports "allowed" whatever its privacy switch is set to, and
      // Linux has no such permission.
      case TargetPlatform.windows ||
          TargetPlatform.linux ||
          TargetPlatform.fuchsia:
        return MicPermissionReading.unknown;
    }
  } on Object catch (error, stackTrace) {
    talker.warning('[MatchCheck] Permission read failed', error, stackTrace);
    return MicPermissionReading.unknown;
  }
}

/// The state of the connection to the servers, or null when there is no
/// account to connect with.
class MatchCheckGatewayState extends Notifier<GatewayState?> {
  @override
  GatewayState? build() {
    // The connection provider throws without a token.
    if (!ref.watch(gatewayHasAuthTokenProvider)) {
      return null;
    }
    final GatewayConnection connection = ref.watch(gatewayConnectionProvider);
    final StreamSubscription<GatewayState> changes = connection.stateChanges
        .listen((GatewayState next) => state = next);
    ref.onDispose(() => unawaited(changes.cancel()));
    return connection.state;
  }
}

final NotifierProvider<MatchCheckGatewayState, GatewayState?>
matchCheckGatewayStateProvider =
    NotifierProvider.autoDispose<MatchCheckGatewayState, GatewayState?>(
      MatchCheckGatewayState.new,
      name: 'matchCheckGatewayState',
    );

/// The active push-to-talk keys with their warnings and their reach.
final Provider<List<MatchCheckPushToTalkKey>> matchCheckPushToTalkKeysProvider =
    Provider.autoDispose<List<MatchCheckPushToTalkKey>>((Ref ref) {
      final KeybindPreferencesState preferences = ref.watch(
        keybindPreferencesProvider,
      );
      final KeybindIssueReport issues = ref.watch(partyKeybindIssuesProvider);
      final GlobalShortcutsState shortcuts = ref.watch(globalShortcutsProvider);
      final bool enabled = ref.watch(
        partySettingProvider(kPartyGlobalVoiceKeys),
      );
      final TargetPlatform platform = ref.watch(matchCheckPlatformProvider);
      return <MatchCheckPushToTalkKey>[
        for (final KeybindAction action in const <KeybindAction>[
          KeybindAction.voicePushToTalk,
          KeybindAction.voicePushToTalkPriority,
        ])
          if (preferences.primaryFor(action) case final CustomKeybindEntry entry
              when entry.isActive)
            MatchCheckPushToTalkKey(
              combo: entry.combo,
              issues: issues.forCustom(entry.id),
              reach: _reachOf(
                entry,
                action: action,
                platform: platform,
                enabled: enabled,
                shortcuts: shortcuts,
              ),
            ),
      ];
    }, name: 'matchCheckPushToTalkKeys');

PushToTalkReach _reachOf(
  CustomKeybindEntry entry, {
  required KeybindAction action,
  required TargetPlatform platform,
  required bool enabled,
  required GlobalShortcutsState shortcuts,
}) {
  final bool global = isGlobalCustomKeybind(entry);
  final GlobalShortcutBinding? binding = GlobalShortcutBinding.fromStored(
    sourceId: entry.id,
    action: action,
    combo: entry.combo,
    isMacOS: platform == TargetPlatform.macOS,
  );
  // The same question, asked the same way, as the status line under a bind
  // in the keybind list (CustomKeybindGlobalStatus), so both agree.
  final GlobalKeybindStatus? status = globalKeybindStatus(
    global: global && binding != null,
    builtInDefault: false,
    listenable:
        binding != null &&
        windowsCanListenFor(binding, mouseButtons: shortcuts.mouseOptIn),
    enabled: enabled,
    defaultsConfirmed: true,
    shortcuts: shortcuts,
    mouseFailed:
        binding?.trigger is MouseShortcutTrigger &&
        shortcuts.mouseButtonsFailed,
  );
  return resolvePushToTalkReach(
    platform: platform,
    global: global,
    binding: binding,
    windowsStatus: status,
    shortcuts: shortcuts,
  );
}

List<MatchCheckDevice> _devices(List<VoiceMediaDeviceOption> options) =>
    <MatchCheckDevice>[
      for (final VoiceMediaDeviceOption option in options)
        (id: option.deviceId, label: option.label),
    ];

/// Everything the check knows now. Reads what the app already holds; it
/// starts no listener, no measurement and no capture of its own.
final Provider<MatchCheckInputs>
matchCheckInputsProvider = Provider.autoDispose<MatchCheckInputs>((Ref ref) {
  final TargetPlatform platform = ref.watch(matchCheckPlatformProvider);
  final MatchCheckSession session = ref.watch(matchCheckControllerProvider);
  final (bool inCall, bool micFailed) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.isInVoice, voiceSessionMicFailed(s)),
    ),
  );
  final SelfAudioState self = ref.watch(selfAudioStateProvider);
  final (String inputDeviceId, String outputDeviceId, int outputVolume) = ref
      .watch(
        voiceSettingsProvider.select(
          (VoiceSettingsState s) =>
              (s.inputDeviceId, s.outputDeviceId, s.outputVolume),
        ),
      );
  final VoiceMediaDevicesState devices = ref.watch(voiceMediaDevicesProvider);
  final PreferredAudioDevices preferred = ref.watch(
    preferredAudioDevicesProvider,
  );
  final VoiceConnectionPhase phase = ref.watch(voiceConnectionPhaseProvider);
  // Measured only in a call, so there is nothing to watch outside one.
  final LinkQualityView link = phase == VoiceConnectionPhase.connected
      ? ref.watch(partyLinkQualityProvider)
      : LinkQualityView.hidden;
  final ElevatedKeysBlock? blocked = ref.watch(elevatedKeysBlockProvider);
  final GameModeState gameMode = ref.watch(gameModeStateProvider);
  final bool? notificationsAllowed = switch (platform) {
    TargetPlatform.android || TargetPlatform.iOS || TargetPlatform.macOS =>
      _valueOrNull(ref.watch(pushNotificationPermissionGrantedProvider)),
    // Windows and Linux answer yes without looking.
    TargetPlatform.windows ||
    TargetPlatform.linux ||
    TargetPlatform.fuchsia => null,
  };
  final bool needsSystemSettings =
      session.notificationsNeedSystemSettings ||
      (notificationsAllowed == false &&
          (_valueOrNull(
                ref.watch(pushNotificationRequiresSystemSettingsProvider),
              ) ??
              false));
  return MatchCheckInputs(
    platform: platform,
    inCall: inCall,
    micCallFailed: micFailed || self.micBlocked,
    micSilencedByAndroid: ref.watch(androidMicSilencedProvider),
    micPermission: session.micPermission,
    micTest: session.micTest,
    heardInCall: session.heardInCall,
    inputDeviceId: inputDeviceId,
    inputDevices: _devices(devices.audioInputs),
    savedInputName: preferred.labelFor(inputDeviceId),
    outputDeviceId: outputDeviceId,
    outputDevices: _devices(devices.audioOutputs),
    savedOutputName: preferred.labelFor(outputDeviceId),
    outputVolume: outputVolume,
    outputAnswer: session.outputAnswer,
    transmitMode: ref.watch(voiceTransmitModeProvider),
    pushToTalkKeys: ref.watch(matchCheckPushToTalkKeysProvider),
    keysBlocked: blocked != null,
    keysBlockedBy: blocked?.programName,
    selfAudio: self,
    phase: phase,
    linkLevel: link.level,
    roundTripMs: link.rttMs,
    gateway: ref.watch(matchCheckGatewayStateProvider),
    deviceOffline: session.deviceOffline,
    showGameMode: currentPartySettingsPlatform == PartySettingsPlatform.desktop,
    gameModeActive: gameMode.active,
    gameModePaused: gameMode.pausedSources.isNotEmpty,
    gameModeAutoFullScreen: ref.watch(
      partySettingProvider(kGameModeAutoFullScreen),
    ),
    gameModeAutoInVoice: ref.watch(partySettingProvider(kGameModeAutoInVoice)),
    canDetectFullScreen: ref.watch(osQuietProbeProvider) != null,
    notificationsEnabled: ref.watch(
      notificationPreferencesProvider.select(
        (NotificationPreferencesState s) => s.notificationsEnabled,
      ),
    ),
    streamerHidesNotifications: ref.watch(
      streamerModeProvider.select(
        (StreamerModeState s) => s.shouldDisableNotifications,
      ),
    ),
    notificationsAllowed: notificationsAllowed,
    notificationsNeedSystemSettings: needsSystemSettings,
  );
}, name: 'matchCheckInputs');

bool? _valueOrNull(AsyncValue<bool> value) =>
    value.hasError ? null : value.value;

/// The rows of the open check.
final Provider<List<MatchCheckRow>> matchCheckRowsProvider =
    Provider.autoDispose<List<MatchCheckRow>>(
      (Ref ref) => evaluateMatchCheck(ref.watch(matchCheckInputsProvider)),
      name: 'matchCheckRows',
    );
