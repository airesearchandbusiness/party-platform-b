import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';

import 'support/fake_voice_media.dart';

double _volume(
  int participant,
  int output, {
  double duckGain = 1,
  bool muted = false,
}) => resolveParticipantTrackVolume(
  participantVolumePercent: participant,
  outputVolumePercent: output,
  locallyMuted: muted,
  duckGain: duckGain,
);

Future<void> _applyAll(
  VoiceMediaRoom room, {
  double Function(String userId)? gainFor,
}) => applyAllParticipantVolumesToMedia(
  media: room,
  participantVolumes: const <String, int>{},
  participantLocalMutes: const <String, bool>{},
  outputVolumePercent: 100,
  duckGainFor: gainFor,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('resolveParticipantTrackVolume with a duck gain', () {
    test('a gain of 1 is exactly the volume without one', () {
      for (int participant = 0; participant <= 200; participant += 10) {
        for (int output = 0; output <= 200; output += 10) {
          expect(
            _volume(participant, output),
            composedBoostedVoiceTrackVolume(<int>[participant, output]),
            reason: '$participant/$output',
          );
        }
      }
    });

    test('multiplies the final volume, also of a boosted person', () {
      for (final (int participant, int output) in <(int, int)>[
        (100, 100),
        (150, 100),
        (200, 100),
        (100, 40),
        (180, 70),
      ]) {
        expect(
          _volume(participant, output, duckGain: 0.3),
          closeTo(_volume(participant, output) * 0.3, 1e-12),
          reason: '$participant/$output',
        );
      }
    });

    test('a local mute stays silent', () {
      expect(_volume(150, 100, duckGain: 0.3, muted: true), 0);
    });
  });

  group('the media passes', () {
    late VolumeChannel channel;
    setUp(() => channel = VolumeChannel.install());

    final FakeMediaRoom room = FakeMediaRoom(<VoiceMediaParticipant>[
      FakeMediaParticipant('a', <String>['a1', 'a2']),
      FakeMediaParticipant('b', <String>['b1']),
      FakeMediaParticipant('lead', <String>['l1']),
    ]);

    test('every track is sent before the first answer', () async {
      channel.gate = Completer<void>();
      final Future<void> all = _applyAll(
        room,
        gainFor: (String id) => id == 'lead' ? 1 : 0.5,
      );
      await pumpEventQueue();
      expect(channel.calls, <(String, double)>[
        ('a1', 0.5),
        ('a2', 0.5),
        ('b1', 0.5),
        ('l1', 1),
      ]);
      channel.gate!.complete();
      await all;

      channel
        ..calls.clear()
        ..gate = Completer<void>();
      final Future<void> one = applyParticipantVolumeToMedia(
        media: room,
        userId: 'a',
        participantVolumePercent: 100,
        outputVolumePercent: 100,
        duckGain: 0.5,
      );
      await pumpEventQueue();
      expect(channel.calls, <(String, double)>[('a1', 0.5), ('a2', 0.5)]);
      channel.gate!.complete();
      await one;
    });

    test('a track that has gone does not stop the others', () async {
      channel.gone.add('a1');
      await _applyAll(room, gainFor: (_) => 0.5);
      expect(channel.last.keys, <String>['a1', 'a2', 'b1', 'l1']);

      channel.calls.clear();
      await applyParticipantVolumeToMedia(
        media: room,
        userId: 'a',
        participantVolumePercent: 100,
        outputVolumePercent: 100,
      );
      expect(channel.last, <String, double>{'a1': 1, 'a2': 1});
    });

    test('of two overlapping passes the newer one wins', () async {
      channel.gate = Completer<void>();
      final Future<void> older = _applyAll(room, gainFor: (_) => 0.3);
      final Future<void> newer = _applyAll(room);
      await pumpEventQueue();
      channel.gate!.complete();
      await Future.wait(<Future<void>>[older, newer]);
      expect(channel.last, <String, double>{
        'a1': 1,
        'a2': 1,
        'b1': 1,
        'l1': 1,
      });
    });
  });
}
