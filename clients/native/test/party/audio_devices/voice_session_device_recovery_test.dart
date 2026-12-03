import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/audio_devices_settings_entry.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/audio_devices/preferred_audio_devices.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../helpers/input_modality_override.dart';
import '../support/voice_session_harness.dart';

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
  }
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

class _Rig {
  _Rig({bool seedBaseline = true}) {
    late final VoiceSessionHarness created;
    applicator = _RecordingApplicator(() => created.gateCalls);
    created = VoiceSessionHarness.create(
      overrides: <Override>[
        voiceSettingsApplicatorProvider.overrideWithValue(applicator),
        audioDeviceAnnouncerProvider.overrideWithValue(announced.add),
        keybindPreferencesProvider.overrideWith(_PushToTalk.new),
        inputModalityOverride(touch: false),
        if (seedBaseline)
          audioDeviceEnumeratorProvider.overrideWithValue(() async => _all),
      ],
    );
    harness = created;
  }

  late final VoiceSessionHarness harness;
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

  Future<void> devices(List<MediaDevice> present) async {
    await harness.emitDeviceChange(present);
    await harness.settleDeviceRecovery();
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
    expect(rig.announced, <String>[
      'Microphone disconnected. Using the default microphone.',
    ]);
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
    expect(rig.announced.last, 'Back on USB Headset.');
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
