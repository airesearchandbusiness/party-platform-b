import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../helpers/test_account_user_id.dart';
import '../support/voice_session_harness.dart';

/// A captured microphone, open until something closes it.
class _MicTrack implements MediaStreamTrack {
  @override
  bool enabled = true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _AudioTrack implements LocalAudioTrack {
  @override
  final _MicTrack mediaStreamTrack = _MicTrack();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// ignore: avoid_implementing_value_types -- a stand-in, never compared
class _Publication implements LocalTrackPublication<LocalAudioTrack> {
  @override
  final _AudioTrack track = _AudioTrack();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// ignore: avoid_implementing_value_types -- a stand-in, never compared
class _Participant implements LocalParticipant {
  _Publication? mic;
  final List<bool> micOpenDuringCamera = <bool>[];

  @override
  Future<LocalTrackPublication?> setCameraEnabled(
    bool enabled, {
    CameraCaptureOptions? cameraCaptureOptions,
  }) async {
    micOpenDuringCamera.add(mic!.track.mediaStreamTrack.enabled);
    return null;
  }

  @override
  LocalTrackPublication<LocalTrack>? getTrackPublicationBySource(
    TrackSource source,
  ) => source == TrackSource.microphone ? mic : null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A room the call has moved to: joined, with nothing published yet.
class _JoinedRoom extends Room {
  final _Participant me = _Participant();

  @override
  LocalParticipant? get localParticipant => me;
}

/// Publishes an open microphone, as the SDK does.
class _Applicator extends FakeVoiceSettingsApplicator {
  @override
  Future<void> setMicrophoneEnabled({
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    int? channelBitrate,
  }) async {
    (room as _JoinedRoom).me.mic = _Publication();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final bool keyHeld in <bool>[false, true]) {
    test('a region change with the camera on publishes the microphone '
        '${keyHeld ? 'open while transmitting' : 'closed while the gate is'
                  ' closed'}', () async {
      final _Applicator applicator = _Applicator();
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        overrides: [
          voiceSettingsApplicatorProvider.overrideWithValue(applicator),
        ],
      );
      harness.container
          .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
          .update(
            const VoiceState(
              userId: kTestAccountUserId,
              channelId: 'harness-voice',
              guildId: 'harness-guild',
              connectionId: 'harness-connection',
              selfVideo: true,
            ),
          );
      harness.container
          .read(voiceTransmitHoldProvider.notifier)
          .setVoiceActivityOpen(open: keyHeld);
      await harness.pumpMicrotasks();

      final _JoinedRoom room = _JoinedRoom();
      addTearDown(room.dispose);
      await harness.session.debugRestoreLocalMediaAfterRegionHotSwap(room);

      expect(room.me.micOpenDuringCamera, <bool>[keyHeld]);
    });
  }
}
