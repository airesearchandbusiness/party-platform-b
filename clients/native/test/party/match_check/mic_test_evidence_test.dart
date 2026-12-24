import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/match_check/mic_test_evidence.dart';

const double _desktopRise = 0.15;

/// Feeds [levels] 100 ms apart, the first one [from] after the start.
MicTestEvidence _run(
  List<double> levels, {
  Duration from = kMicTestWarmUp,
  double rise = _desktopRise,
  double? threshold,
  MicTestEvidence start = const MicTestEvidence(
    outcome: MicTestOutcome.listening,
  ),
}) {
  MicTestEvidence evidence = start;
  Duration at = from;
  for (final double level in levels) {
    evidence = stepMicEvidence(
      evidence,
      level,
      at,
      rise,
      manualThreshold: threshold,
    );
    at += const Duration(milliseconds: 100);
  }
  return evidence;
}

MicTestOutcome _settled(MicTestEvidence evidence, {double? threshold}) =>
    settleMicEvidence(evidence, kMicVerdictAfter, threshold).outcome;

void main() {
  test('the rise needed is smaller on the linear Android meter', () {
    for (final TargetPlatform platform in TargetPlatform.values) {
      expect(
        micRiseNeeded(platform),
        platform == TargetPlatform.android ? 0.04 : 0.15,
      );
    }
  });

  group('stepMicEvidence', () {
    test('ignores everything during the warm-up', () {
      final MicTestEvidence evidence = _run(<double>[
        0,
        1,
        1,
        1,
        1,
      ], from: Duration.zero);
      expect(evidence.sampleCount, 0);
      expect(evidence.peak, 0);
      expect(evidence.floor, 1);
      expect(evidence.outcome, MicTestOutcome.listening);
    });

    test('drops samples that are no number and clamps the rest', () {
      final MicTestEvidence evidence = _run(<double>[
        double.nan,
        double.infinity,
        double.negativeInfinity,
        -3,
        7,
      ]);
      expect(evidence.sampleCount, 2);
      expect(evidence.floor, 0);
      expect(evidence.peak, 1);
    });

    test('needs three risen samples in a row', () {
      expect(_run(<double>[0.1, 0.4, 0.4]).outcome, MicTestOutcome.listening);
      // A click, twice, with quiet between.
      expect(
        _run(<double>[0.1, 0.9, 0.9, 0.1, 0.9, 0.9, 0.1]).outcome,
        MicTestOutcome.listening,
      );
      expect(_run(<double>[0.1, 0.4, 0.4, 0.4]).outcome, MicTestOutcome.heard);
    });

    test('measures the rise from the lowest sample, not from zero', () {
      // A quiet Windows room sits near 0.45 on the log-like meter.
      expect(
        _run(List<double>.filled(30, 0.45)).outcome,
        MicTestOutcome.listening,
      );
      expect(
        _run(<double>[0.45, 0.45, 0.62, 0.63, 0.61]).outcome,
        MicTestOutcome.heard,
      );
    });

    test('hears a quiet linear Android voice', () {
      final List<double> levels = <double>[0.002, 0.05, 0.06, 0.05];
      expect(_run(levels, rise: 0.04).outcome, MicTestOutcome.heard);
      expect(_run(levels).outcome, MicTestOutcome.listening);
    });

    test('a voice stays heard through the pause after it', () {
      final MicTestEvidence evidence = _run(<double>[
        0.1,
        0.5,
        0.5,
        0.5,
        0.1,
        0.1,
      ]);
      expect(evidence.hasVoice, isTrue);
      expect(evidence.outcome, MicTestOutcome.heard);
    });

    test('a voice under the manual level is not called heard', () {
      final MicTestEvidence quiet = _run(<double>[
        0.1,
        0.4,
        0.4,
        0.4,
      ], threshold: 0.6);
      expect(quiet.hasVoice, isTrue);
      expect(quiet.outcome, MicTestOutcome.listening);
      expect(
        _run(<double>[0.7], threshold: 0.6, start: quiet).outcome,
        MicTestOutcome.heard,
      );
    });
  });

  group('settleMicEvidence', () {
    test('no samples', () {
      expect(_settled(_run(<double>[])), MicTestOutcome.noSamples);
    });

    test('a meter that stays at zero is silent', () {
      expect(_settled(_run(List<double>.filled(20, 0))), MicTestOutcome.silent);
      expect(
        _settled(_run(List<double>.filled(20, kMicSilentPeak))),
        MicTestOutcome.silent,
      );
    });

    test('a steady room is unclear, never heard', () {
      expect(
        _settled(_run(List<double>.filled(40, 0.45))),
        MicTestOutcome.unclear,
      );
    });

    test('a voice under the manual level is below activation', () {
      final MicTestEvidence evidence = _run(<double>[
        0.1,
        0.4,
        0.4,
        0.4,
      ], threshold: 0.6);
      expect(
        _settled(evidence, threshold: 0.6),
        MicTestOutcome.belowActivation,
      );
      // Automatic sensitivity or push-to-talk: the level does not apply.
      expect(_settled(evidence), MicTestOutcome.heard);
    });

    test('silence can still turn into heard, and below into heard', () {
      final MicTestEvidence silent = settleMicEvidence(
        _run(List<double>.filled(20, 0)),
        kMicVerdictAfter,
        null,
      );
      expect(silent.outcome, MicTestOutcome.silent);
      expect(
        _run(
          <double>[0.4, 0.4, 0.4],
          from: kMicVerdictAfter,
          start: silent,
        ).outcome,
        MicTestOutcome.heard,
      );

      final MicTestEvidence below = settleMicEvidence(
        _run(<double>[0.1, 0.4, 0.4, 0.4], threshold: 0.6),
        kMicVerdictAfter,
        0.6,
      );
      expect(
        _run(
          <double>[0.8],
          from: kMicVerdictAfter,
          start: below,
          threshold: 0.6,
        ).outcome,
        MicTestOutcome.heard,
      );
    });

    test('a short run says nothing unless a voice was heard', () {
      const Duration short = Duration(seconds: 2);
      expect(
        settleMicEvidence(_run(List<double>.filled(5, 0)), short, null).outcome,
        MicTestOutcome.notRun,
      );
      expect(
        settleMicEvidence(
          _run(<double>[0.1, 0.5, 0.5, 0.5]),
          short,
          null,
        ).outcome,
        MicTestOutcome.heard,
      );
    });

    test('a refusal or a failure is left as it is', () {
      for (final MicTestOutcome outcome in <MicTestOutcome>[
        MicTestOutcome.permissionDenied,
        MicTestOutcome.failed,
      ]) {
        final MicTestEvidence evidence = MicTestEvidence(outcome: outcome);
        expect(settleMicEvidence(evidence, Duration.zero, null), evidence);
      }
    });
  });

  test('value equality', () {
    expect(const MicTestEvidence(peak: 0.5), const MicTestEvidence(peak: 0.5));
    expect(
      const MicTestEvidence(peak: 0.5).hashCode,
      const MicTestEvidence(peak: 0.5).hashCode,
    );
    expect(
      const MicTestEvidence(peak: 0.5),
      isNot(const MicTestEvidence(peak: 0.6)),
    );
  });
}
