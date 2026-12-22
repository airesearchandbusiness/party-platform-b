import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/shot_caller/voice_duck_envelope.dart';

const VoiceDuckTiming _timing = VoiceDuckTiming(
  hold: Duration(milliseconds: 800),
);
const double _target = 0.3;

Duration _ms(int ms) => Duration(milliseconds: ms);

VoiceDuckState _step(
  VoiceDuckState s,
  int at, {
  required bool speaking,
  double target = _target,
}) => stepVoiceDuck(
  s,
  now: _ms(at),
  callerSpeaking: speaking,
  targetGain: target,
  timing: _timing,
);

/// Steps through [times] with the same input.
VoiceDuckState _run(
  VoiceDuckState s,
  Iterable<int> times, {
  required bool speaking,
}) {
  VoiceDuckState state = s;
  for (final int at in times) {
    state = _step(state, at, speaking: speaking);
  }
  return state;
}

/// Lowered since 1120, the caller still talking.
VoiceDuckState _ducked() =>
    _run(VoiceDuckState.idle, <int>[1000, 1120], speaking: true);

void main() {
  test('a full cycle: down, hold, and back to exactly 1', () {
    VoiceDuckState s = _step(VoiceDuckState.idle, 1000, speaking: true);
    expect((s.phase, s.gain), (VoiceDuckPhase.attack, 1.0));
    s = _step(s, 1060, speaking: true);
    // Halfway in decibels, not in gain.
    expect(s.gain, closeTo(0.5477, 0.0001));
    s = _step(s, 1120, speaking: true);
    expect((s.phase, s.gain), (VoiceDuckPhase.ducked, _target));
    s = _step(s, 5000, speaking: false);
    expect((s.phase, s.gain), (VoiceDuckPhase.hold, _target));
    s = _step(s, 5799, speaking: false);
    expect((s.phase, s.gain), (VoiceDuckPhase.hold, _target));
    s = _step(s, 5800, speaking: false);
    expect(s.phase, VoiceDuckPhase.release);
    expect(s.gain, _target);
    s = _step(s, 6000, speaking: false);
    expect(s.gain, closeTo(0.5477, 0.0001));
    s = _step(s, 6200, speaking: false);
    expect(s, VoiceDuckState.idle);
    expect(s.gain == 1.0, isTrue);
  });

  test('both ramps only ever move one way', () {
    VoiceDuckState s = _step(VoiceDuckState.idle, 0, speaking: true);
    double last = s.gain;
    for (int at = 10; at <= 120; at += 10) {
      s = _step(s, at, speaking: true);
      expect(s.gain, lessThan(last), reason: 'attack at $at');
      last = s.gain;
    }
    s = _run(s, <int>[200, 1000], speaking: false);
    expect(s.phase, VoiceDuckPhase.release);
    last = s.gain;
    for (int at = 1010; at <= 1400; at += 10) {
      s = _step(s, at, speaking: false);
      expect(s.gain, greaterThan(last), reason: 'release at $at');
      last = s.gain;
    }
    expect(last, 1.0);
  });

  test('a pause shorter than the hold changes nothing', () {
    VoiceDuckState s = _step(_ducked(), 2000, speaking: false);
    s = _step(s, 2500, speaking: false);
    expect(s.gain, _target);
    s = _step(s, 2700, speaking: true);
    expect((s.phase, s.gain), (VoiceDuckPhase.ducked, _target));
    // The next pause gets the whole hold again.
    s = _run(s, <int>[3000, 3799], speaking: false);
    expect(s.phase, VoiceDuckPhase.hold);
  });

  test('speech while they come back lowers them again without a jump', () {
    VoiceDuckState s = _run(_ducked(), <int>[2000, 2800], speaking: false);
    s = _step(s, 3000, speaking: false);
    final double reached = s.gain;
    expect(reached, inExclusiveRange(_target, 1));
    s = _step(s, 3000, speaking: true);
    expect((s.phase, s.gain), (VoiceDuckPhase.attack, reached));
    s = _step(s, 3040, speaking: true);
    expect(s.gain, inExclusiveRange(_target, reached));
    s = _step(s, 3120, speaking: true);
    expect((s.phase, s.gain), (VoiceDuckPhase.ducked, _target));
  });

  test('a one-word call still finishes the drop and holds', () {
    VoiceDuckState s = _step(VoiceDuckState.idle, 0, speaking: true);
    s = _step(s, 40, speaking: false);
    expect(s.phase, VoiceDuckPhase.attack);
    s = _step(s, 120, speaking: false);
    expect((s.phase, s.gain), (VoiceDuckPhase.hold, _target));
    s = _step(s, 919, speaking: false);
    expect(s.phase, VoiceDuckPhase.hold);
    s = _step(s, 920, speaking: false);
    expect(s.phase, VoiceDuckPhase.release);
  });

  test('a changed level ramps from where the gain is', () {
    final VoiceDuckState hold = _step(_ducked(), 2000, speaking: false);
    for (final (VoiceDuckState from, bool speaking, VoiceDuckPhase after)
        in <(VoiceDuckState, bool, VoiceDuckPhase)>[
          (_ducked(), true, VoiceDuckPhase.ducked),
          (hold, false, VoiceDuckPhase.hold),
        ]) {
      VoiceDuckState s = _step(from, 2100, speaking: speaking, target: 0.6);
      expect((s.phase, s.gain), (VoiceDuckPhase.attack, _target));
      s = _step(s, 2160, speaking: speaking, target: 0.6);
      expect(s.gain, inExclusiveRange(_target, 0.6));
      s = _step(s, 2220, speaking: speaking, target: 0.6);
      expect((s.phase, s.gain), (after, 0.6));
    }
    // During the drop itself, too.
    VoiceDuckState s = _run(VoiceDuckState.idle, <int>[0, 60], speaking: true);
    final double reached = s.gain;
    s = _step(s, 60, speaking: true, target: 0.8);
    expect((s.phase, s.gain), (VoiceDuckPhase.attack, reached));
  });

  test('a late tick lands where the clock says', () {
    final VoiceDuckState drop = _step(VoiceDuckState.idle, 0, speaking: true);
    expect(_step(drop, 9000, speaking: true).phase, VoiceDuckPhase.ducked);
    final VoiceDuckState hold = _step(_ducked(), 2000, speaking: false);
    // 200 ms into the release that was due at 2800.
    expect(_step(hold, 3000, speaking: false).gain, closeTo(0.5477, 0.0001));
    expect(_step(hold, 9000, speaking: false), VoiceDuckState.idle);
  });

  test('time going backwards counts as no time', () {
    VoiceDuckState s = _step(VoiceDuckState.idle, 1000, speaking: true);
    s = _step(s, 500, speaking: true);
    expect((s.phase, s.gain), (VoiceDuckPhase.attack, 1.0));
    expect(nextVoiceDuckWake(s, now: _ms(500), timing: _timing), _ms(40));
    final VoiceDuckState hold = _step(_ducked(), 2000, speaking: false);
    expect(_step(hold, 0, speaking: false), hold);
  });

  test('when to step next', () {
    Duration? wake(VoiceDuckState s, int at) =>
        nextVoiceDuckWake(s, now: _ms(at), timing: _timing);
    final VoiceDuckState attack = _step(
      VoiceDuckState.idle,
      1000,
      speaking: true,
    );
    final VoiceDuckState hold = _step(_ducked(), 2000, speaking: false);
    final VoiceDuckState release = _step(hold, 2800, speaking: false);

    expect(wake(VoiceDuckState.idle, 9), isNull);
    expect(wake(_ducked(), 9000), isNull);
    expect(wake(attack, 1000), _ms(40));
    expect(wake(attack, 1100), _ms(20));
    expect(wake(attack, 1120), _ms(1));
    expect(wake(attack, 9000), _ms(1));
    expect(wake(hold, 2000), _ms(800));
    expect(wake(hold, 2700), _ms(100));
    expect(wake(hold, 9000), _ms(1));
    expect(wake(release, 2800), _ms(40));
    expect(wake(release, 3190), _ms(10));
    // Rounded up: timers drop the part below a millisecond.
    expect(
      nextVoiceDuckWake(
        attack,
        now: const Duration(microseconds: 1100500),
        timing: _timing,
      ),
      _ms(20),
    );
    expect(
      nextVoiceDuckWake(
        attack,
        now: _ms(1000),
        timing: _timing,
        tick: Duration.zero,
      ),
      _ms(1),
    );
  });

  test('equal states and timings are equal', () {
    expect(_ducked(), _ducked());
    expect(_ducked().hashCode, _ducked().hashCode);
    expect(_ducked(), isNot(VoiceDuckState.idle));
    expect(_timing, VoiceDuckTiming(hold: _ms(800)));
    expect(_timing, isNot(VoiceDuckTiming(hold: _ms(300))));
  });
}
