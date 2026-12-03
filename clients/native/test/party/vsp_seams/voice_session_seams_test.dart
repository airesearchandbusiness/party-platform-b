import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:livekit_client/livekit_client.dart';

import '../support/voice_session_harness.dart';

const MediaDevice _headsetMic = MediaDevice(
  'headset-mic',
  'Headset microphone',
  'audioinput',
  null,
);

const MediaDevice _speakers = MediaDevice(
  'speakers',
  'Speakers',
  'audiooutput',
  null,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('production defaults', () {
    test('the static hooks are unset unless a test installs them', () {
      expect(VoiceSession.debugOnMicrophoneGateApplied, isNull);
      expect(VoiceSession.debugDeviceChangeStream, isNull);
    });
  });

  group('debugOnMicrophoneGateApplied', () {
    test('sees each gate value the transmit state produces', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        mesh: true,
      );
      final VoiceTransmitHold hold = harness.container.read(
        voiceTransmitHoldProvider.notifier,
      );

      Future<void> voiceActivity({required bool open}) async {
        hold.setVoiceActivityOpen(open: open);
        await harness.pumpMicrotasks();
      }

      await voiceActivity(open: false);
      await voiceActivity(open: true);

      expect(harness.gateCalls, <bool>[false, true]);
      // The hook runs first; the real gate still reaches the transport.
      expect(
        harness.mesh!
            .callsTo(FakeVoiceMeshTransport.setMicrophoneGateCall)
            .map((RecordedMeshCall call) => call.value),
        <bool>[false, true],
      );
    });

    test('sees the closed gate when the microphone is re-enabled', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create()
        ..seedConnected(selfMute: true);
      harness.container
          .read(voiceTransmitHoldProvider.notifier)
          .setVoiceActivityOpen(open: false);
      await harness.pumpMicrotasks();
      harness.gateCalls.clear();

      await harness.session.setSelfMute(isMuted: false);
      await harness.pumpMicrotasks();

      expect(
        harness.applicator
            .callsTo(FakeVoiceSettingsApplicator.setMicrophoneEnabledCall)
            .single
            .enabled,
        isTrue,
      );
      expect(harness.gateCalls, <bool>[false]);
    });
  });

  test(
    'a failing microphone is recorded and the gate is not applied',
    () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create()
        ..seedConnected(selfMute: true);
      harness.applicator.microphoneFailure = Exception('device busy');
      await harness.pumpMicrotasks();
      harness.gateCalls.clear();

      await harness.session.setSelfMute(isMuted: false);
      await harness.pumpMicrotasks();

      expect(
        harness.applicator
            .callsTo(FakeVoiceSettingsApplicator.setMicrophoneEnabledCall)
            .single
            .enabled,
        isTrue,
      );
      expect(harness.gateCalls, isEmpty);
    },
  );

  group('debugOnVoiceSettingsChanged', () {
    test('a processing change refreshes the LiveKit microphone', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      const VoiceSettingsState previous = VoiceSettingsState();
      final VoiceSettingsState next = previous.copyWith(
        inputDeviceId: 'usb-mic',
      );

      await harness.session.debugOnVoiceSettingsChanged(previous, next);

      expect(
        harness.applicator
            .callsTo(FakeVoiceSettingsApplicator.refreshMicrophoneCall)
            .single
            .enabled,
        isTrue,
      );
    });

    test('a processing change refreshes the mesh microphone', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        mesh: true,
      );
      const VoiceSettingsState previous = VoiceSettingsState();
      final VoiceSettingsState next = previous.copyWith(
        inputDeviceId: 'usb-mic',
      );

      await harness.session.debugOnVoiceSettingsChanged(previous, next);

      expect(
        harness.mesh!.callsTo(FakeVoiceMeshTransport.refreshMicrophoneCall),
        hasLength(1),
      );
    });

    test(
      're-applies the closed gate after an input-device change restarts '
      'the microphone',
      () async {
        // Known gap, pinned here so it stays visible: a mid-call settings
        // change restarts capture but does not re-run the microphone gate,
        // so with push-to-talk or a closed voice-activity gate the new
        // LiveKit track may transmit while the UI says it is gated.
        final VoiceSessionHarness harness = VoiceSessionHarness.create(
          inVoice: true,
        );
        harness.container
            .read(voiceTransmitHoldProvider.notifier)
            .setVoiceActivityOpen(open: false);
        await harness.pumpMicrotasks();
        harness.gateCalls.clear();
        const VoiceSettingsState previous = VoiceSettingsState();

        await harness.session.debugOnVoiceSettingsChanged(
          previous,
          previous.copyWith(inputDeviceId: 'usb-mic'),
        );
        await harness.pumpMicrotasks();

        expect(
          harness.applicator.callsTo(
            FakeVoiceSettingsApplicator.refreshMicrophoneCall,
          ),
          hasLength(1),
        );
        expect(harness.gateCalls, contains(false));
      },
      skip:
          'known gap: gate not re-applied after mic refresh; fixed by '
          'w1-ptt-safety',
    );

    test('does nothing outside a call', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create();
      const VoiceSettingsState previous = VoiceSettingsState();

      await harness.session.debugOnVoiceSettingsChanged(
        previous,
        previous.copyWith(inputDeviceId: 'usb-mic'),
      );

      expect(harness.applicator.calls, isEmpty);
    });
  });

  group('device changes', () {
    test('emitDeviceChange reaches the recovery handler', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      final VoiceSettings settings = harness.container.read(
        voiceSettingsProvider.notifier,
      );
      await settings.setOutputDeviceId('usb-headset');
      await harness.pumpMicrotasks();

      // The first list only records the baseline.
      await harness.emitDeviceChange(<MediaDevice>[_headsetMic, _speakers]);
      await harness.settleDeviceRecovery();
      expect(
        harness.container.read(voiceSettingsProvider).outputDeviceId,
        'usb-headset',
      );

      // The output list changed and the configured device is not in it, so
      // the desktop recovery path falls back to the system default.
      await harness.emitDeviceChange(<MediaDevice>[_headsetMic]);
      expect(
        harness.container.read(voiceSettingsProvider).outputDeviceId,
        'usb-headset',
        reason: 'recovery is debounced',
      );
      await harness.settleDeviceRecovery();

      expect(
        harness.container.read(voiceSettingsProvider).outputDeviceId,
        kDefaultVoiceDeviceId,
      );
    });

    test('debugRecoverAudioAfterDeviceChange refreshes a missing input '
        'device', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      await harness.container
          .read(voiceSettingsProvider.notifier)
          .setInputDeviceId('usb-mic');
      await harness.pumpMicrotasks();

      // The first call records the baseline; the second sees the change.
      await harness.session.debugRecoverAudioAfterDeviceChange(
        inputIds: <String>{'usb-mic', 'headset-mic'},
        outputIds: <String>{'speakers'},
      );
      expect(
        harness.applicator.callsTo(
          FakeVoiceSettingsApplicator.refreshMicrophoneAfterRouteChangeCall,
        ),
        isEmpty,
      );
      await harness.session.debugRecoverAudioAfterDeviceChange(
        inputIds: <String>{'headset-mic'},
        outputIds: <String>{'speakers'},
      );

      expect(
        harness.applicator.callsTo(
          FakeVoiceSettingsApplicator.refreshMicrophoneAfterRouteChangeCall,
        ),
        hasLength(1),
      );
    });
  });

  group('room events', () {
    test('RoomReconnectingEvent sets isReconnecting', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      expect(harness.state.isReconnecting, isFalse);

      await harness.emitRoomEvent(const RoomReconnectingEvent());

      expect(harness.state.isReconnecting, isTrue);
    });

    test('RoomReconnectedEvent clears isReconnecting', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      await harness.emitRoomEvent(const RoomReconnectingEvent());

      await harness.emitRoomEvent(const RoomReconnectedEvent());

      expect(harness.state.isReconnecting, isFalse);
    });

    test('events from an unbound room are ignored', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      final Room stray = Room();
      addTearDown(stray.dispose);

      // ignore: invalid_use_of_internal_member -- stands in for the LiveKit engine of a room the session never bound.
      stray.events.emit(const RoomReconnectingEvent());
      await harness.pumpMicrotasks();

      expect(harness.state.isReconnecting, isFalse);
      expect(harness.sfx.played, isEmpty);
    });
  });
}
