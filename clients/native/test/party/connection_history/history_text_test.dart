import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_text.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/connection_history/history_verdict.dart';

import '../../helpers/test_l10n.dart';
import 'support/history_fakes.dart';

final DateTime _start = DateTime.utc(2026, 1, 2, 18, 30);

/// What a report must never look like it contains.
final List<RegExp> _forbidden = <RegExp>[
  RegExp(r'\d{1,3}(\.\d{1,3}){3}'),
  RegExp('://'),
  RegExp(r'\d{15,}'),
  RegExp(r'\b\d{1,2}:\d{2}\b'),
  RegExp(r'\b20\d\d\b'),
  RegExp('UTC|GMT'),
];

void main() {
  test('durations', () {
    for (final (int seconds, String text) in <(int, String)>[
      (0, '1 s'),
      (1, '1 s'),
      (59, '59 s'),
      (60, '1 min'),
      (80, '1 min 20 s'),
      (599, '9 min 59 s'),
      (605, '10 min'),
      (3599, '59 min'),
      (3600, '1 h 0 min'),
      (7500, '2 h 5 min'),
    ]) {
      expect(historyDurationText(testL10n, Duration(seconds: seconds)), text);
    }
    expect(historyAgoText(testL10n, Duration.zero), 'just now');
    expect(historyAgoText(testL10n, const Duration(seconds: 5)), '5 s ago');
    expect(historyAgoText(testL10n, const Duration(seconds: 250)), '4 min ago');
  });

  test('titles count from the clock and never go negative', () {
    final CallHistory ended = callOf(
      startedAt: _start,
      elapsed: const Duration(minutes: 40),
      ended: true,
    );
    expect(
      historyCallTitle(
        testL10n,
        ended,
        _start.add(const Duration(minutes: 52)),
      ),
      'Ended 12 min ago, lasted 40 min',
    );
    expect(
      historyCallTitle(testL10n, ended, _start),
      'Ended just now, lasted 40 min',
    );
    expect(
      historyCallTitle(testL10n, callOf(startedAt: _start), _start),
      'This call, 5 min so far',
    );
    // Rounded down, as the call timer does.
    expect(
      historyCallTitle(
        testL10n,
        callOf(
          startedAt: _start,
          elapsed: const Duration(seconds: 65, milliseconds: 900),
        ),
        _start,
      ),
      'This call, 1 min 5 s so far',
    );
  });

  test('every verdict, state and event has its own sentence', () {
    final Set<String> verdicts = <String>{
      for (final HistoryVerdictKind kind in HistoryVerdictKind.values)
        historyVerdictText(testL10n, HistoryVerdict(kind)),
      for (final HistoryCause cause in HistoryCause.values)
        historyVerdictText(
          testL10n,
          HistoryVerdict(HistoryVerdictKind.yours, cause: cause),
        ),
    };
    // "yours" without a cause reads as rated by the server.
    expect(
      verdicts,
      hasLength(
        HistoryVerdictKind.values.length + HistoryCause.values.length - 1,
      ),
    );
    expect(<String>{
      for (final HistoryState state in HistoryState.values)
        historyStateText(testL10n, state),
    }, hasLength(HistoryState.values.length));
    // One missing here would show in neither the legend nor the shares.
    expect(kHistoryStateOrder, unorderedEquals(HistoryState.values));
    expect(<String>{
      for (final HistoryEventKind kind in HistoryEventKind.values)
        historyMomentText(
          testL10n,
          callOf(startedAt: _start),
          HistoryMoment.event(HistoryEvent(kind, offset: Duration.zero)),
          _start,
        ),
    }, hasLength(HistoryEventKind.values.length));
  });

  test('a report never speaks to the one who reads it', () {
    const Duration some = Duration(seconds: 4);
    final RegExp reader = RegExp(r'\b(you|your|yours)\b', caseSensitive: false);
    final Set<String> sentences = <String>{
      for (final HistoryVerdictKind kind in HistoryVerdictKind.values)
        for (final Duration own in <Duration>[Duration.zero, some])
          historyReportVerdictText(
            testL10n,
            HistoryVerdict(kind, duration: some, ownTrouble: own),
          ),
      for (final HistoryCause cause in HistoryCause.values)
        historyReportVerdictText(
          testL10n,
          HistoryVerdict(HistoryVerdictKind.yours, cause: cause),
        ),
    };
    // Three more with trouble of one's own, and one for each cause.
    expect(
      sentences,
      hasLength(
        HistoryVerdictKind.values.length + 3 + HistoryCause.values.length,
      ),
    );
    for (final String sentence in sentences) {
      expect(sentence, isNot(contains(reader)));
    }

    // The lines around the verdict, with every kind of event.
    for (final HistoryWindow window in HistoryWindow.values) {
      final String report = buildConnectionReport(
        testL10n,
        callOf(
          startedAt: _start,
          slices: const <HistorySlice>[
            HistorySlice(index: 2, ratedPoorMs: 9000),
            HistorySlice(index: 9, measuredPoorMs: 9000, peakLossPercent: 9),
          ],
          events: <HistoryEvent>[
            for (final HistoryEventKind kind in HistoryEventKind.values)
              HistoryEvent(kind, offset: Duration(seconds: kind.index)),
          ],
        ),
        window,
        _start,
      );
      expect(report, isNot(contains(reader)));
      expect(report, startsWith('My voice connection\n'));
    }
  });

  test('a few bad seconds are not denied', () {
    String text(HistoryVerdictKind kind) => historyVerdictText(
      testL10n,
      HistoryVerdict(
        kind,
        duration: const Duration(seconds: 9),
        ownTrouble: const Duration(seconds: 4),
      ),
    );
    expect(
      text(HistoryVerdictKind.clean),
      'Your side looked fine apart from 4 s of trouble.',
    );
    expect(
      text(HistoryVerdictKind.ratedFine),
      "Going by the voice server's rating, your side looked fine apart from "
      '4 s of trouble.',
    );
    expect(
      text(HistoryVerdictKind.someoneElse),
      'Your side looked fine apart from 4 s of trouble. Someone else in the '
      'call probably had trouble, for 9 s.',
    );
  });

  test('the verdict names its numbers', () {
    String yours(HistoryCause cause) => historyVerdictText(
      testL10n,
      HistoryVerdict(
        HistoryVerdictKind.yours,
        duration: const Duration(seconds: 40),
        cause: cause,
        peakRttMs: 320,
        peakLossPercent: 8,
        peakJitterMs: 61.26,
      ),
    );
    expect(
      yours(HistoryCause.loss),
      'It was probably your connection: poor for 40 s, up to 8 % of your '
      'voice lost.',
    );
    expect(yours(HistoryCause.roundTrip), contains('up to 320 ms'));
    expect(yours(HistoryCause.jitter), contains('up to 61.3 ms'));
    expect(
      yours(HistoryCause.serverRating),
      contains('rated it poor for 40 s'),
    );
  });

  test('a moment says when and what', () {
    final CallHistory call = callOf(
      startedAt: _start,
      elapsed: const Duration(minutes: 10),
      ended: true,
    );
    expect(
      historyMomentText(
        testL10n,
        call,
        const HistoryMoment.trouble(
          TroubleSpan(
            offset: Duration(minutes: 6),
            duration: Duration(seconds: 40),
            peakLossPercent: 8,
          ),
        ),
        _start.add(const Duration(minutes: 15)),
      ),
      '9 min ago: Poor for 40 s, up to 8 % lost',
    );
  });

  test('the report of a troubled call', () {
    final String report = buildConnectionReport(
      testL10n,
      callOf(
        startedAt: _start,
        dropCount: 1,
        slices: const <HistorySlice>[
          HistorySlice(
            index: 0,
            measuredGoodMs: 200000,
            peakRttMs: 42,
            peakLossPercent: 1.52,
          ),
          HistorySlice(
            index: 20,
            measuredPoorMs: 40000,
            peakRttMs: 90,
            peakLossPercent: 12.4,
          ),
          HistorySlice(index: 25, droppedMs: 1000),
        ],
        events: const <HistoryEvent>[
          HistoryEvent(
            HistoryEventKind.reconnected,
            offset: Duration(seconds: 250),
            duration: Duration(seconds: 1),
          ),
        ],
      ),
      HistoryWindow.wholeCall,
      _start.add(const Duration(minutes: 5)),
    );
    const String verdict =
        'Probably my connection: poor for 40 s, up to 12 % of my voice lost.';
    expect(report.split('\n'), <String>[
      'My voice connection',
      'This call, 5 min so far',
      'Whole call',
      verdict,
      'Highest: round trip 90 ms, packet loss 12 %, jitter Not measured',
      'Good: 67 %, Poor: 13 %, Connection lost: <1 %, Not measured: 20 %',
      'Reconnects: 1 time, 1 s in total',
      '- 50 s ago: Reconnected after 1 s',
      '- 1 min ago: Poor for 40 s, up to 12 % lost',
      'This is about what I send, not what I hear.',
    ]);
  });

  test('a direct call has no numbers in its report', () {
    final String report = buildConnectionReport(
      testL10n,
      callOf(startedAt: _start, direct: true),
      HistoryWindow.wholeCall,
      _start,
    );
    expect(report, contains(testL10n.partyConnectionHistoryVerdictDirect));
    expect(report, isNot(contains('Highest')));
    expect(report, isNot(contains('%')));
    expect(report, isNot(contains(testL10n.partyConnectionHistoryReportNote)));
  });

  test('a full history still fits one message and gives nothing away', () {
    for (final HistoryWindow window in HistoryWindow.values) {
      final CallHistory call = callOf(
        startedAt: _start,
        elapsed: const Duration(hours: 11, minutes: 59),
        ended: true,
        dropCount: 64,
        sliceWidth: const Duration(seconds: 320),
        slices: <HistorySlice>[
          for (int i = 0; i < 134; i += 2)
            HistorySlice(
              index: i,
              measuredPoorMs: 100000,
              peakRttMs: 12345,
              peakLossPercent: 100,
              peakJitterMs: 1234.5,
            ),
        ],
        events: <HistoryEvent>[
          for (int i = 0; i < kHistoryMaxEvents; i++)
            HistoryEvent(
              HistoryEventKind.values[i % HistoryEventKind.values.length],
              offset: Duration(minutes: 10 * i),
              duration: const Duration(seconds: 599),
            ),
        ],
        omittedEvents: 1000,
      );
      final String report = buildConnectionReport(
        testL10n,
        call,
        window,
        _start.add(const Duration(days: 3)),
      );
      expect(report.length, lessThanOrEqualTo(kHistoryReportMaxLength));
      expect(
        report.split('\n').where((String line) => line.startsWith('- ')).length,
        lessThanOrEqualTo(kHistoryReportMaxMoments),
      );
      if (window == HistoryWindow.wholeCall) {
        expect(report, contains('older entries are not shown'));
      }
      for (final RegExp pattern in _forbidden) {
        expect(report, isNot(contains(pattern)));
      }
      expect(report, isNot(contains('Party')));
    }
  });
}
