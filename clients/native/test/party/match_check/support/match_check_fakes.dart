import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_reconnect_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/match_check/match_check_actions.dart';
import 'package:fluxer_app/party/match_check/match_check_inputs.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/mic_test_monitor.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

import '../../support/recording_fluxer_sfx.dart';

/// A provider value a test can change.
class TestValue<T> extends Notifier<T> {
  TestValue(this._initial);

  final T _initial;

  @override
  T build() => _initial;

  T get value => state;
  set value(T next) => state = next;
}

NotifierProvider<TestValue<T>, T> testValue<T>(T initial) =>
    NotifierProvider<TestValue<T>, T>(() => TestValue<T>(initial));

class FakeUserId extends CurrentUserId {
  @override
  String? build() => 'user-1';

  String? get current => state;
  set current(String? next) => state = next;
}

class FakeMatchVoiceSession extends VoiceSession {
  FakeMatchVoiceSession([this._initial = const VoiceSessionState()]);

  final VoiceSessionState _initial;
  int muteToggles = 0;
  int deafenToggles = 0;

  @override
  VoiceSessionState build() => _initial;

  VoiceSessionState get current => state;
  set current(VoiceSessionState next) => state = next;

  @override
  Future<void> toggleSelfMute() async => muteToggles++;

  @override
  Future<void> toggleSelfDeafen() async => deafenToggles++;
}

class FakeMatchVoiceSettings extends VoiceSettings {
  FakeMatchVoiceSettings([this._initial = const VoiceSettingsState()]);

  final VoiceSettingsState _initial;

  @override
  VoiceSettingsState build() => _initial;

  VoiceSettingsState get current => state;
  set current(VoiceSettingsState next) => state = next;
}

class FakeMatchDevices extends VoiceMediaDevices {
  int refreshes = 0;

  /// While set, reading the list waits for it.
  Completer<void>? hold;

  @override
  VoiceMediaDevicesState build() => const VoiceMediaDevicesState();

  @override
  Future<void> refresh() async {
    refreshes++;
    await hold?.future;
    state = const VoiceMediaDevicesState(
      audioInputs: <VoiceMediaDeviceOption>[
        VoiceMediaDeviceOption(deviceId: 'default', label: ''),
        VoiceMediaDeviceOption(deviceId: 'mic-1', label: 'Yeti'),
      ],
    );
  }
}

/// Answers every action from [answer] and keeps what was asked.
class RecordingMatchCheckActions implements MatchCheckActions {
  final List<MatchCheckAction> runs = <MatchCheckAction>[];
  Future<MatchCheckActionResult> Function(MatchCheckAction action) answer =
      (MatchCheckAction action) async => MatchCheckActionResult.done;

  @override
  Future<MatchCheckActionResult> run(MatchCheckAction action) {
    runs.add(action);
    return answer(action);
  }
}

/// Stands in for the microphone test section: what it does when the player
/// presses start and stop, without a microphone.
class FakeMicTest {
  FakeMicTest(this.monitor) {
    monitor.attach(stop);
  }

  final MicTestMonitor monitor;
  int stopCalls = 0;
  bool active = false;

  void start() {
    active = true;
    monitor.onStarting();
  }

  void open() => monitor.onStarted();

  void level(double value) => monitor.onLevel(value);

  void fail({required bool permissionDenied}) {
    active = false;
    monitor.onFailed(permissionDenied: permissionDenied);
  }

  Future<void> stop() async {
    stopCalls++;
    if (active) {
      active = false;
      monitor.onStopped();
    }
  }
}

/// Fakes for everything the check's controller reads, in one place.
class MatchCheckFakes {
  MatchCheckFakes({
    VoiceSessionState session = const VoiceSessionState(),
    VoiceSettingsState settings = const VoiceSettingsState(),
  }) : voice = FakeMatchVoiceSession(session),
       settings = FakeMatchVoiceSettings(settings);

  final FakeUserId userId = FakeUserId();
  final FakeMatchVoiceSession voice;
  final FakeMatchVoiceSettings settings;
  final FakeMatchDevices devices = FakeMatchDevices();
  final RecordingFluxerSfx sfx = RecordingFluxerSfx();
  final RecordingMatchCheckActions actions = RecordingMatchCheckActions();

  final NotifierProvider<TestValue<WindowAttention>, WindowAttention>
  attention = testValue<WindowAttention>(WindowAttention.focused);
  final NotifierProvider<TestValue<VoiceSpeakingUserIds>, VoiceSpeakingUserIds>
  speaking = testValue<VoiceSpeakingUserIds>(VoiceSpeakingUserIds.none);
  final NotifierProvider<TestValue<TransmitMode>, TransmitMode> transmitMode =
      testValue<TransmitMode>(TransmitMode.voiceActivity);
  final NotifierProvider<TestValue<TargetPlatform>, TargetPlatform> platform =
      testValue<TargetPlatform>(TargetPlatform.windows);

  Future<MicPermissionReading> Function() readPermission = () async =>
      MicPermissionReading.unknown;
  Future<bool> Function() readOnline = () async => true;
  int permissionReads = 0;

  List<Override> get overrides => <Override>[
    currentUserIdProvider.overrideWith(() => userId),
    voiceSessionProvider.overrideWith(() => voice),
    voiceSettingsProvider.overrideWith(() => settings),
    voiceMediaDevicesProvider.overrideWith(() => devices),
    fluxerSfxProvider.overrideWithValue(sfx),
    matchCheckActionsProvider.overrideWithValue(actions),
    rawWindowAttentionProvider.overrideWith((Ref ref) => ref.watch(attention)),
    voiceSpeakingUserIdsProvider.overrideWith((Ref ref) => ref.watch(speaking)),
    voiceTransmitModeProvider.overrideWith(
      (Ref ref) => ref.watch(transmitMode),
    ),
    matchCheckPlatformProvider.overrideWith((Ref ref) => ref.watch(platform)),
    matchCheckMicPermissionReaderProvider.overrideWithValue(() {
      permissionReads++;
      return readPermission();
    }),
    gatewayConnectivityCheckProvider.overrideWithValue(() => readOnline()),
  ];

  ProviderContainer container({List<Override> extra = const <Override>[]}) {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[...overrides, ...extra],
      retry: (int count, Object error) => null,
    );
    addTearDown(container.dispose);
    return container;
  }
}

/// A call that is still joining; from here on it owns the microphone.
const VoiceSessionState kJoiningVoice = VoiceSessionState(
  isConnecting: true,
  channelId: 'voice-1',
);
