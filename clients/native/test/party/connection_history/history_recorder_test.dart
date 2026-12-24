import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_recorder.dart';
import 'package:fluxer_app/party/connection_history/history_text.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

import '../../helpers/test_l10n.dart';
import 'support/history_fakes.dart';

final DateTime _start = DateTime.utc(2026, 1, 2, 18);

DateTime _at(num seconds) =>
    _start.add(Duration(milliseconds: (seconds * 1000).round()));

CallRecorder _recorder() => CallRecorder(startedAt: _start);

HistorySlice _sum(List<HistorySlice> slices) => slices.fold<HistorySlice>(
  const HistorySlice(index: 0),
  (HistorySlice sum, HistorySlice slice) => sum.merge(slice, index: 0),
);

void _rate(
  CallRecorder recorder,
  num seconds,
  ConnectionQuality own, {
  int rated = 0,
  int poor = 0,
}) => recorder.onRatings(
  _at(seconds),
  own: own,
  othersRated: rated,
  othersPoor: poor,
);

void main() {
  test('time goes to the level that held, split at the slice edge', () {
    final CallRecorder recorder = _recorder()
      ..onSample(_at(8), sampleOf(LinkQualityLevel.good))
      ..onSample(_at(12), sampleOf(LinkQualityLevel.fair))
      ..onSample(_at(14), sampleOf(LinkQualityLevel.poor));
    final CallHistory call = recorder.snapshot(_at(15));

    expect(call.elapsed, const Duration(seconds: 15));
    expect(call.slices.map((HistorySlice s) => s.index), <int>[0, 1]);
    expect(call.slices[0].measuredGoodMs, 2000);
    expect(call.slices[1].measuredGoodMs, 2000);
    expect(call.slices[1].measuredFairMs, 2000);
    expect(call.slices[1].measuredPoorMs, 1000);
    expect(call.slices[0].peakLossPercent, 0);
    expect(call.slices[1].peakLossPercent, 8);
    expect(call.slices[1].peakRttMs, 40);
    expect(_sum(call.slices).observedMs, 7000);
    expect(_sum(call.recentSlices).observedMs, 7000);
  });

  test('a loss that is held over a slice edge keeps its cause', () {
    final CallRecorder recorder = _recorder()
      ..onSample(_at(8), sampleOf(LinkQualityLevel.good))
      ..onSample(_at(9.9), sampleOf(LinkQualityLevel.poor))
      ..onSample(_at(12.1), sampleOf(LinkQualityLevel.good));
    final CallHistory call = recorder.snapshot(_at(60));
    for (final HistoryWindow window in HistoryWindow.values) {
      final List<HistorySlice> slices = historySlicesOf(call, window).$1;
      expect(slices[0].peakLossPercent, 8);
      expect(slices[1].measuredPoorMs, 2100);
      expect(slices[1].peakLossPercent, 8);
      final HistoryMoment moment = historyMoments(
        call,
        window: window,
      ).moments.single;
      expect(
        historyMomentText(testL10n, call, moment, _at(60)),
        '50 s ago: Poor for 2 s, up to 8 % lost',
      );
    }
  });

  test('a loss that goes on while the history is cleared keeps its cause', () {
    final CallRecorder recorder = _recorder()
      ..onSample(_at(1), sampleOf(LinkQualityLevel.poor));
    final CallHistory call = recorder.successor(_at(2)).snapshot(_at(5));
    expect(call.slices.single.measuredPoorMs, 3000);
    expect(call.slices.single.peakLossPercent, 8);
  });

  test('time after a reading ran out does not get its numbers', () {
    final CallRecorder recorder = _recorder()
      ..onSample(
        _at(1),
        sampleOf(LinkQualityLevel.poor, server: ConnectionQuality.poor),
      );
    final CallHistory call = recorder.snapshot(_at(20));
    expect(call.slices[1].ratedPoorMs, 10000);
    expect(call.slices[1].peakLossPercent, isNull);
  });

  test('a reading holds for 5 seconds, then the last rating, then nothing', () {
    final CallRecorder rated = _recorder();
    _rate(rated, 0, ConnectionQuality.good);
    rated.onSample(_at(0), sampleOf(LinkQualityLevel.good));
    HistorySlice sum = _sum(rated.snapshot(_at(9)).slices);
    expect(sum.measuredGoodMs, 5000);
    expect(sum.ratedFineMs, 4000);

    final CallRecorder unrated = _recorder()
      ..onSample(_at(0), sampleOf(LinkQualityLevel.good));
    sum = _sum(unrated.snapshot(_at(9)).slices);
    expect(sum.measuredGoodMs, 5000);
    expect(sum.observedMs, 5000);
  });

  test('ratings count as fine or poor, and unknown as nothing', () {
    for (final (ConnectionQuality quality, int fine, int poor)
        in <(ConnectionQuality, int, int)>[
          (ConnectionQuality.excellent, 4000, 0),
          (ConnectionQuality.good, 4000, 0),
          (ConnectionQuality.poor, 0, 4000),
          (ConnectionQuality.lost, 0, 4000),
          (ConnectionQuality.unknown, 0, 0),
        ]) {
      final CallRecorder recorder = _recorder();
      _rate(recorder, 0, quality);
      final HistorySlice sum = _sum(recorder.snapshot(_at(4)).slices);
      expect(sum.ratedFineMs, fine, reason: quality.name);
      expect(sum.ratedPoorMs, poor, reason: quality.name);
      expect(sum.measuredMs, 0, reason: quality.name);
    }
  });

  test('while nothing is sent, the numbers left over are not recorded', () {
    final CallRecorder recorder = _recorder();
    for (int second = 0; second < 60; second += 2) {
      recorder.onSample(
        _at(second),
        sampleOf(
          LinkQualityLevel.poor,
          sending: false,
          server: ConnectionQuality.excellent,
        ),
      );
    }
    final HistorySlice sum = _sum(recorder.snapshot(_at(60)).slices);
    expect(sum.peakLossPercent, isNull);
    expect(sum.peakRttMs, isNull);
    expect(sum.peakJitterMs, isNull);
    expect(sum.poorMs, 0);
    expect(sum.ratedFineMs, 60000);

    // Not knowing whether anything was sent is no reason to drop a value.
    final CallRecorder unsure = _recorder()
      ..onSample(_at(0), sampleOf(LinkQualityLevel.poor, sending: null));
    expect(_sum(unsure.snapshot(_at(2)).slices).measuredPoorMs, 2000);
  });

  test('a reading without numbers is a rating, not a measurement', () {
    final CallRecorder recorder = _recorder()
      ..onSample(
        _at(0),
        const PartyLinkSample(
          level: LinkQualityLevel.good,
          serverQuality: ConnectionQuality.good,
        ),
      );
    final HistorySlice sum = _sum(recorder.snapshot(_at(2)).slices);
    expect(sum.ratedFineMs, 2000);
    expect(sum.measuredMs, 0);
  });

  test('poor by the server alone is rated poor; poor numbers are measured', () {
    final CallRecorder recorder = _recorder()
      ..onSample(
        _at(0),
        const PartyLinkSample(
          level: LinkQualityLevel.poor,
          rttMs: 40,
          serverQuality: ConnectionQuality.poor,
          sending: true,
        ),
      )
      ..onSample(
        _at(2),
        sampleOf(LinkQualityLevel.poor, server: ConnectionQuality.poor),
      );
    final HistorySlice sum = _sum(recorder.snapshot(_at(4)).slices);
    expect(sum.ratedPoorMs, 2000);
    expect(sum.measuredPoorMs, 2000);
  });

  test('shared trouble needs two others and most of them poor', () {
    for (final (int rated, int poor, bool shared) in <(int, int, bool)>[
      (0, 0, false),
      (1, 1, false),
      (2, 1, false),
      (2, 2, true),
      (3, 1, false),
      (3, 2, true),
      (4, 2, false),
    ]) {
      final CallRecorder recorder = _recorder();
      _rate(recorder, 0, ConnectionQuality.poor, rated: rated, poor: poor);
      final HistorySlice sum = _sum(recorder.snapshot(_at(4)).slices);
      expect(sum.sharedTroubleMs, shared ? 4000 : 0, reason: '$poor of $rated');
      expect(sum.othersOnlyTroubleMs, 0);
    }
  });

  test('trouble of others only counts while the own side is fine', () {
    final CallRecorder recorder = _recorder();
    _rate(recorder, 0, ConnectionQuality.good, rated: 3, poor: 1);
    recorder
      ..onSample(_at(4), sampleOf(LinkQualityLevel.good))
      ..onSample(_at(6), sampleOf(LinkQualityLevel.fair));
    final HistorySlice sum = _sum(recorder.snapshot(_at(8)).slices);
    expect(sum.othersOnlyTroubleMs, 6000);
    expect(sum.sharedTroubleMs, 0);
  });

  group('length', () {
    /// Follows a call of [length] with a good rating.
    CallRecorder longCall(Duration length, Duration step) {
      final CallRecorder recorder = _recorder();
      _rate(recorder, 0, ConnectionQuality.good);
      for (Duration at = step; at <= length; at += step) {
        recorder.advanceTo(_start.add(at));
        expect(
          recorder.snapshot(_start.add(at)).slices.length,
          lessThanOrEqualTo(kHistoryMaxSlices),
        );
      }
      return recorder;
    }

    test('12 hours keep their total in at most 240 slices', () {
      const Duration length = Duration(hours: 12);
      final CallHistory call = longCall(
        length,
        const Duration(seconds: 97),
      ).snapshot(_start.add(length));
      expect(_sum(call.slices).ratedFineMs, length.inMilliseconds);
      expect(call.slices.last.index, lessThan(kHistoryMaxSlices));
      expect(call.sliceWidth, const Duration(seconds: 320));
      expect(
        call.recentSlices.length,
        inInclusiveRange(30, kHistoryMaxRecentSlices),
      );
      expect(
        call.recentSlices.last.ratedFineMs,
        lessThanOrEqualTo(kHistoryBaseSlice.inMilliseconds),
      );
    });

    test('doubling happens exactly when the slices run out', () {
      const int full = 2400;
      final CallRecorder recorder = _recorder();
      _rate(recorder, 0, ConnectionQuality.good);
      expect(recorder.snapshot(_at(full - 0.001)).sliceWidth.inSeconds, 10);
      final CallHistory doubled = recorder.snapshot(_at(full));
      expect(doubled.sliceWidth.inSeconds, 20);
      expect(doubled.slices, hasLength(120));
      expect(_sum(doubled.slices).ratedFineMs, full * 1000);
    });

    test('merging keeps the larger peak', () {
      final CallRecorder recorder = _recorder()
        ..onSample(_at(1), sampleOf(LinkQualityLevel.poor))
        ..onSample(_at(11), sampleOf(LinkQualityLevel.good));
      final CallHistory call = recorder.snapshot(_at(2400));
      expect(call.slices.single.peakLossPercent, 8);
      expect(call.slices.single.measuredPoorMs, 5000);
      expect(call.slices.single.measuredGoodMs, 5000);
    });

    test('an 8 hour jump is one step and stays bounded', () {
      const Duration jump = Duration(hours: 8);
      final CallRecorder recorder = _recorder();
      _rate(recorder, 0, ConnectionQuality.good);
      final CallHistory call = recorder.snapshot(_start.add(jump));
      expect(_sum(call.slices).ratedFineMs, jump.inMilliseconds);
      expect(call.slices.length, lessThanOrEqualTo(kHistoryMaxSlices));
      expect(
        call.recentSlices.length,
        lessThanOrEqualTo(kHistoryMaxRecentSlices),
      );
      expect(
        _sum(call.recentSlices).ratedFineMs,
        kHistoryRecentWindow.inMilliseconds,
      );
    });

    test('the recent slices keep 10 seconds and follow the end', () {
      final CallRecorder recorder = _recorder();
      _rate(recorder, 0, ConnectionQuality.good);
      final CallHistory call = recorder.snapshot(_at(3605));
      expect(call.sliceWidth.inSeconds, 20);
      expect(call.recentSlices, hasLength(kHistoryMaxRecentSlices));
      expect(call.recentSlices.first.index, 330);
      expect(call.recentSlices.last.index, 360);
      expect(call.recentSlices.last.ratedFineMs, 5000);
    });
  });

  test('a clock that goes backwards adds nothing and counts on from there', () {
    final CallRecorder recorder = _recorder();
    _rate(recorder, 0, ConnectionQuality.good);
    recorder
      ..advanceTo(_at(10))
      ..advanceTo(_at(-3600));
    expect(recorder.snapshot(_at(-3600)).elapsed.inSeconds, 10);
    final CallHistory call = recorder.snapshot(_at(-3595));
    expect(call.elapsed.inSeconds, 15);
    expect(_sum(call.slices).ratedFineMs, 15000);
  });

  test('parts of a millisecond are not lost', () {
    final CallRecorder recorder = _recorder();
    _rate(recorder, 0, ConnectionQuality.good);
    for (int i = 1; i <= 10000; i++) {
      recorder.advanceTo(_start.add(Duration(microseconds: i * 900)));
    }
    expect(
      recorder.snapshot(_at(9)).elapsed,
      const Duration(milliseconds: 9000),
    );
  });

  group('drops', () {
    test('one drop through every phase is one event with all its time', () {
      final CallRecorder recorder = _recorder()
        ..onSample(_at(9), sampleOf(LinkQualityLevel.good))
        ..onDropStart(_at(10))
        ..onDropStart(_at(12))
        // The sampler may still read the lost link.
        ..onSample(_at(13), sampleOf(LinkQualityLevel.poor))
        ..onDropStart(_at(15))
        ..onDropEnd(_at(22));
      final CallHistory call = recorder.snapshot(_at(24));
      expect(call.events.single.kind, HistoryEventKind.reconnected);
      expect(call.events.single.offset.inSeconds, 10);
      expect(call.events.single.duration!.inSeconds, 12);
      expect(call.dropCount, 1);
      expect(call.droppedTotal.inSeconds, 12);
      expect(call.restoring, isFalse);
      final HistorySlice sum = _sum(call.slices);
      expect(sum.droppedMs, 12000);
      expect(sum.measuredGoodMs, 1000);
      expect(sum.poorMs, 0);
      expect(sum.peakLossPercent, 0);
    });

    test('a drop that goes on shows in the snapshot', () {
      final CallHistory call = (_recorder()..onDropStart(_at(1))).snapshot(
        _at(4),
      );
      expect(call.restoring, isTrue);
      expect(call.dropCount, 1);
      expect(call.droppedTotal.inSeconds, 3);
      expect(call.events, isEmpty);
    });

    test('ending in a drop says so, and nothing is taken in afterwards', () {
      final CallRecorder recorder = _recorder()
        ..onDropStart(_at(5))
        ..end(_at(9))
        ..onSample(_at(10), sampleOf(LinkQualityLevel.good))
        ..onDevice(_at(11), HistoryEventKind.headsetLost)
        ..onDropStart(_at(12))
        ..end(_at(20));
      final CallHistory call = recorder.snapshot(_at(30));
      expect(call.endedAt, _at(9));
      expect(call.elapsed.inSeconds, 9);
      expect(call.events.single.kind, HistoryEventKind.endedWhileReconnecting);
      expect(call.dropCount, 1);
    });

    test('an unwatched stretch is unknown, also inside a drop', () {
      final CallRecorder recorder = _recorder();
      _rate(recorder, 0, ConnectionQuality.good);
      recorder
        ..onSample(_at(2), sampleOf(LinkQualityLevel.good))
        ..markUnobserved(_at(4))
        ..advanceTo(_at(60));
      HistorySlice sum = _sum(recorder.snapshot(_at(60)).slices);
      expect(sum.observedMs, 4000);

      recorder
        ..onDropStart(_at(60))
        ..markUnobserved(_at(63))
        ..onDropStart(_at(90))
        ..onDropEnd(_at(92));
      final CallHistory call = recorder.snapshot(_at(92));
      sum = _sum(call.slices);
      expect(sum.droppedMs, 5000);
      expect(call.dropCount, 1);
      expect(call.events.single.duration!.inSeconds, 5);
    });
  });

  group('device events', () {
    const HistoryEventKind mic = HistoryEventKind.microphoneLost;
    const HistoryEventKind output = HistoryEventKind.outputLost;
    const HistoryEventKind headset = HistoryEventKind.headsetLost;
    const HistoryEventKind back = HistoryEventKind.deviceReturned;
    const HistoryEventKind micChanged = HistoryEventKind.microphoneChanged;
    const HistoryEventKind outputChanged = HistoryEventKind.outputChanged;

    for (final (HistoryEventKind a, HistoryEventKind b, HistoryEventKind one)
        in <(HistoryEventKind, HistoryEventKind, HistoryEventKind)>[
          (mic, output, headset),
          (micChanged, mic, mic),
          (outputChanged, headset, headset),
          (micChanged, back, back),
          (back, mic, mic),
          (mic, headset, headset),
          (mic, mic, mic),
        ]) {
      test('${a.name} and ${b.name} within 5 s are ${one.name}', () {
        for (final (HistoryEventKind first, HistoryEventKind second)
            in <(HistoryEventKind, HistoryEventKind)>[(a, b), (b, a)]) {
          final CallHistory call =
              (_recorder()
                    ..onDevice(_at(10), first)
                    ..onDevice(_at(14.9), second))
                  .snapshot(_at(20));
          expect(call.events.single.kind, one);
          expect(call.events.single.offset.inSeconds, 10);
        }
      });
    }

    test('5 seconds apart they are two', () {
      final CallHistory call =
          (_recorder()
                ..onDevice(_at(10), mic)
                ..onDevice(_at(15), output))
              .snapshot(_at(20));
      expect(call.events.map((HistoryEvent e) => e.kind), <HistoryEventKind>[
        mic,
        output,
      ]);
    });

    test('a drop in between does not split them', () {
      final CallHistory call =
          (_recorder()
                ..onDevice(_at(10), micChanged)
                ..onDropStart(_at(11))
                ..onDropEnd(_at(12))
                ..onDevice(_at(13), headset))
              .snapshot(_at(20));
      expect(call.events.map((HistoryEvent e) => e.kind), <HistoryEventKind>[
        headset,
        HistoryEventKind.reconnected,
      ]);
    });
  });

  test('events stay in order and the oldest go first past the limit', () {
    final CallRecorder recorder = _recorder()
      ..onDropStart(_at(1))
      ..onDevice(_at(2), HistoryEventKind.headsetLost)
      ..onDropEnd(_at(3));
    expect(
      recorder.snapshot(_at(3)).events.map((HistoryEvent e) => e.kind),
      <HistoryEventKind>[
        HistoryEventKind.reconnected,
        HistoryEventKind.headsetLost,
      ],
    );
    for (int i = 0; i < kHistoryMaxEvents; i++) {
      recorder.onServerMoved(_at(10 + i));
    }
    final CallHistory call = recorder.snapshot(_at(100));
    expect(call.events, hasLength(kHistoryMaxEvents));
    expect(call.omittedEvents, 2);
    expect(call.events.first.kind, HistoryEventKind.serverMoved);
  });

  test('a successor starts empty in the same state', () {
    final CallRecorder recorder = _recorder();
    _rate(recorder, 0, ConnectionQuality.good);
    recorder
      ..onTransport(mesh: true, server: false)
      ..onSample(_at(10), sampleOf(LinkQualityLevel.fair));
    final CallHistory next = recorder.successor(_at(12)).snapshot(_at(20));
    // Still the same call, as the call timer counts it.
    expect(next.startedAt, _at(0));
    expect(next.elapsed.inSeconds, 20);
    expect(historyTotals(next, HistoryWindow.wholeCall).sum.observedMs, 8000);
    expect(next.direct, isTrue);
    expect(_sum(next.slices).measuredFairMs, 3000);
    expect(_sum(next.slices).ratedFineMs, 5000);

    final CallRecorder dropped = _recorder()..onDropStart(_at(1));
    final CallHistory after = dropped.successor(_at(5)).snapshot(_at(6));
    expect(after.restoring, isTrue);
    expect(after.droppedTotal.inSeconds, 1);
  });

  test('a call is direct only if it never had a voice server', () {
    final CallRecorder recorder = _recorder()
      ..onTransport(mesh: true, server: false);
    expect(recorder.snapshot(_at(1)).direct, isTrue);
    recorder.onTransport(mesh: false, server: true);
    expect(recorder.snapshot(_at(2)).direct, isFalse);
    recorder.onTransport(mesh: true, server: false);
    expect(recorder.snapshot(_at(3)).direct, isFalse);
  });
}
