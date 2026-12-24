import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_recorder.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/connection_history/history_verdict.dart';

import 'support/history_fakes.dart';

const HistoryWindow _whole = HistoryWindow.wholeCall;
const HistoryWindow _recent = HistoryWindow.lastFiveMinutes;

void main() {
  test('columns follow the slices, and gaps are unknown', () {
    final CallHistory call = callOf(
      elapsed: const Duration(seconds: 70),
      slices: const <HistorySlice>[
        HistorySlice(index: 0, measuredGoodMs: 10000),
        HistorySlice(index: 1, measuredFairMs: 10000),
        HistorySlice(index: 2, ratedPoorMs: 10000),
        HistorySlice(index: 3, droppedMs: 10000),
        HistorySlice(index: 5, ratedFineMs: 10000),
        HistorySlice(index: 6, measuredPoorMs: 10000),
      ],
    );
    expect(resampleTimeline(call, _whole, 7), <HistoryState>[
      HistoryState.good,
      HistoryState.fair,
      HistoryState.poor,
      HistoryState.dropped,
      HistoryState.unknown,
      HistoryState.ratedFine,
      HistoryState.poor,
    ]);
  });

  test('the worst state wins a column, so a short drop is not lost', () {
    final CallHistory call = callOf(
      elapsed: const Duration(seconds: 2400),
      slices: <HistorySlice>[
        for (int i = 0; i < 240; i++)
          HistorySlice(
            index: i,
            measuredGoodMs: 9000,
            droppedMs: i == 101 ? 1000 : 0,
          ),
      ],
    );
    final List<HistoryState> columns = resampleTimeline(call, _whole, 10);
    expect(columns.indexOf(HistoryState.dropped), 4);
    expect(columns.where((HistoryState s) => s == HistoryState.good).length, 9);
  });

  test('the number of columns stays within its limits', () {
    final CallHistory call = callOf(
      slices: const <HistorySlice>[HistorySlice(index: 0, measuredGoodMs: 1)],
    );
    expect(resampleTimeline(call, _whole, 0), hasLength(1));
    expect(resampleTimeline(call, _whole, 9999), hasLength(kHistoryMaxColumns));
    expect(
      resampleTimeline(callOf(elapsed: Duration.zero), _whole, 3),
      everyElement(HistoryState.unknown),
    );
  });

  test('the last 5 minutes start inside a slice', () {
    // 10 min 5 s: the window starts at 5:05, in the middle of slice 30.
    final CallHistory call = callOf(
      elapsed: const Duration(seconds: 605),
      recentSlices: const <HistorySlice>[
        HistorySlice(index: 30, measuredPoorMs: 10000),
        HistorySlice(index: 60, measuredGoodMs: 5000),
      ],
    );
    expect(historyWindowStart(call, _recent).inSeconds, 305);
    final List<HistoryState> columns = resampleTimeline(call, _recent, 60);
    expect(columns.first, HistoryState.poor);
    expect(columns[1], HistoryState.unknown);
    expect(columns.last, HistoryState.good);
    final HistoryTotals totals = historyTotals(call, _recent);
    expect(totals.windowMs, 300000);
    expect(totals.msOf(HistoryState.unknown), 285000);
    expect(
      HistoryState.values.fold<double>(
        0,
        (double sum, HistoryState s) => sum + totals.shareOf(s),
      ),
      closeTo(1, 1e-9),
    );
  });

  test('an empty call has no shares', () {
    expect(
      historyTotals(
        callOf(elapsed: Duration.zero),
        _whole,
      ).shareOf(HistoryState.good),
      0,
    );
  });

  test('neighbouring slices are one stretch of trouble', () {
    final List<TroubleSpan> spans = troubleSpans(
      callOf(
        slices: const <HistorySlice>[
          HistorySlice(index: 1, measuredPoorMs: 4000, peakLossPercent: 6),
          HistorySlice(index: 2, ratedPoorMs: 3000, peakLossPercent: 9),
          // Too short to list.
          HistorySlice(index: 3, measuredPoorMs: 1999),
          HistorySlice(index: 5, measuredPoorMs: 2000),
          HistorySlice(index: 7, measuredPoorMs: 2000),
        ],
      ),
    );
    expect(spans.map((TroubleSpan s) => s.offset.inSeconds), <int>[10, 50, 70]);
    expect(spans.first.duration.inSeconds, 7);
    expect(spans.first.peakLossPercent, 9);
  });

  test('moments are newest first, limited, and count what is left out', () {
    final CallHistory call = callOf(
      elapsed: const Duration(minutes: 20),
      slices: const <HistorySlice>[
        HistorySlice(index: 30, measuredPoorMs: 9000),
      ],
      recentSlices: const <HistorySlice>[],
      events: const <HistoryEvent>[
        HistoryEvent(
          HistoryEventKind.headsetLost,
          offset: Duration(minutes: 1),
        ),
        HistoryEvent(
          HistoryEventKind.reconnected,
          offset: Duration(minutes: 14),
          duration: Duration(minutes: 2),
        ),
        HistoryEvent(
          HistoryEventKind.serverMoved,
          offset: Duration(minutes: 19),
        ),
      ],
      omittedEvents: 3,
    );
    final all = historyMoments(call);
    expect(all.moments.map((HistoryMoment m) => m.offset.inMinutes), <int>[
      19,
      14,
      5,
      1,
    ]);
    expect(all.moments[2].trouble, isNotNull);
    expect(all.omitted, 3);

    final some = historyMoments(call, limit: 2);
    expect(some.moments, hasLength(2));
    expect(some.omitted, 5);

    // The drop began before the last 5 minutes but reached into them.
    final recent = historyMoments(call, window: _recent);
    expect(recent.moments.map((HistoryMoment m) => m.offset.inMinutes), <int>[
      19,
      14,
    ]);
    expect(recent.omitted, 0);
  });

  test('verdict, reconnects and moments agree at the edge of 5 minutes', () {
    final DateTime start = DateTime.utc(2026);
    CallHistory lookedAt(int seconds) {
      final CallRecorder recorder = CallRecorder(startedAt: start)
        ..onDropStart(start.add(const Duration(seconds: 100)))
        ..onDropEnd(start.add(const Duration(seconds: 104)));
      return recorder.snapshot(start.add(Duration(seconds: seconds)));
    }

    // The window begins at 1:44 to 1:49, in the slice that holds the drop;
    // from 1:50 on that slice is gone.
    for (int seconds = 402; seconds < 412; seconds++) {
      final CallHistory call = lookedAt(seconds);
      final bool seen = seconds < 410;
      expect(
        judgeConnection(call, _recent).kind == HistoryVerdictKind.dropped,
        seen,
        reason: '$seconds',
      );
      expect(historyTotals(call, _recent).reconnects, seen ? 1 : 0);
      expect(
        historyMoments(call, window: _recent).moments,
        hasLength(seen ? 1 : 0),
      );
    }

    // One that ended exactly where the first slice begins is not in it.
    final CallRecorder before = CallRecorder(startedAt: start)
      ..onDropStart(start.add(const Duration(seconds: 96)))
      ..onDropEnd(start.add(const Duration(seconds: 100)));
    final CallHistory call = before.snapshot(
      start.add(const Duration(seconds: 405)),
    );
    expect(historyTotals(call, _recent).sum.droppedMs, 0);
    expect(historyTotals(call, _recent).reconnects, 0);
    expect(historyMoments(call, window: _recent).moments, isEmpty);
  });

  test('reconnects of a window include one still going on', () {
    final CallHistory call = callOf(
      elapsed: const Duration(minutes: 20),
      dropCount: 3,
      restoring: true,
      events: const <HistoryEvent>[
        HistoryEvent(
          HistoryEventKind.reconnected,
          offset: Duration(minutes: 1),
          duration: Duration(seconds: 3),
        ),
        HistoryEvent(
          HistoryEventKind.reconnected,
          offset: Duration(minutes: 18),
          duration: Duration(seconds: 3),
        ),
      ],
    );
    expect(historyTotals(call, _whole).reconnects, 3);
    expect(historyTotals(call, _recent).reconnects, 2);
  });
}
