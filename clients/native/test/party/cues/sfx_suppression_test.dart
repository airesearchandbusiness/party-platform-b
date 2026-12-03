import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/party/cues/sfx_suppression.dart';

void main() {
  group('suppressSfx', () {
    test('streamer sound muting silences chatter, mentions and joins', () {
      for (final FluxerSfxClip clip in <FluxerSfxClip>[
        FluxerSfxClip.message,
        FluxerSfxClip.mention,
        FluxerSfxClip.directMessage,
        FluxerSfxClip.sameChannelMessage,
        FluxerSfxClip.userJoin,
        FluxerSfxClip.userLeave,
        FluxerSfxClip.viewerJoin,
      ]) {
        expect(
          suppressSfx(clip, streamerDisablesSounds: true),
          isTrue,
          reason: clip.name,
        );
      }
    });

    test('never silences own cues or the ring', () {
      for (final FluxerSfxClip clip in <FluxerSfxClip>[
        FluxerSfxClip.mute,
        FluxerSfxClip.unmute,
        FluxerSfxClip.deaf,
        FluxerSfxClip.pttActive,
        FluxerSfxClip.pttInactive,
        FluxerSfxClip.voiceReconnected,
        FluxerSfxClip.voiceConnectionLost,
        FluxerSfxClip.incomingRing,
      ]) {
        expect(
          suppressSfx(clip, streamerDisablesSounds: true),
          isFalse,
          reason: clip.name,
        );
      }
    });

    test('nothing is silenced while streamer sound muting is off', () {
      for (final FluxerSfxClip clip in FluxerSfxClip.values) {
        expect(suppressSfx(clip, streamerDisablesSounds: false), isFalse);
      }
    });
  });

  group('partySfxSuppressor', () {
    test('combines streamer muting with the social policy', () {
      bool streamer = false;
      bool deaf = false;
      DateTime now = DateTime(2026);
      final bool Function(FluxerSfxClip) suppress = partySfxSuppressor(
        streamerDisablesSounds: () => streamer,
        selfDeafened: () => deaf,
        participantCount: () => 3,
        now: () => now,
      );

      expect(suppress(FluxerSfxClip.userJoin), isFalse);
      now = now.add(const Duration(milliseconds: 500));
      expect(suppress(FluxerSfxClip.userJoin), isTrue, reason: 'coalesced');

      now = now.add(const Duration(seconds: 5));
      deaf = true;
      expect(suppress(FluxerSfxClip.userJoin), isTrue);
      expect(suppress(FluxerSfxClip.undeaf), isFalse);

      deaf = false;
      streamer = true;
      expect(suppress(FluxerSfxClip.message), isTrue);
      expect(suppress(FluxerSfxClip.mute), isFalse);
      expect(suppress(FluxerSfxClip.incomingRing), isFalse);
    });

    test('own cues and the ring read no state at all', () {
      Never fail() => throw StateError('read');
      final bool Function(FluxerSfxClip) suppress = partySfxSuppressor(
        streamerDisablesSounds: fail,
        selfDeafened: fail,
        participantCount: fail,
      );
      expect(suppress(FluxerSfxClip.mute), isFalse);
      expect(suppress(FluxerSfxClip.incomingRing), isFalse);
    });

    test('while deafened a mention still plays, chatter does not', () {
      final bool Function(FluxerSfxClip) suppress = partySfxSuppressor(
        streamerDisablesSounds: () => false,
        selfDeafened: () => true,
        participantCount: () => 3,
      );
      expect(suppress(FluxerSfxClip.mention), isFalse);
      expect(suppress(FluxerSfxClip.sameChannelMessage), isTrue);
    });

    test('a suppressed join does not start a coalescing window', () {
      bool streamer = true;
      DateTime now = DateTime(2026);
      final bool Function(FluxerSfxClip) suppress = partySfxSuppressor(
        streamerDisablesSounds: () => streamer,
        selfDeafened: () => false,
        participantCount: () => 3,
        now: () => now,
      );
      expect(suppress(FluxerSfxClip.userJoin), isTrue);
      streamer = false;
      now = now.add(const Duration(milliseconds: 100));
      expect(suppress(FluxerSfxClip.userJoin), isFalse);
    });
  });
}
