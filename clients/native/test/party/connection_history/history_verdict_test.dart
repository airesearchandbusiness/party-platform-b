import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_verdict.dart';

import 'support/history_fakes.dart';

const int _window = 300000;

HistoryVerdict _judge(HistorySlice slice, {bool direct = false}) =>
    judgeConnection(
      callOf(slices: <HistorySlice>[slice], direct: direct),
      HistoryWindow.wholeCall,
    );

void main() {
  for (final (String name, HistorySlice slice, HistoryVerdictKind kind)
      in <(String, HistorySlice, HistoryVerdictKind)>[
        (
          'lost for 1.5 s',
          const HistorySlice(index: 0, droppedMs: 1500, measuredGoodMs: 200000),
          HistoryVerdictKind.dropped,
        ),
        (
          'lost for less',
          const HistorySlice(index: 0, droppedMs: 1499, measuredGoodMs: 200000),
          HistoryVerdictKind.clean,
        ),
        (
          'nothing known',
          const HistorySlice(index: 0),
          HistoryVerdictKind.notEnough,
        ),
        (
          'poor for 6 s, measured and rated together',
          const HistorySlice(
            index: 0,
            measuredPoorMs: 4000,
            ratedPoorMs: 2000,
            measuredGoodMs: 200000,
          ),
          HistoryVerdictKind.yours,
        ),
        (
          'poor for less',
          const HistorySlice(
            index: 0,
            measuredPoorMs: 5999,
            measuredGoodMs: 200000,
          ),
          HistoryVerdictKind.clean,
        ),
        (
          'half of the poor time shared',
          const HistorySlice(
            index: 0,
            measuredPoorMs: 8000,
            sharedTroubleMs: 4000,
          ),
          HistoryVerdictKind.shared,
        ),
        (
          'less than half shared',
          const HistorySlice(
            index: 0,
            measuredPoorMs: 8000,
            sharedTroubleMs: 3999,
          ),
          HistoryVerdictKind.yours,
        ),
        (
          'fair for 20 s and a quarter',
          const HistorySlice(
            index: 0,
            measuredFairMs: 50000,
            measuredGoodMs: 150000,
          ),
          HistoryVerdictKind.unsteady,
        ),
        (
          'fair for just under a quarter',
          const HistorySlice(
            index: 0,
            measuredFairMs: 50000,
            measuredGoodMs: 150004,
          ),
          HistoryVerdictKind.clean,
        ),
        (
          'fair for just under 20 s',
          const HistorySlice(index: 0, measuredFairMs: 19999),
          HistoryVerdictKind.mostlyUnknown,
        ),
        (
          'others poor for 6 s',
          const HistorySlice(
            index: 0,
            measuredGoodMs: 200000,
            othersOnlyTroubleMs: 6000,
          ),
          HistoryVerdictKind.someoneElse,
        ),
        (
          'others poor for less',
          const HistorySlice(
            index: 0,
            measuredGoodMs: 200000,
            othersOnlyTroubleMs: 5999,
          ),
          HistoryVerdictKind.clean,
        ),
        (
          'others poor while minimized, with ratings only',
          const HistorySlice(
            index: 0,
            ratedFineMs: _window,
            othersOnlyTroubleMs: 6000,
          ),
          HistoryVerdictKind.someoneElse,
        ),
        (
          'half measured',
          const HistorySlice(index: 0, measuredGoodMs: _window ~/ 2),
          HistoryVerdictKind.clean,
        ),
        (
          'less than half measured, half fine with ratings',
          const HistorySlice(
            index: 0,
            measuredGoodMs: _window ~/ 2 - 1,
            ratedFineMs: 1,
          ),
          HistoryVerdictKind.ratedFine,
        ),
        (
          'less than half known',
          const HistorySlice(
            index: 0,
            measuredGoodMs: _window ~/ 2 - 2,
            ratedFineMs: 1,
          ),
          HistoryVerdictKind.mostlyUnknown,
        ),
      ]) {
    test('$name is ${kind.name}', () => expect(_judge(slice).kind, kind));
  }

  test('a direct call is not judged, unless it was dropped', () {
    expect(
      _judge(const HistorySlice(index: 0), direct: true).kind,
      HistoryVerdictKind.directCall,
    );
    expect(
      _judge(const HistorySlice(index: 0, droppedMs: 2000), direct: true).kind,
      HistoryVerdictKind.dropped,
    );
  });

  test('rules earlier in the list win', () {
    const HistorySlice everything = HistorySlice(
      index: 0,
      droppedMs: 2000,
      measuredPoorMs: 10000,
      measuredFairMs: 100000,
      othersOnlyTroubleMs: 10000,
    );
    expect(_judge(everything).kind, HistoryVerdictKind.dropped);
    expect(
      _judge(
        const HistorySlice(
          index: 0,
          measuredPoorMs: 10000,
          measuredFairMs: 100000,
          othersOnlyTroubleMs: 10000,
        ),
      ).kind,
      HistoryVerdictKind.yours,
    );
    expect(
      _judge(
        const HistorySlice(
          index: 0,
          measuredFairMs: 100000,
          othersOnlyTroubleMs: 10000,
        ),
      ).kind,
      HistoryVerdictKind.unsteady,
    );
  });

  test('a verdict of fine carries the bad seconds that did not decide it', () {
    for (final (HistorySlice slice, HistoryVerdictKind kind, int ownMs)
        in <(HistorySlice, HistoryVerdictKind, int)>[
          (
            const HistorySlice(index: 0, measuredGoodMs: 200000),
            HistoryVerdictKind.clean,
            0,
          ),
          (
            const HistorySlice(
              index: 0,
              measuredGoodMs: 200000,
              measuredPoorMs: 2000,
            ),
            HistoryVerdictKind.clean,
            2000,
          ),
          (
            const HistorySlice(
              index: 0,
              measuredGoodMs: 200000,
              measuredPoorMs: 5999,
              droppedMs: 1499,
            ),
            HistoryVerdictKind.clean,
            7498,
          ),
          (
            const HistorySlice(index: 0, ratedFineMs: 200000, droppedMs: 1000),
            HistoryVerdictKind.ratedFine,
            1000,
          ),
          (
            const HistorySlice(
              index: 0,
              measuredGoodMs: 200000,
              ratedPoorMs: 4000,
              othersOnlyTroubleMs: 6000,
            ),
            HistoryVerdictKind.someoneElse,
            4000,
          ),
        ]) {
      final HistoryVerdict verdict = _judge(slice);
      expect(verdict.kind, kind);
      expect(verdict.ownTrouble.inMilliseconds, ownMs);
    }
  });

  test('trouble says how long it lasted', () {
    expect(
      _judge(
        const HistorySlice(index: 0, measuredPoorMs: 7000, ratedPoorMs: 1000),
      ).duration,
      const Duration(seconds: 8),
    );
    expect(
      _judge(const HistorySlice(index: 0, droppedMs: 9000)).duration,
      const Duration(seconds: 9),
    );
  });

  group('the cause', () {
    for (final (int? rtt, double? loss, double? jitter, HistoryCause cause)
        in <(int?, double?, double?, HistoryCause)>[
          (null, null, null, HistoryCause.serverRating),
          (299, 4.9, 49, HistoryCause.serverRating),
          (300, 0, 0, HistoryCause.roundTrip),
          (0, 5, 0, HistoryCause.loss),
          (0, 0, 50, HistoryCause.jitter),
          // Twice, 1.8 times and 3 times the threshold.
          (600, 9, 150, HistoryCause.jitter),
          (600, 9, 60, HistoryCause.roundTrip),
          (300, 5, 50, HistoryCause.loss),
        ]) {
      test('of $rtt ms, $loss % and $jitter ms is ${cause.name}', () {
        final HistoryVerdict verdict = _judge(
          HistorySlice(
            index: 0,
            measuredPoorMs: 10000,
            peakRttMs: rtt,
            peakLossPercent: loss,
            peakJitterMs: jitter,
          ),
        );
        expect(verdict.kind, HistoryVerdictKind.yours);
        expect(verdict.cause, cause);
      });
    }
  });

  test('the last 5 minutes are judged from the recent slices', () {
    final CallHistory call = callOf(
      elapsed: const Duration(hours: 3),
      sliceWidth: const Duration(seconds: 80),
      slices: const <HistorySlice>[
        HistorySlice(index: 1, measuredPoorMs: 60000),
      ],
      recentSlices: const <HistorySlice>[
        HistorySlice(index: 1060, measuredGoodMs: _window),
      ],
    );
    expect(
      judgeConnection(call, HistoryWindow.wholeCall).kind,
      HistoryVerdictKind.yours,
    );
    expect(
      judgeConnection(call, HistoryWindow.lastFiveMinutes).kind,
      HistoryVerdictKind.clean,
    );
  });

  test('only a verdict about numbers carries the note', () {
    for (final HistoryVerdictKind kind in HistoryVerdictKind.values) {
      expect(
        HistoryVerdict(kind).needsNote,
        kind != HistoryVerdictKind.notEnough &&
            kind != HistoryVerdictKind.directCall,
      );
    }
  });
}
