import 'package:flutter/foundation.dart';

/// What the microphone test has shown so far.
enum MicTestOutcome {
  notRun,
  starting,

  /// Running, with nothing to report yet.
  listening,

  /// The level rose clearly above the room for long enough to be a voice.
  heard,

  /// Heard, but too quiet to open the microphone at the player's manual
  /// activation level.
  belowActivation,

  /// The meter stayed at zero.
  silent,

  /// Something came in, but nothing that rose like a voice.
  unclear,

  /// The microphone opened and no level ever arrived.
  noSamples,
  permissionDenied,
  failed,
}

/// How long after the start samples are ignored: the first ones carry the
/// device waking up. Untuned; needs a check on real microphones.
const Duration kMicTestWarmUp = Duration(milliseconds: 500);

/// How long the test listens before it says anything but "heard". Untuned;
/// needs a check on real microphones.
const Duration kMicVerdictAfter = Duration(seconds: 4);

/// How many samples in a row must be risen to count as a voice rather than
/// a click.
const int kMicHeardRun = 3;

/// A peak at or below this is silence.
const double kMicSilentPeak = 0.01;

/// How far above the room's own level a sample must be to count as risen.
///
/// The meter is roughly logarithmic on desktop and iOS, where a quiet room
/// can already sit near 0.45, and linear on Android, where speech stays
/// low. Both numbers are untuned; they need a check with real voices, loud
/// rooms and quiet headsets.
double micRiseNeeded(TargetPlatform platform) =>
    platform == TargetPlatform.android ? 0.04 : 0.15;

/// The evidence one microphone test has gathered. A level on its own proves
/// nothing, because rooms differ; what counts is a rise above the lowest
/// level this test has seen.
@immutable
class MicTestEvidence {
  const MicTestEvidence({
    this.outcome = MicTestOutcome.notRun,
    this.inputDeviceId,
    this.peak = 0,
    this.floor = 1,
    this.risenRun = 0,
    this.sampleCount = 0,
  });

  final MicTestOutcome outcome;

  /// The device the test ran on.
  final String? inputDeviceId;

  /// The highest sample after the warm-up.
  final double peak;

  /// The lowest sample after the warm-up; 1 before there is one.
  final double floor;

  /// Risen samples in a row. Stays at [kMicHeardRun] once it gets there: a
  /// voice that was heard is not unheard by the pause after it.
  final int risenRun;

  /// Samples counted after the warm-up.
  final int sampleCount;

  bool get hasVoice => risenRun >= kMicHeardRun;

  MicTestEvidence copyWith({
    MicTestOutcome? outcome,
    String? inputDeviceId,
    double? peak,
    double? floor,
    int? risenRun,
    int? sampleCount,
  }) => MicTestEvidence(
    outcome: outcome ?? this.outcome,
    inputDeviceId: inputDeviceId ?? this.inputDeviceId,
    peak: peak ?? this.peak,
    floor: floor ?? this.floor,
    risenRun: risenRun ?? this.risenRun,
    sampleCount: sampleCount ?? this.sampleCount,
  );

  @override
  bool operator ==(Object other) =>
      other is MicTestEvidence &&
      other.outcome == outcome &&
      other.inputDeviceId == inputDeviceId &&
      other.peak == peak &&
      other.floor == floor &&
      other.risenRun == risenRun &&
      other.sampleCount == sampleCount;

  @override
  int get hashCode =>
      Object.hash(outcome, inputDeviceId, peak, floor, risenRun, sampleCount);

  @override
  String toString() =>
      'MicTestEvidence(${outcome.name}, peak: $peak, floor: $floor, '
      'risenRun: $risenRun, sampleCount: $sampleCount)';
}

/// Adds one meter sample taken [elapsed] after the microphone opened.
///
/// [manualThreshold] is the level voice activity needs when the player set
/// it by hand, or null when it does not apply. It keeps a voice that would
/// not open the microphone from being called heard.
MicTestEvidence stepMicEvidence(
  MicTestEvidence previous,
  double level,
  Duration elapsed,
  double riseNeeded, {
  double? manualThreshold,
}) {
  if (!level.isFinite || elapsed < kMicTestWarmUp) {
    return previous;
  }
  final double sample = level.clamp(0, 1).toDouble();
  final double floor = sample < previous.floor ? sample : previous.floor;
  final MicTestEvidence next = previous.copyWith(
    peak: sample > previous.peak ? sample : previous.peak,
    floor: floor,
    risenRun: previous.hasVoice
        ? previous.risenRun
        : sample >= floor + riseNeeded
        ? previous.risenRun + 1
        : 0,
    sampleCount: previous.sampleCount + 1,
  );
  if (next.hasVoice &&
      (manualThreshold == null || next.peak >= manualThreshold)) {
    return next.copyWith(outcome: MicTestOutcome.heard);
  }
  return next;
}

/// The verdict on [evidence] once the test has stopped, or once it has run
/// for [kMicVerdictAfter]. A test stopped earlier than that with nothing
/// heard says nothing at all.
///
/// The result can still turn into heard while the test keeps running.
MicTestEvidence settleMicEvidence(
  MicTestEvidence evidence,
  Duration elapsed,
  double? manualThreshold,
) {
  switch (evidence.outcome) {
    case MicTestOutcome.permissionDenied || MicTestOutcome.failed:
      return evidence;
    case MicTestOutcome.notRun ||
        MicTestOutcome.starting ||
        MicTestOutcome.listening ||
        MicTestOutcome.heard ||
        MicTestOutcome.belowActivation ||
        MicTestOutcome.silent ||
        MicTestOutcome.unclear ||
        MicTestOutcome.noSamples:
      break;
  }
  return evidence.copyWith(
    outcome: _verdict(evidence, elapsed, manualThreshold),
  );
}

MicTestOutcome _verdict(
  MicTestEvidence evidence,
  Duration elapsed,
  double? manualThreshold,
) {
  if (evidence.hasVoice) {
    return manualThreshold != null && evidence.peak < manualThreshold
        ? MicTestOutcome.belowActivation
        : MicTestOutcome.heard;
  }
  if (elapsed < kMicVerdictAfter) {
    return MicTestOutcome.notRun;
  }
  if (evidence.sampleCount == 0) {
    return MicTestOutcome.noSamples;
  }
  return evidence.peak <= kMicSilentPeak
      ? MicTestOutcome.silent
      : MicTestOutcome.unclear;
}
