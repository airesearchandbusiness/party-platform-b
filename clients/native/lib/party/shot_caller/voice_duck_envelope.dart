// How the volume of everyone else moves when a shot caller starts and stops
// talking. Pure: no timers, widgets or providers. The binding calls
// stepVoiceDuck on each change and tick, and nextVoiceDuckWake says when to
// call it next.

import 'dart:math' as math;

import 'package:flutter/foundation.dart' show immutable;

enum VoiceDuckPhase {
  /// Everyone at their own volume.
  idle,

  /// Going to the lowered volume.
  attack,

  /// Lowered while a shot caller talks.
  ducked,

  /// Still lowered for a moment after they stopped, so a breath between
  /// words does not bring the others back.
  hold,

  /// Coming back.
  release,
}

@immutable
class VoiceDuckState {
  const VoiceDuckState({
    required this.phase,
    required this.gain,
    required this.fromGain,
    required this.toGain,
    required this.phaseStartedAt,
  });

  /// Everyone at their own volume, with nothing going on.
  static const VoiceDuckState idle = VoiceDuckState(
    phase: VoiceDuckPhase.idle,
    gain: 1,
    fromGain: 1,
    toGain: 1,
    phaseStartedAt: Duration.zero,
  );

  final VoiceDuckPhase phase;

  /// The gain for everyone else at the time of the last step.
  final double gain;

  /// Where the current ramp started.
  final double fromGain;

  /// Where the current ramp ends; the level held in the other phases.
  final double toGain;

  final Duration phaseStartedAt;

  @override
  bool operator ==(Object other) =>
      other is VoiceDuckState &&
      other.phase == phase &&
      other.gain == gain &&
      other.fromGain == fromGain &&
      other.toGain == toGain &&
      other.phaseStartedAt == phaseStartedAt;

  @override
  int get hashCode =>
      Object.hash(phase, gain, fromGain, toGain, phaseStartedAt);

  @override
  String toString() =>
      'VoiceDuckState(${phase.name}, gain: $gain, $fromGain -> $toGain, '
      'since: $phaseStartedAt)';
}

@immutable
class VoiceDuckTiming {
  const VoiceDuckTiming({
    required this.hold,
    this.attack = const Duration(milliseconds: 120),
    this.release = const Duration(milliseconds: 400),
  });

  /// How long the others take to drop.
  final Duration attack;

  /// How long they stay down after the last word.
  final Duration hold;

  /// How long they take to come back.
  final Duration release;

  @override
  bool operator ==(Object other) =>
      other is VoiceDuckTiming &&
      other.attack == attack &&
      other.hold == hold &&
      other.release == release;

  @override
  int get hashCode => Object.hash(attack, hold, release);

  @override
  String toString() => 'VoiceDuckTiming($attack, $hold, $release)';
}

/// The state at [now].
///
/// Progress follows the clock, not the number of calls: after a stall the
/// gain is where it would have been. A [now] before the phase began counts
/// as no time passed.
VoiceDuckState stepVoiceDuck(
  VoiceDuckState s, {
  required Duration now,
  required bool callerSpeaking,
  required double targetGain,
  required VoiceDuckTiming timing,
}) {
  VoiceDuckState attackFrom(double gain) => VoiceDuckState(
    phase: VoiceDuckPhase.attack,
    gain: gain,
    fromGain: gain,
    toGain: targetGain,
    phaseStartedAt: now,
  );

  switch (s.phase) {
    case VoiceDuckPhase.idle:
      return callerSpeaking ? attackFrom(1) : VoiceDuckState.idle;

    case VoiceDuckPhase.attack:
      final double gain = _rampGain(s, now: now, length: timing.attack);
      if (s.toGain != targetGain) {
        return attackFrom(gain);
      }
      if (_elapsed(s, now) < timing.attack) {
        return _withGain(s, gain);
      }
      return _level(
        // The hold starts here even when they stopped during the attack, so
        // a one-word call keeps the others down for the whole hold.
        callerSpeaking ? VoiceDuckPhase.ducked : VoiceDuckPhase.hold,
        gain: s.toGain,
        at: now,
      );

    case VoiceDuckPhase.ducked:
      if (s.toGain != targetGain) {
        return attackFrom(s.gain);
      }
      return callerSpeaking
          ? s
          : _level(VoiceDuckPhase.hold, gain: s.gain, at: now);

    case VoiceDuckPhase.hold:
      if (s.toGain != targetGain) {
        return attackFrom(s.gain);
      }
      if (callerSpeaking) {
        return _level(VoiceDuckPhase.ducked, gain: s.gain, at: now);
      }
      if (_elapsed(s, now) < timing.hold) {
        return s;
      }
      final VoiceDuckState release = VoiceDuckState(
        phase: VoiceDuckPhase.release,
        gain: s.gain,
        fromGain: s.gain,
        toGain: 1,
        // The end of the hold, not now, so a late tick catches up.
        phaseStartedAt: s.phaseStartedAt + timing.hold,
      );
      return _stepRelease(release, now: now, length: timing.release);

    case VoiceDuckPhase.release:
      if (callerSpeaking) {
        return attackFrom(_rampGain(s, now: now, length: timing.release));
      }
      return _stepRelease(s, now: now, length: timing.release);
  }
}

/// How long after [now] the next step is due, or null when only a change of
/// the inputs can move the state. Never zero or negative.
///
/// [tick] is the longest gap between two steps of a ramp.
Duration? nextVoiceDuckWake(
  VoiceDuckState state, {
  required Duration now,
  required VoiceDuckTiming timing,
  Duration tick = const Duration(milliseconds: 40),
}) {
  final Duration elapsed = _elapsed(state, now);
  return switch (state.phase) {
    VoiceDuckPhase.idle || VoiceDuckPhase.ducked => null,
    VoiceDuckPhase.hold => _atLeastOneMs(timing.hold - elapsed),
    VoiceDuckPhase.attack => _rampWake(timing.attack - elapsed, tick),
    VoiceDuckPhase.release => _rampWake(timing.release - elapsed, tick),
  };
}

Duration _rampWake(Duration left, Duration tick) =>
    _atLeastOneMs(left < tick ? left : tick);

// Timers count whole milliseconds and drop the rest, so round up: waking a
// moment before the end would only mean waking again.
Duration _atLeastOneMs(Duration wait) => Duration(
  milliseconds: math.max(
    1,
    (wait.inMicroseconds / Duration.microsecondsPerMillisecond).ceil(),
  ),
);

Duration _elapsed(VoiceDuckState s, Duration now) =>
    now <= s.phaseStartedAt ? Duration.zero : now - s.phaseStartedAt;

/// Linear in decibels, which the ear hears as an even change. Ends on the
/// target itself, free of rounding.
double _rampGain(
  VoiceDuckState s, {
  required Duration now,
  required Duration length,
}) {
  final Duration elapsed = _elapsed(s, now);
  if (elapsed >= length) {
    return s.toGain;
  }
  final double t = elapsed.inMicroseconds / length.inMicroseconds;
  return s.fromGain * math.pow(s.toGain / s.fromGain, t);
}

VoiceDuckState _stepRelease(
  VoiceDuckState s, {
  required Duration now,
  required Duration length,
}) => _elapsed(s, now) >= length
    ? VoiceDuckState.idle
    : _withGain(s, _rampGain(s, now: now, length: length));

VoiceDuckState _withGain(VoiceDuckState s, double gain) => VoiceDuckState(
  phase: s.phase,
  gain: gain,
  fromGain: s.fromGain,
  toGain: s.toGain,
  phaseStartedAt: s.phaseStartedAt,
);

VoiceDuckState _level(
  VoiceDuckPhase phase, {
  required double gain,
  required Duration at,
}) => VoiceDuckState(
  phase: phase,
  gain: gain,
  fromGain: gain,
  toGain: gain,
  phaseStartedAt: at,
);
