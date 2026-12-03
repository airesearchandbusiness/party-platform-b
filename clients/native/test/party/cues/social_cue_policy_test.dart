import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/party/cues/social_cue_policy.dart';

final DateTime _t0 = DateTime(2026, 12, 3, 20);

bool _allow(
  FluxerSfxClip clip, {
  bool deaf = false,
  int participants = 4,
  DateTime? last,
}) => allowSocialCue(
  clip: clip,
  selfDeafened: deaf,
  now: _t0,
  lastPresenceCueAt: last,
  participantCount: participants,
);

void main() {
  group('allowSocialCue', () {
    test('deafened blocks joins, leaves and same-channel chatter', () {
      expect(_allow(FluxerSfxClip.userJoin, deaf: true), isFalse);
      expect(_allow(FluxerSfxClip.userLeave, deaf: true), isFalse);
      expect(_allow(FluxerSfxClip.viewerJoin, deaf: true), isFalse);
      expect(_allow(FluxerSfxClip.sameChannelMessage, deaf: true), isFalse);
    });

    test('deafened still allows own cues, DMs and mentions', () {
      expect(_allow(FluxerSfxClip.undeaf, deaf: true), isTrue);
      expect(_allow(FluxerSfxClip.voiceReconnected, deaf: true), isTrue);
      expect(_allow(FluxerSfxClip.voiceConnectionLost, deaf: true), isTrue);
      expect(_allow(FluxerSfxClip.mention, deaf: true), isTrue);
      expect(_allow(FluxerSfxClip.directMessage, deaf: true), isTrue);
      expect(_allow(FluxerSfxClip.incomingRing, deaf: true), isTrue);
    });

    test('above the participant cap joins are dropped', () {
      expect(
        _allow(FluxerSfxClip.userJoin, participants: kSocialCueMaxParticipants),
        isTrue,
      );
      expect(
        _allow(
          FluxerSfxClip.userJoin,
          participants: kSocialCueMaxParticipants + 1,
        ),
        isFalse,
      );
      expect(_allow(FluxerSfxClip.mute, participants: 200), isTrue);
    });

    test('feedback clips ignore the coalescing window', () {
      expect(_allow(FluxerSfxClip.mute, last: _t0), isTrue);
    });
  });

  group('SocialCueGate', () {
    int countAllowed(List<Duration> offsets) {
      final SocialCueGate gate = SocialCueGate();
      return offsets
          .where(
            (Duration d) => gate.allow(
              FluxerSfxClip.userJoin,
              selfDeafened: false,
              participantCount: 5,
              now: _t0.add(d),
            ),
          )
          .length;
    }

    test('three joins within 1.5 s give one cue', () {
      expect(
        countAllowed(const <Duration>[
          Duration.zero,
          Duration(milliseconds: 700),
          Duration(milliseconds: 1500),
        ]),
        1,
      );
    });

    test('two joins 2.1 s apart give two cues', () {
      expect(
        countAllowed(const <Duration>[
          Duration.zero,
          Duration(milliseconds: 2100),
        ]),
        2,
      );
    });

    test('own cues between joins do not reset the window', () {
      final SocialCueGate gate = SocialCueGate();
      bool allow(FluxerSfxClip clip, int ms) => gate.allow(
        clip,
        selfDeafened: false,
        participantCount: 5,
        now: _t0.add(Duration(milliseconds: ms)),
      );
      expect(allow(FluxerSfxClip.userJoin, 0), isTrue);
      expect(allow(FluxerSfxClip.mute, 100), isTrue);
      expect(allow(FluxerSfxClip.mute, 200), isTrue);
      expect(allow(FluxerSfxClip.viewerJoin, 1000), isFalse);
      expect(allow(FluxerSfxClip.userJoin, 2000), isTrue);
    });

    test('a leave 1 s after a join still plays: two cues', () {
      final SocialCueGate gate = SocialCueGate();
      bool allow(FluxerSfxClip clip, int ms) => gate.allow(
        clip,
        selfDeafened: false,
        participantCount: 5,
        now: _t0.add(Duration(milliseconds: ms)),
      );
      expect(allow(FluxerSfxClip.userJoin, 0), isTrue);
      expect(allow(FluxerSfxClip.userLeave, 1000), isTrue);
      expect(allow(FluxerSfxClip.viewerLeave, 1500), isFalse);
      expect(allow(FluxerSfxClip.userJoin, 1800), isFalse);
    });

    test('arrivals and departures are told apart', () {
      expect(isPresenceArrival(FluxerSfxClip.userJoin), isTrue);
      expect(isPresenceArrival(FluxerSfxClip.userMove), isTrue);
      expect(isPresenceArrival(FluxerSfxClip.viewerJoin), isTrue);
      expect(isPresenceArrival(FluxerSfxClip.userLeave), isFalse);
      expect(isPresenceArrival(FluxerSfxClip.viewerLeave), isFalse);
    });
  });
}
