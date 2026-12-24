import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

const ShotCallerCallKey _call = ShotCallerCallKey(
  guildId: 'g-1',
  channelId: 'voice-1',
);

ShotCallerMarks _marks(Set<String> ids, {Duration? leftAt}) =>
    ShotCallerMarks(callKey: _call, userIds: ids, leftAt: leftAt);

Set<String> _audible({
  Set<String> marked = const <String>{'lead'},
  Set<String> speaking = const <String>{'lead'},
  Set<String> present = const <String>{'lead', 'a'},
  String? self = 'me',
  Map<String, bool> mutes = const <String, bool>{},
  Set<String> blocked = const <String>{},
  Map<String, int> volumes = const <String, int>{},
}) => audibleSpeakingCallers(
  marked: marked,
  speaking: speaking,
  present: present,
  selfUserId: self,
  localMutes: mutes,
  blocked: blocked,
  volumes: volumes,
);

void main() {
  group('audibleSpeakingCallers', () {
    test('a marked person who talks counts, at any volume above 0', () {
      expect(_audible(), <String>{'lead'});
      expect(_audible(volumes: <String, int>{'lead': 1}), <String>{'lead'});
      expect(_audible(mutes: <String, bool>{'lead': false}), <String>{'lead'});
    });

    test('nobody the player cannot hear counts', () {
      final Map<String, Set<String>> cases = <String, Set<String>>{
        'not marked': _audible(marked: <String>{'a'}),
        'silent': _audible(speaking: <String>{'a'}),
        'left the channel': _audible(present: <String>{'a'}),
        'the player': _audible(self: 'lead'),
        'muted': _audible(mutes: <String, bool>{'lead': true}),
        'blocked': _audible(blocked: <String>{'lead'}),
        'at 0%': _audible(volumes: <String, int>{'lead': 0}),
      };
      for (final MapEntry<String, Set<String>>(
            key: String reason,
            value: Set<String> got,
          )
          in cases.entries) {
        expect(got, isEmpty, reason: reason);
      }
    });

    test('one of two callers is enough', () {
      expect(
        _audible(
          marked: <String>{'lead', 'a'},
          mutes: <String, bool>{'lead': true},
          speaking: <String>{'lead', 'a'},
        ),
        <String>{'a'},
      );
    });
  });

  test('allowed only while connected, on and able to hear', () {
    for (final VoiceConnectionPhase phase in VoiceConnectionPhase.values) {
      expect(
        shotCallerDuckAllowed(enabled: true, phase: phase, selfDeafened: false),
        phase == VoiceConnectionPhase.connected,
        reason: phase.name,
      );
    }
    expect(
      shotCallerDuckAllowed(
        enabled: true,
        phase: VoiceConnectionPhase.connected,
        selfDeafened: true,
      ),
      isFalse,
    );
    expect(
      shotCallerDuckAllowed(
        enabled: false,
        phase: VoiceConnectionPhase.connected,
        selfDeafened: false,
      ),
      isFalse,
    );
  });

  test('marksAfterCallChange', () {
    const Duration left = Duration(minutes: 1);
    const Duration grace = kShotCallerRejoinGrace;
    const Duration tick = Duration(milliseconds: 1);
    final ShotCallerMarks inCall = _marks(const <String>{'lead'});
    final ShotCallerMarks away = _marks(const <String>{'lead'}, leftAt: left);
    const ShotCallerCallKey otherChannel = ShotCallerCallKey(
      guildId: 'g-1',
      channelId: 'voice-2',
    );
    const ShotCallerCallKey otherGuild = ShotCallerCallKey(
      guildId: 'g-2',
      channelId: 'voice-1',
    );
    for (final (
          String reason,
          ShotCallerMarks marks,
          ShotCallerCallKey? next,
          Duration now,
          ShotCallerMarks expected,
        )
        in <
          (
            String,
            ShotCallerMarks,
            ShotCallerCallKey?,
            Duration,
            ShotCallerMarks,
          )
        >[
          ('same call', inCall, _call, left, inCall),
          ('left', inCall, null, left, away),
          ('still away', away, null, left + tick, away),
          ('back just in time', away, _call, left + grace - tick, inCall),
          (
            'back too late',
            away,
            _call,
            left + grace + tick,
            ShotCallerMarks.none,
          ),
          ('moved channel', inCall, otherChannel, left, ShotCallerMarks.none),
          ('moved guild', inCall, otherGuild, left, ShotCallerMarks.none),
          ('joined another', away, otherChannel, left, ShotCallerMarks.none),
          (
            'nobody marked',
            ShotCallerMarks.none,
            null,
            left,
            ShotCallerMarks.none,
          ),
        ]) {
      expect(
        marksAfterCallChange(marks, next: next, now: now),
        expected,
        reason: reason,
      );
    }
  });

  group('toggleShotCaller', () {
    test('marks, unmarks and keeps the call', () {
      final ShotCallerToggleResult on = toggleShotCaller(
        _marks(const <String>{'a'}),
        'lead',
        selfUserId: 'me',
      );
      expect(on.outcome, ShotCallerToggleOutcome.marked);
      expect(on.marks, _marks(const <String>{'a', 'lead'}));
      final ShotCallerToggleResult off = toggleShotCaller(
        on.marks,
        'a',
        selfUserId: 'me',
      );
      expect(off.outcome, ShotCallerToggleOutcome.unmarked);
      expect(off.marks, _marks(const <String>{'lead'}));
    });

    test('refuses the player, an empty id and a sixth person', () {
      final ShotCallerMarks full = _marks(<String>{
        for (int i = 0; i < kMaxShotCallers; i++) 'u$i',
      });
      for (final (ShotCallerMarks marks, String id, ShotCallerToggleOutcome out)
          in <(ShotCallerMarks, String, ShotCallerToggleOutcome)>[
            (
              _marks(const <String>{}),
              'me',
              ShotCallerToggleOutcome.notAllowed,
            ),
            (_marks(const <String>{}), '', ShotCallerToggleOutcome.notAllowed),
            (full, 'six', ShotCallerToggleOutcome.limitReached),
          ]) {
        final ShotCallerToggleResult result = toggleShotCaller(
          marks,
          id,
          selfUserId: 'me',
        );
        expect(result.outcome, out);
        expect(identical(result.marks, marks), isTrue);
      }
      // A full list can still lose someone.
      expect(
        toggleShotCaller(full, 'u0', selfUserId: 'me').marks.userIds,
        hasLength(kMaxShotCallers - 1),
      );
    });
  });

  test('marksIn matches the current call only, private calls included', () {
    final ShotCallerMarks marks = _marks(const <String>{'lead'});
    bool on(
      ShotCallerMarks m, {
      String? guild = 'g-1',
      String channel = 'voice-1',
      String user = 'lead',
    }) => m.marksIn(guildId: guild, channelId: channel, userId: user);
    expect(on(marks), isTrue);
    expect(on(marks, user: 'a'), isFalse);
    expect(on(marks, channel: 'voice-2'), isFalse);
    expect(on(marks, guild: null), isFalse);
    expect(on(_marks(const <String>{'lead'}, leftAt: Duration.zero)), isFalse);
    const ShotCallerMarks private = ShotCallerMarks(
      callKey: ShotCallerCallKey(channelId: 'voice-1'),
      userIds: <String>{'lead'},
    );
    expect(on(private, guild: null), isTrue);
    expect(on(private, guild: ''), isTrue);
  });

  test('marks never print who is marked', () {
    expect(_marks(const <String>{'lead'}).toString(), isNot(contains('lead')));
  });
}
