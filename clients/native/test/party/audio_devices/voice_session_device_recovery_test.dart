import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/audio_devices_settings_entry.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/audio_devices/preferred_audio_devices.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../helpers/input_modality_override.dart';
import '../support/voice_session_harness.dart';
import 'support/audio_device_test_support.dart';

const MediaDevice _usbMic = MediaDevice(
  'usb-mic',
  'USB Mic',
  'audioinput',
  null,
);
const MediaDevice _webcamMic = MediaDevice(
  'webcam-mic',
  'Webcam Mic',
  'audioinput',
  null,
);
const MediaDevice _usbHeadset = MediaDevice(
  'usb-headset',
  'USB Headset',
  'audiooutput',
  null,
);
const MediaDevice _speakers = MediaDevice(
  'speakers',
  'Speakers',
  'audiooutput',
  null,
);

const List<MediaDevice> _all = <MediaDevice>[
  _usbMic,
  _webcamMic,
  _usbHeadset,
  _speakers,
];

/// One microphone restart after a route change: the settings it got, and
/// how many gate applications had happened by then.
typedef _Refresh = ({String inputDeviceId, int gateCallsBefore});

/// Records the settings each route-change microphone restart receives.
class _RecordingApplicator extends FakeVoiceSettingsApplicator {
  _RecordingApplicator(this.gateCalls);

  final List<bool> Function() gateCalls;
  final List<_Refresh> refreshes = <_Refresh>[];

  /// The microphone asked for by each unmute and settings change.
  final List<String> opened = <String>[];

  /// When set, a changed microphone opens only once this completes.
  Completer<void>? opening;

  @override
  Future<void> setMicrophoneEnabled({
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    int? channelBitrate,
  }) async {
    if (enabled) {
      opened.add(settings.inputDeviceId);
    }
  }

  @override
  Future<void> refreshMicrophone({
    required Room room,
    required VoiceSettingsState settings,
    required bool microphoneEnabled,
    int? channelBitrate,
  }) async {
    opened.add(settings.inputDeviceId);
    await opening?.future;
    final Exception? failure = microphoneFailure;
    if (failure != null) {
      throw failure;
    }
  }

  @override
  Future<void> refreshMicrophoneAfterRouteChange({
    required Room room,
    required VoiceSettingsState settings,
    int? channelBitrate,
  }) async {
    refreshes.add((
      inputDeviceId: settings.inputDeviceId,
      gateCallsBefore: gateCalls().length,
    ));
    await super.refreshMicrophoneAfterRouteChange(
      room: room,
      settings: settings,
      channelBitrate: channelBitrate,
    );
    final Exception? failure = microphoneFailure;
    if (failure != null) {
      throw failure;
    }
  }
}

/// A direct call without a voice server whose microphone does not open again.
class _BusyMicrophoneMesh extends FakeVoiceMeshTransport {
  int cameraChanges = 0;

  /// What happens while the microphone is opening.
  Future<void> Function()? opening;

  @override
  Future<void> refreshMicrophone({
    required AudioCaptureOptions options,
    required double inputGain,
  }) async {
    await opening?.call();
    throw Exception('busy');
  }

  @override
  Future<void> applyCameraOptions(CameraCaptureOptions options) async =>
      cameraChanges++;
}

class _PushToTalk extends KeybindPreferences {
  @override
  KeybindPreferencesState build() => KeybindPreferencesState(
    transmitMode: VoiceTransmitMode.pushToTalk,
    customKeybinds: <CustomKeybindEntry>[
      CustomKeybindEntry(
        id: 'ptt',
        action: keybindActionId(KeybindAction.voicePushToTalk),
        combo: const StoredKeybindCombo(key: 'v', code: 'KeyV'),
      ),
    ],
  );
}

/// The device pickers' list, set by the test (what the real provider holds
/// after its 500 ms refresh).
class _ListedDevices extends VoiceMediaDevices {
  @override
  VoiceMediaDevicesState build() => const VoiceMediaDevicesState();

  void show(List<MediaDevice> devices) {
    state = VoiceMediaDevicesState(
      audioInputs: <VoiceMediaDeviceOption>[
        for (final MediaDevice d in devices)
          if (d.kind == 'audioinput')
            VoiceMediaDeviceOption(deviceId: d.deviceId, label: d.label),
      ],
      audioOutputs: <VoiceMediaDeviceOption>[
        for (final MediaDevice d in devices)
          if (d.kind == 'audiooutput')
            VoiceMediaDeviceOption(deviceId: d.deviceId, label: d.label),
      ],
    );
  }
}

class _Rig {
  _Rig({bool seedBaseline = true}) {
    late final VoiceSessionHarness created;
    applicator = _RecordingApplicator(() => created.gateCalls);
    created = VoiceSessionHarness.create(
      overrides: <Override>[
        voiceSettingsApplicatorProvider.overrideWithValue(applicator),
        audioDeviceAnnouncerProvider.overrideWithValue(announced.add),
        audioDevicesWindowShownProvider.overrideWithValue(true),
        voiceMediaDevicesProvider.overrideWith(_ListedDevices.new),
        keybindPreferencesProvider.overrideWith(_PushToTalk.new),
        inputModalityOverride(touch: false),
        if (seedBaseline)
          audioDeviceEnumeratorProvider.overrideWithValue(() async => _all),
      ],
    );
    harness = created;
    toasts = recordToasts(created.container);
  }

  _ListedDevices get listed =>
      harness.container.read(voiceMediaDevicesProvider.notifier)
          as _ListedDevices;
  late final VoiceSessionHarness harness;
  late final List<String> toasts;
  late final _RecordingApplicator applicator;
  final List<String> announced = <String>[];

  VoiceSettings get settings =>
      harness.container.read(voiceSettingsProvider.notifier);

  VoiceSettingsState get current =>
      harness.container.read(voiceSettingsProvider);

  DeviceNotice? get notice =>
      harness.container.read(audioDeviceNoticesProvider);

  Future<void> join() async {
    harness.seedConnected();
    await harness.pumpMicrotasks();
  }

  /// A device change, then VoiceSession's recovery and the notice settling.
  Future<void> devices(List<MediaDevice> present) async {
    await harness.emitDeviceChange(present);
    await harness.settleDeviceRecovery();
    // A toast replacing a visible one waits for the old one to fade out.
    await Future<void>.delayed(
      kAudioDeviceNoticeSettle +
          fluxerToastAnimationDuration +
          const Duration(milliseconds: 50),
    );
    await harness.pumpMicrotasks();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the first change after joining triggers recovery, with the default '
      'microphone and the closed gate re-applied', () async {
    final _Rig rig = _Rig();
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.join();
    final bool gate = rig.harness.container.read(
      voiceMicrophoneGateOpenProvider,
    );
    expect(gate, isFalse, reason: 'push-to-talk, key not held');
    rig.harness.gateCalls.clear();

    // The USB microphone is unplugged: the very first change of the call.
    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);

    expect(rig.applicator.refreshes, hasLength(1));
    expect(
      rig.applicator.refreshes.single.inputDeviceId,
      kDefaultVoiceDeviceId,
    );
    // The gate is applied after the restart, closed as push-to-talk wants.
    expect(rig.applicator.refreshes.single.gateCallsBefore, 0);
    expect(rig.harness.gateCalls, <bool>[gate]);
    // The setting keeps the player's choice (switching back is on).
    expect(rig.current.inputDeviceId, 'usb-mic');
    expect(rig.notice?.kind, DeviceNoticeKind.inputLost);
    expect(rig.toasts, <String>[
      'Microphone disconnected. Using the default microphone.',
    ]);
    // The toast is read through its live region; nothing else speaks.
    expect(rig.announced, isEmpty);
  });

  test('without a baseline the first change is only recorded (the old '
      'behaviour)', () async {
    final _Rig rig = _Rig(seedBaseline: false);
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.join();

    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);

    expect(rig.applicator.refreshes, isEmpty);
    expect(rig.notice, isNull);
  });

  test('a microphone unplugged while muted is not asked for', () async {
    final _Rig rig = _Rig();
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.join();
    await rig.harness.session.setSelfMute(isMuted: true);
    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);
    rig.applicator.opened.clear();

    await rig.harness.session.setSelfMute(isMuted: false);
    expect(rig.applicator.opened, <String>[kDefaultVoiceDeviceId]);

    // Another setting does not ask for it either; a new pick is used as is.
    await rig.settings.setVoiceProcessingMode(VoiceProcessingMode.studio);
    await rig.harness.pumpMicrotasks();
    expect(rig.applicator.opened.last, kDefaultVoiceDeviceId);
    await rig.settings.setInputDeviceId('just-plugged-in');
    await rig.harness.pumpMicrotasks();
    expect(rig.applicator.opened.last, 'just-plugged-in');
  });

  test('a mute during the recovery leaves the microphone closed', () async {
    final _Rig rig = _Rig();
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.join();

    // The recovery waits for the channel's bitrate while the player mutes.
    final Completer<void> reading = Completer<void>();
    final Future<void> held = rig.harness.container
        .read(fluxerDatabaseProvider)
        .transaction(() => reading.future);
    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);
    final Future<void> mute = rig.harness.session.setSelfMute(isMuted: true);
    await rig.harness.pumpMicrotasks();
    expect(rig.applicator.refreshes, isEmpty);

    reading.complete();
    await Future.wait(<Future<void>>[held, mute]);
    await rig.harness.settleDeviceRecovery();

    expect(rig.applicator.refreshes, isEmpty);
    expect(rig.harness.gateCalls.last, isFalse);
  });

  test('a picked microphone that does not open is said', () async {
    final _Rig rig = _Rig();
    await rig.join();
    rig.applicator.microphoneFailure = Exception('busy');
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.harness.pumpMicrotasks();
    expect(rig.harness.state.errorMessage, kVoiceSessionErrorMicPublish);
  });

  group('a picked microphone that does not open in a direct call', () {
    Future<(_Rig, _BusyMicrophoneMesh)> directCall() async {
      final _Rig rig = _Rig();
      rig.harness.seedConnected(transport: HarnessTransport.mesh);
      final _BusyMicrophoneMesh mesh = _BusyMicrophoneMesh();
      rig.harness.session.debugSeedState(
        rig.harness.state.copyWith(mesh: mesh),
      );
      await rig.harness.pumpMicrotasks();
      return (rig, mesh);
    }

    for (final bool muted in <bool>[false, true]) {
      test('is said, as the old one goes on (muted: $muted)', () async {
        final (_Rig rig, _) = await directCall();
        if (muted) {
          await rig.harness.session.setSelfMute(isMuted: true);
        }
        await rig.settings.setInputDeviceId('usb-mic');
        await rig.harness.pumpMicrotasks();
        expect(rig.toasts.single, contains('could not be changed'));
        // That error would show the microphone as off while it is heard.
        expect(rig.harness.state.errorMessage, isNull);
      });
    }

    test('does not hold back a camera changed with it', () async {
      final (_Rig rig, _BusyMicrophoneMesh mesh) = await directCall();
      await rig.harness.session.debugOnVoiceSettingsChanged(
        rig.current,
        rig.current.copyWith(
          inputDeviceId: 'usb-mic',
          videoDeviceId: 'other-camera',
        ),
      );
      expect(mesh.cameraChanges, 1);
    });

    test('is not said once the player has left', () async {
      final (_Rig rig, _BusyMicrophoneMesh mesh) = await directCall();
      mesh.opening = () => rig.harness.session.leaveVoice();
      await rig.settings.setInputDeviceId('usb-mic');
      await rig.harness.pumpMicrotasks();
      expect(rig.toasts, isEmpty);
    });
  });

  test('a lost microphone with nothing to take over is said', () async {
    final _Rig rig = _Rig();
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.join();
    rig.applicator.microphoneFailure = Exception('busy');
    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);
    expect(rig.applicator.refreshes, hasLength(1));
    expect(rig.harness.state.errorMessage, kVoiceSessionErrorMicPublish);
  });

  group('after a picked microphone did not open, the error goes when', () {
    Future<_Rig> withFailedPick() async {
      final _Rig rig = _Rig();
      await rig.join();
      rig.applicator.microphoneFailure = Exception('busy');
      await rig.settings.setInputDeviceId('usb-mic');
      await rig.harness.pumpMicrotasks();
      expect(rig.harness.state.errorMessage, kVoiceSessionErrorMicPublish);
      return rig;
    }

    test('another one that is picked opens', () async {
      final _Rig rig = await withFailedPick();
      await rig.settings.setInputDeviceId('no-better');
      await rig.harness.pumpMicrotasks();
      expect(rig.harness.state.errorMessage, kVoiceSessionErrorMicPublish);

      rig.applicator.microphoneFailure = null;
      await rig.settings.setInputDeviceId('webcam-mic');
      await rig.harness.pumpMicrotasks();
      expect(rig.applicator.opened.last, 'webcam-mic');
      expect(rig.harness.state.errorMessage, isNull);
    });

    test('a device change brings one up', () async {
      final _Rig rig = await withFailedPick();
      // Still nothing opens: the error stays.
      await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);
      expect(rig.applicator.refreshes, hasLength(1));
      expect(rig.harness.state.errorMessage, kVoiceSessionErrorMicPublish);

      rig.applicator.microphoneFailure = null;
      await rig.devices(_all);
      expect(rig.applicator.refreshes, hasLength(2));
      expect(rig.harness.state.errorMessage, isNull);
    });

    test('an unmute opens it, before the server answers', () async {
      final _Rig rig = await withFailedPick();
      rig.applicator.microphoneFailure = null;
      await rig.harness.session.setSelfMute(isMuted: true);
      await rig.harness.session.setSelfMute(isMuted: false);
      expect(rig.applicator.opened.last, 'usb-mic');
      expect(rig.harness.state.errorMessage, isNull);
    });

    test('a new channel bitrate restarts it', () async {
      final _Rig rig = await withFailedPick();
      rig.applicator.microphoneFailure = null;
      await rig.harness.container
          .read(fluxerDatabaseProvider)
          .channelDao
          .upsertChannel(
            ChannelsCompanion.insert(
              id: 'harness-voice',
              guildId: 'harness-guild',
              name: 'Voice',
              type: const Value<int>(2),
              bitrate: const Value<int?>(96000),
            ),
          );
      await rig.harness.session.handleChannelUpdated('harness-voice');
      expect(rig.applicator.opened, <String>['usb-mic', 'usb-mic']);
      expect(rig.harness.state.errorMessage, isNull);
    });
  });

  test('a microphone that opens in a call left behind does not hide the '
      'error of the next call', () async {
    final _Rig rig = _Rig();
    await rig.join();
    final Completer<void> opening = rig.applicator.opening = Completer<void>();
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.harness.pumpMicrotasks();
    expect(rig.applicator.opened, <String>['usb-mic']);

    final Room next = Room();
    addTearDown(next.dispose);
    rig.harness.session.debugSeedState(
      rig.harness.state.copyWith(
        liveKitRoom: next,
        errorMessage: kVoiceSessionErrorMicPublish,
      ),
    );
    opening.complete();
    await rig.harness.pumpMicrotasks();
    expect(rig.harness.state.errorMessage, kVoiceSessionErrorMicPublish);
  });

  test('the microphone coming back is captured again and announced', () async {
    final _Rig rig = _Rig();
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.join();
    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);

    await rig.devices(_all);

    expect(
      rig.applicator.refreshes.map((_Refresh r) => r.inputDeviceId),
      <String>[kDefaultVoiceDeviceId, 'usb-mic'],
    );
    expect(rig.notice?.kind, DeviceNoticeKind.inputReturned);
  });

  test('a device the pickers already dropped is still named when it comes '
      'back', () async {
    final _Rig rig = _Rig();
    await rig.settings.setInputDeviceId('usb-mic');
    // The call control bar has read the list.
    rig.listed.show(_all);
    await rig.join();

    // The list refreshes (500 ms) before recovery (800 ms) asks for names.
    rig.listed.show(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);
    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);
    expect(rig.notice?.kind, DeviceNoticeKind.inputLost);

    // Plugged back in before the list is read again.
    await rig.devices(_all);
    expect(rig.notice?.kind, DeviceNoticeKind.inputReturned);
    expect(rig.toasts.last, 'Back on USB Mic.');
  });

  test('a headset output comes back through the setter, and the hand-picked '
      'record is not touched by recovery', () async {
    final _Rig rig = _Rig();
    await rig.settings.setOutputDeviceId('usb-headset');
    recordUserDevicePick(
      rig.harness.container.read,
      role: PreferredAudioRole.output,
      deviceId: 'usb-headset',
      connected: const <VoiceMediaDeviceOption>[
        VoiceMediaDeviceOption(deviceId: 'usb-headset', label: 'USB Headset'),
      ],
    );
    final List<String> stored = rig.harness.container.read(
      partySettingProvider(kPreferredAudioDevices),
    );
    await rig.join();

    await rig.devices(<MediaDevice>[_usbMic, _webcamMic, _speakers]);
    expect(rig.current.outputDeviceId, kDefaultVoiceDeviceId);
    expect(rig.notice?.kind, DeviceNoticeKind.outputLost);

    await rig.devices(_all);
    await rig.harness.pumpMicrotasks();
    expect(rig.current.outputDeviceId, 'usb-headset');
    expect(rig.notice?.kind, DeviceNoticeKind.outputReturned);
    expect(rig.toasts.last, 'Back on USB Headset.');
    expect(
      rig.harness.container.read(partySettingProvider(kPreferredAudioDevices)),
      stored,
    );
  });

  test('with switching back off the headset is left alone', () async {
    final _Rig rig = _Rig();
    rig.harness.container
        .read(partySettingProvider(kReturnToPreferredAudioDevice).notifier)
        .set(false);
    await rig.settings.setInputDeviceId('usb-mic');
    await rig.join();

    await rig.devices(<MediaDevice>[_webcamMic, _usbHeadset, _speakers]);
    await rig.harness.pumpMicrotasks();
    expect(rig.current.inputDeviceId, kDefaultVoiceDeviceId);

    await rig.devices(_all);
    expect(rig.current.inputDeviceId, kDefaultVoiceDeviceId);
    expect(rig.notice?.kind, DeviceNoticeKind.inputLost);
  });
}
