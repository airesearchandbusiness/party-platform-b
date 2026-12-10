// VoiceSession runs the Default output hook wherever upstream used to return
// early for Default: picking Default, joining, and the reset to Default
// after the picked output is unplugged.

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/default_output_binding.dart';
import 'package:livekit_client/livekit_client.dart';

import '../support/voice_session_harness.dart';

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
const MediaDevice _mic = MediaDevice('mic', 'Mic', 'audioinput', null);

class _Rig {
  _Rig({bool inVoice = true, bool hookThrows = false}) {
    harness = VoiceSessionHarness.create(
      inVoice: inVoice,
      overrides: <Override>[
        defaultAudioOutputHookProvider.overrideWithValue(() async {
          hookRuns++;
          if (hookThrows) {
            throw StateError('hook failed');
          }
        }),
        audioDeviceAnnouncerProvider.overrideWithValue((String _) {}),
        audioDeviceEnumeratorProvider.overrideWithValue(
          () async => const <MediaDevice>[_mic, _usbHeadset, _speakers],
        ),
      ],
    );
  }

  late final VoiceSessionHarness harness;
  int hookRuns = 0;

  VoiceSettings get settings =>
      harness.container.read(voiceSettingsProvider.notifier);

  Future<void> setOutput(String id) async {
    await settings.setOutputDeviceId(id);
    await harness.pumpMicrotasks();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('picking Default in a call runs the hook once', () async {
    final _Rig rig = _Rig();
    await rig.setOutput('usb-headset');
    rig.hookRuns = 0;

    await rig.setOutput(kDefaultVoiceDeviceId);

    expect(rig.hookRuns, 1);
  });

  test('switching between named devices never runs the hook', () async {
    final _Rig rig = _Rig();
    await rig.setOutput('usb-headset');
    await rig.setOutput('speakers');

    expect(rig.hookRuns, 0);
  });

  test('joining with Default runs the hook', () async {
    final _Rig rig = _Rig()..hookRuns = 0;

    rig.harness.session.debugCompleteTransportConnect(afterRecovery: false);
    await rig.harness.pumpMicrotasks();

    expect(rig.hookRuns, 1);
  });

  test('joining with a named device does not run the hook', () async {
    final _Rig rig = _Rig(inVoice: false);
    await rig.setOutput('usb-headset');
    rig.harness.seedConnected();
    await rig.harness.pumpMicrotasks();

    rig.harness.session.debugCompleteTransportConnect(afterRecovery: false);
    await rig.harness.pumpMicrotasks();

    expect(rig.hookRuns, 0);
  });

  test('the reset to Default after an unplug runs the hook', () async {
    final _Rig rig = _Rig(inVoice: false);
    await rig.setOutput('usb-headset');
    rig.harness.seedConnected();
    await rig.harness.pumpMicrotasks();
    rig.hookRuns = 0;

    await rig.harness.emitDeviceChange(const <MediaDevice>[_mic, _speakers]);
    await rig.harness.settleDeviceRecovery();
    await rig.harness.pumpMicrotasks();

    expect(
      rig.harness.container.read(voiceSettingsProvider).outputDeviceId,
      kDefaultVoiceDeviceId,
    );
    expect(rig.hookRuns, 1);
  });

  test('a failing hook does not break the call', () async {
    final _Rig rig = _Rig(hookThrows: true);
    await rig.setOutput('usb-headset');

    await rig.setOutput(kDefaultVoiceDeviceId);
    rig.harness.session.debugCompleteTransportConnect(afterRecovery: false);
    await rig.harness.pumpMicrotasks();

    expect(rig.hookRuns, 2);
    expect(rig.harness.state.isConnected, isTrue);
    expect(rig.harness.state.isInVoice, isTrue);
  });
}
