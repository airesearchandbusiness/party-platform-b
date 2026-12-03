import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/voice_output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';

const PreferredAudioDevices _headset = PreferredAudioDevices(
  inputId: 'headset-mic',
  inputLabel: 'Headset Microphone',
  outputId: 'headset-out',
  outputLabel: 'Headset Earphones',
);

DeviceChangePlan _plan({
  Set<String>? previousInputs = const <String>{'headset-mic', 'webcam-mic'},
  Set<String> currentInputs = const <String>{'headset-mic', 'webcam-mic'},
  Set<String>? previousOutputs = const <String>{'headset-out', 'speakers'},
  Set<String> currentOutputs = const <String>{'headset-out', 'speakers'},
  String activeInputId = 'headset-mic',
  String activeOutputId = 'headset-out',
  PreferredAudioDevices preferred = _headset,
  bool returnToPreferred = true,
}) => planDesktopDeviceChange(
  previousInputs: previousInputs,
  currentInputs: currentInputs,
  previousOutputs: previousOutputs,
  currentOutputs: currentOutputs,
  activeInputId: activeInputId,
  activeOutputId: activeOutputId,
  preferred: preferred,
  returnToPreferred: returnToPreferred,
);

void main() {
  group('planDesktopDeviceChange', () {
    test('no baseline gives no notice and selects nothing', () {
      final DeviceChangePlan plan = _plan(
        previousInputs: null,
        previousOutputs: null,
        currentInputs: const <String>{'webcam-mic'},
        currentOutputs: const <String>{'speakers'},
      );
      expect(plan.notice, isNull);
      expect(plan.inputToSelect, isNull);
      expect(plan.outputToSelect, isNull);
      expect(plan.restartInput, isFalse);
      // The capture still avoids the missing device.
      expect(plan.effectiveInputId, kDefaultVoiceDeviceId);
    });

    test('the explicit input missing gives the default id and inputLost', () {
      final DeviceChangePlan plan = _plan(
        currentInputs: const <String>{'webcam-mic'},
      );
      expect(plan.effectiveInputId, kDefaultVoiceDeviceId);
      expect(plan.notice?.kind, DeviceNoticeKind.inputLost);
      expect(plan.notice?.inputId, kDefaultVoiceDeviceId);
      expect(plan.lostInputId, 'headset-mic');
      // With switching back on, the setting keeps the player's choice.
      expect(plan.inputToSelect, isNull);
    });

    test('with switching back off a lost input is replaced by Default', () {
      final DeviceChangePlan plan = _plan(
        currentInputs: const <String>{'webcam-mic'},
        returnToPreferred: false,
      );
      expect(plan.inputToSelect, kDefaultVoiceDeviceId);
      expect(plan.notice?.kind, DeviceNoticeKind.inputLost);
    });

    test('the explicit output missing gives outputLost', () {
      final DeviceChangePlan plan = _plan(
        currentOutputs: const <String>{'speakers'},
      );
      expect(plan.notice?.kind, DeviceNoticeKind.outputLost);
      expect(plan.notice?.outputId, kDefaultVoiceDeviceId);
      expect(plan.lostOutputId, 'headset-out');
      expect(plan.outputToSelect, isNull);
    });

    test('a headset unplug (input and output) gives one headset notice', () {
      final DeviceChangePlan plan = _plan(
        currentInputs: const <String>{'webcam-mic'},
        currentOutputs: const <String>{'speakers'},
      );
      expect(plan.notice?.kind, DeviceNoticeKind.headsetLost);
    });

    test('the preferred input reappearing with return on selects it', () {
      final DeviceChangePlan plan = _plan(
        previousInputs: const <String>{'webcam-mic'},
        activeInputId: kDefaultVoiceDeviceId,
      );
      expect(plan.inputToSelect, 'headset-mic');
      expect(plan.effectiveInputId, 'headset-mic');
      expect(plan.restartInput, isFalse);
      expect(plan.notice?.kind, DeviceNoticeKind.inputReturned);
      expect(plan.notice?.inputId, 'headset-mic');
    });

    test('the configured input reappearing restarts capture instead of '
        'selecting', () {
      final DeviceChangePlan plan = _plan(
        previousInputs: const <String>{'webcam-mic'},
        preferred: PreferredAudioDevices.none,
      );
      expect(plan.inputToSelect, isNull);
      expect(plan.restartInput, isTrue);
      expect(plan.effectiveInputId, 'headset-mic');
      expect(plan.notice?.kind, DeviceNoticeKind.inputReturned);
    });

    test('the preferred output reappearing with return on selects it', () {
      final DeviceChangePlan plan = _plan(
        previousOutputs: const <String>{'speakers'},
        activeOutputId: kDefaultVoiceDeviceId,
      );
      expect(plan.outputToSelect, 'headset-out');
      expect(plan.notice?.kind, DeviceNoticeKind.outputReturned);
      expect(plan.notice?.outputId, 'headset-out');
    });

    test('return off selects nothing when the headset comes back', () {
      final DeviceChangePlan plan = _plan(
        previousInputs: const <String>{'webcam-mic'},
        previousOutputs: const <String>{'speakers'},
        activeInputId: kDefaultVoiceDeviceId,
        activeOutputId: kDefaultVoiceDeviceId,
        returnToPreferred: false,
      );
      expect(plan.inputToSelect, isNull);
      expect(plan.outputToSelect, isNull);
      expect(plan.restartInput, isFalse);
      expect(plan.notice, isNull);
      expect(plan.effectiveInputId, kDefaultVoiceDeviceId);
    });

    test('a device picked by hand meanwhile is never replaced', () {
      final DeviceChangePlan plan = _plan(
        previousInputs: const <String>{'webcam-mic'},
        activeInputId: 'webcam-mic',
      );
      expect(plan.inputToSelect, isNull);
      expect(plan.notice, isNull);
      expect(plan.effectiveInputId, 'webcam-mic');
    });

    test('Default active gives no notice on unrelated changes', () {
      final DeviceChangePlan plan = _plan(
        currentInputs: const <String>{'headset-mic'},
        currentOutputs: const <String>{'headset-out', 'speakers', 'hdmi'},
        activeInputId: kDefaultVoiceDeviceId,
        activeOutputId: kDefaultVoiceDeviceId,
        preferred: PreferredAudioDevices.none,
      );
      expect(plan.notice, isNull);
      expect(plan.inputToSelect, isNull);
      expect(plan.outputToSelect, isNull);
      expect(plan.effectiveInputId, kDefaultVoiceDeviceId);
    });
  });

  group('planAndroidOutputNotice', () {
    test('headphones unplugged to the loudspeaker offer the earpiece', () {
      final DeviceNotice? notice = planAndroidOutputNotice(
        previousRoutes: const <VoiceOutputRoute>{
          VoiceOutputRoute.speaker,
          VoiceOutputRoute.earpiece,
          VoiceOutputRoute.headset,
        },
        currentRoutes: const <VoiceOutputRoute>{
          VoiceOutputRoute.speaker,
          VoiceOutputRoute.earpiece,
        },
        preference: VoiceOutputRoute.speaker,
        override: VoiceOutputRoute.headset,
        devices: const <VoiceOutputDevice>[],
      );
      expect(notice?.kind, DeviceNoticeKind.outputLostToSpeaker);
      expect(notice?.canUseEarpiece, isTrue);
    });

    test('wired unplugged with Bluetooth still there names it', () {
      final DeviceNotice? notice = planAndroidOutputNotice(
        previousRoutes: const <VoiceOutputRoute>{
          VoiceOutputRoute.speaker,
          VoiceOutputRoute.headset,
          VoiceOutputRoute.bluetooth,
        },
        currentRoutes: const <VoiceOutputRoute>{
          VoiceOutputRoute.speaker,
          VoiceOutputRoute.bluetooth,
        },
        preference: VoiceOutputRoute.speaker,
        override: null,
        devices: const <VoiceOutputDevice>[
          VoiceOutputDevice(
            kind: VoiceOutputDeviceKind.bluetooth,
            name: 'Buds',
          ),
        ],
      );
      expect(notice?.kind, DeviceNoticeKind.outputLost);
      expect(notice?.outputName, 'Buds');
    });

    test('wired unplugged to a Bluetooth headset with no name says it is '
        'on Bluetooth, not the default speakers', () {
      final DeviceNotice? notice = planAndroidOutputNotice(
        previousRoutes: const <VoiceOutputRoute>{
          VoiceOutputRoute.speaker,
          VoiceOutputRoute.headset,
          VoiceOutputRoute.bluetooth,
        },
        currentRoutes: const <VoiceOutputRoute>{
          VoiceOutputRoute.speaker,
          VoiceOutputRoute.bluetooth,
        },
        preference: VoiceOutputRoute.speaker,
        override: null,
        devices: const <VoiceOutputDevice>[
          VoiceOutputDevice(kind: VoiceOutputDeviceKind.bluetooth),
        ],
      );
      expect(notice?.kind, DeviceNoticeKind.outputLost);
      expect(notice?.outputName, isNull);
      expect(notice?.outputRoute, VoiceOutputRoute.bluetooth);
    });

    test('nothing without a baseline, a loss, or when the earpiece takes '
        'over', () {
      expect(
        planAndroidOutputNotice(
          previousRoutes: null,
          currentRoutes: const <VoiceOutputRoute>{VoiceOutputRoute.speaker},
          preference: VoiceOutputRoute.speaker,
          override: null,
          devices: const <VoiceOutputDevice>[],
        ),
        isNull,
      );
      expect(
        planAndroidOutputNotice(
          previousRoutes: const <VoiceOutputRoute>{VoiceOutputRoute.speaker},
          currentRoutes: const <VoiceOutputRoute>{
            VoiceOutputRoute.speaker,
            VoiceOutputRoute.headset,
          },
          preference: VoiceOutputRoute.speaker,
          override: null,
          devices: const <VoiceOutputDevice>[],
        ),
        isNull,
      );
      expect(
        planAndroidOutputNotice(
          previousRoutes: const <VoiceOutputRoute>{
            VoiceOutputRoute.earpiece,
            VoiceOutputRoute.speaker,
            VoiceOutputRoute.headset,
          },
          currentRoutes: const <VoiceOutputRoute>{
            VoiceOutputRoute.earpiece,
            VoiceOutputRoute.speaker,
          },
          preference: VoiceOutputRoute.earpiece,
          override: null,
          devices: const <VoiceOutputDevice>[],
        ),
        isNull,
      );
    });
  });

  test('PreferredAudioDevices round-trips its stored form', () {
    expect(PreferredAudioDevices.fromList(_headset.toList()), _headset);
    expect(
      PreferredAudioDevices.fromList(const <String>[]),
      PreferredAudioDevices.none,
    );
    expect(
      PreferredAudioDevices.fromList(const <String>['', '', 'out', 'Out']),
      const PreferredAudioDevices(outputId: 'out', outputLabel: 'Out'),
    );
  });
}
