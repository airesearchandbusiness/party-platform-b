import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_search.dart';

const UploadFitLimits _limits = UploadFitLimits.desktop;

/// Runs the search against a made-up encoder.
({List<UploadFitTry> history, bool fitted}) _run(
  int Function(UploadFitAttempt attempt) sizeOf, {
  required int budget,
  bool transparent = false,
  int width = 3840,
  int height = 2160,
  UploadFitLimits limits = _limits,
}) {
  final List<UploadFitTry> history = <UploadFitTry>[];
  while (true) {
    final UploadFitAttempt? attempt = nextUploadFitAttempt(
      transparent: transparent,
      width: width,
      height: height,
      budgetBytes: budget,
      history: history,
      limits: limits,
    );
    if (attempt == null) {
      return (
        history: history,
        fitted: history.isNotEmpty && history.last.bytes <= budget,
      );
    }
    expect(history.length, lessThan(limits.maxAttempts));
    history.add((attempt: attempt, bytes: sizeOf(attempt)));
  }
}

int _area(UploadFitAttempt a) => a.width * a.height;

void main() {
  test('an opaque picture loses quality first, then size', () {
    final List<UploadFitTry> history = _run(
      (UploadFitAttempt a) => _area(a) * (a.quality ?? 100) ~/ 100,
      budget: 2000000,
    ).history;
    expect(history.take(3).map((UploadFitTry t) => t.attempt.quality), <int>[
      92,
      84,
      76,
    ]);
    expect(
      history.take(3).every((UploadFitTry t) => t.attempt.scale == 1),
      isTrue,
    );
    final UploadFitAttempt fourth = history[3].attempt;
    final double expected = math.sqrt(2000000 / history[2].bytes) * 0.97;
    expect(fourth.quality, 80);
    expect(fourth.scale, closeTo(expected, 1e-9));
    expect(fourth.width, (3840 * expected).round());
    expect(fourth.height, (2160 * expected).round());
  });

  test('a transparent picture is always a PNG', () {
    final List<UploadFitTry> history = _run(
      _area,
      budget: 1000000,
      transparent: true,
    ).history;
    expect(history.first.attempt.scale, 1);
    expect(history[1].attempt.scale, lessThan(1));
    for (final UploadFitTry t in history) {
      expect(t.attempt.format, UploadFitFormat.png);
      expect(t.attempt.quality, isNull);
    }
  });

  test('a near miss still steps down by a tenth', () {
    final List<UploadFitTry> history = _run(
      (UploadFitAttempt a) => a.scale == 1 ? 1001 : 900,
      budget: 1000,
    ).history;
    expect(history.last.attempt.scale, closeTo(0.9, 1e-9));
  });

  test('the smallest size is tried once, then it gives up', () {
    final ({bool fitted, List<UploadFitTry> history}) run = _run(
      (_) => 1 << 40,
      budget: 1000,
      width: 8000,
      height: 1000,
    );
    expect(run.fitted, isFalse);
    expect(run.history, hasLength(4));
    expect(run.history.last.attempt.scale, 0.25);
    expect(run.history.last.attempt.width, 2000);

    final UploadFitAttempt smallest = _run(
      (_) => 1 << 40,
      budget: 1000,
      width: 1920,
      height: 1080,
    ).history.last.attempt;
    expect(smallest.width, 960, reason: 'the longest side has its own floor');
  });

  test('a picture already at the smallest size only loses quality', () {
    for (final int width in <int>[960, 100, 1]) {
      final List<UploadFitTry> history = _run(
        (_) => 1 << 40,
        budget: 1000,
        width: width,
        height: 1,
      ).history;
      expect(history, hasLength(3));
      expect(
        history.every((UploadFitTry t) => t.attempt.width == width),
        isTrue,
      );
    }
  });

  test('nonsense input ends at once', () {
    for (final (int width, int height, int budget) in <(int, int, int)>[
      (0, 5, 5),
      (5, 0, 5),
      (5, 5, 0),
    ]) {
      expect(
        nextUploadFitAttempt(
          transparent: false,
          width: width,
          height: height,
          budgetBytes: budget,
          history: const <UploadFitTry>[],
          limits: _limits,
        ),
        isNull,
      );
    }
  });

  test('whatever the encoder does, sizes fall and it ends', () {
    final math.Random random = math.Random(3);
    final List<int Function(UploadFitAttempt)> curves =
        <int Function(UploadFitAttempt)>[
          _area,
          (UploadFitAttempt a) => a.width * 1000,
          (UploadFitAttempt a) => math.sqrt(_area(a)).round() * 5000,
          (_) => 50000000,
          (_) => 1 + random.nextInt(1 << 30),
        ];
    for (final int Function(UploadFitAttempt) curve in curves) {
      for (final bool transparent in <bool>[false, true]) {
        for (final (int width, int height) in <(int, int)>[
          (3840, 2160),
          (11520, 1080),
          (30000, 2),
          (3, 9000),
        ]) {
          for (final int budget in <int>[1, 65536, 5000000]) {
            final List<UploadFitTry> history = _run(
              curve,
              budget: budget,
              transparent: transparent,
              width: width,
              height: height,
            ).history;
            double previous = 1;
            for (final UploadFitTry t in history.skip(transparent ? 1 : 3)) {
              expect(t.attempt.scale, lessThan(previous));
              previous = t.attempt.scale;
            }
            for (final UploadFitTry t in history) {
              expect(t.attempt.width, inInclusiveRange(1, width));
              expect(t.attempt.height, inInclusiveRange(1, height));
            }
          }
        }
      }
    }
  });

  test('a normal screenshot curve fits unless the smallest size is over', () {
    for (final (int budget, bool fits) in <(int, bool)>[
      (500000, false),
      (1200000, true),
      (2000000, true),
      (6000000, true),
    ]) {
      expect(
        _run(
          (UploadFitAttempt a) => (_area(a) * (a.quality ?? 200) / 100).round(),
          budget: budget,
          transparent: true,
        ).fitted,
        fits,
        reason: '$budget',
      );
    }
  });
}
