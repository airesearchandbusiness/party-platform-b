import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';

/// The most columns a timeline can have; a call has no more slices.
const int kHistoryMaxColumns = kHistoryMaxSlices;

/// Poor time a slice needs before it is listed as trouble. One bad reading
/// is 2 seconds.
const Duration kHistoryTroubleMinimum = Duration(seconds: 2);

/// Rows of "What happened" at most; more is a wall of text.
const int kHistoryMaxMoments = 30;

/// What one column of the timeline shows, worst first.
enum HistoryState { dropped, poor, fair, good, ratedFine, unknown }

/// How long each state lasted in a part of a call, and the peaks in it.
@immutable
class HistoryTotals {
  const HistoryTotals({
    required this.windowMs,
    required this.sum,
    required this.reconnects,
  });

  /// Length of the part looked at.
  final int windowMs;

  /// Every slice of it added up.
  final HistorySlice sum;

  /// Losses of the link in it, one still going on included.
  final int reconnects;

  int msOf(HistoryState state) => switch (state) {
    HistoryState.dropped => sum.droppedMs,
    HistoryState.poor => sum.poorMs,
    HistoryState.fair => sum.measuredFairMs,
    HistoryState.good => sum.measuredGoodMs,
    HistoryState.ratedFine => sum.ratedFineMs,
    HistoryState.unknown => math.max(0, windowMs - sum.observedMs),
  };

  /// [msOf] as a share, 0..1. The slice at the start of the last 5 minutes
  /// may reach out of them, so the total can be a little over [windowMs].
  double shareOf(HistoryState state) {
    final int total = math.max(windowMs, sum.observedMs);
    return total == 0 ? 0 : msOf(state) / total;
  }
}

/// The slices and the slice width that answer for [window].
(List<HistorySlice>, Duration) historySlicesOf(
  CallHistory call,
  HistoryWindow window,
) => switch (window) {
  HistoryWindow.lastFiveMinutes => (call.recentSlices, kHistoryBaseSlice),
  HistoryWindow.wholeCall => (call.slices, call.sliceWidth),
};

/// Where [window] begins, from the start of the call.
Duration historyWindowStart(CallHistory call, HistoryWindow window) =>
    switch (window) {
      HistoryWindow.lastFiveMinutes when call.elapsed > kHistoryRecentWindow =>
        call.elapsed - kHistoryRecentWindow,
      HistoryWindow.lastFiveMinutes || HistoryWindow.wholeCall => Duration.zero,
    };

HistoryTotals historyTotals(CallHistory call, HistoryWindow window) {
  final Duration start = historyWindowStart(call, window);
  final Duration eventsStart = _eventsStart(call, window);
  final (List<HistorySlice> slices, _) = historySlicesOf(call, window);
  final int reconnects = switch (window) {
    HistoryWindow.wholeCall => call.dropCount,
    HistoryWindow.lastFiveMinutes =>
      (call.restoring ? 1 : 0) +
          call.events
              .where(
                (HistoryEvent e) =>
                    (e.kind == HistoryEventKind.reconnected ||
                        e.kind == HistoryEventKind.endedWhileReconnecting) &&
                    _reaches(e, eventsStart),
              )
              .length,
  };
  return HistoryTotals(
    windowMs: (call.elapsed - start).inMilliseconds,
    sum: slices.fold<HistorySlice>(
      const HistorySlice(index: 0),
      (HistorySlice sum, HistorySlice slice) => sum.merge(slice, index: 0),
    ),
    reconnects: reconnects,
  );
}

/// Where the events of [window] begin: with its first slice, which may start
/// a little before the window. The slices count as a whole, so a later
/// boundary would tell of a lost link without listing it.
Duration _eventsStart(CallHistory call, HistoryWindow window) {
  final int start = historyWindowStart(call, window).inMilliseconds;
  final int width = historySlicesOf(call, window).$2.inMilliseconds;
  return Duration(milliseconds: start - start % width);
}

/// Whether [event] happened at or after [start], or lasted into the time
/// after it.
bool _reaches(HistoryEvent event, Duration start) =>
    event.offset >= start ||
    event.offset + (event.duration ?? Duration.zero) > start;

/// [window] of [call] in [columns] columns, oldest first. The worst state in
/// a column wins, so that a short drop in a long call can still be seen.
List<HistoryState> resampleTimeline(
  CallHistory call,
  HistoryWindow window,
  int columns,
) {
  final int count = columns.clamp(1, kHistoryMaxColumns);
  final List<HistoryState> result = List<HistoryState>.filled(
    count,
    HistoryState.unknown,
  );
  final int windowStart = historyWindowStart(call, window).inMilliseconds;
  final int windowEnd = call.elapsed.inMilliseconds;
  final int length = windowEnd - windowStart;
  if (length <= 0) {
    return result;
  }
  final (List<HistorySlice> slices, Duration width) = historySlicesOf(
    call,
    window,
  );
  for (final HistorySlice slice in slices) {
    final HistoryState state = _worstOf(slice);
    final int start = slice.index * width.inMilliseconds;
    final int from = math.max(start, windowStart) - windowStart;
    final int to =
        math.min(start + width.inMilliseconds, windowEnd) - windowStart;
    if (state == HistoryState.unknown || to <= from) {
      continue;
    }
    final int first = from * count ~/ length;
    // The last column that this slice touches; its end is exclusive.
    final int last = (to * count - 1) ~/ length;
    for (int i = first; i <= last && i < count; i++) {
      if (state.index < result[i].index) {
        result[i] = state;
      }
    }
  }
  return result;
}

HistoryState _worstOf(HistorySlice slice) {
  if (slice.droppedMs > 0) {
    return HistoryState.dropped;
  }
  if (slice.poorMs > 0) {
    return HistoryState.poor;
  }
  if (slice.measuredFairMs > 0) {
    return HistoryState.fair;
  }
  if (slice.measuredGoodMs > 0) {
    return HistoryState.good;
  }
  return slice.ratedFineMs > 0 ? HistoryState.ratedFine : HistoryState.unknown;
}

/// A stretch of a call in which the player's connection was poor.
@immutable
class TroubleSpan {
  const TroubleSpan({
    required this.offset,
    required this.duration,
    this.peakRttMs,
    this.peakLossPercent,
    this.peakJitterMs,
  });

  /// Time from the start of the call.
  final Duration offset;

  /// Poor time in it, not its length on the timeline.
  final Duration duration;

  final int? peakRttMs;
  final double? peakLossPercent;
  final double? peakJitterMs;
}

/// The stretches of trouble in [call], oldest first: neighbouring slices
/// with at least [kHistoryTroubleMinimum] of poor time are one.
List<TroubleSpan> troubleSpans(
  CallHistory call, [
  HistoryWindow window = HistoryWindow.wholeCall,
]) {
  final (List<HistorySlice> slices, Duration width) = historySlicesOf(
    call,
    window,
  );
  final List<TroubleSpan> spans = <TroubleSpan>[];
  int firstIndex = 0;
  HistorySlice? run;
  void flush() {
    final HistorySlice? ended = run;
    run = null;
    if (ended != null) {
      spans.add(
        TroubleSpan(
          offset: width * firstIndex,
          duration: Duration(milliseconds: ended.poorMs),
          peakRttMs: ended.peakRttMs,
          peakLossPercent: ended.peakLossPercent,
          peakJitterMs: ended.peakJitterMs,
        ),
      );
    }
  }

  for (final HistorySlice slice in slices) {
    if (slice.poorMs < kHistoryTroubleMinimum.inMilliseconds) {
      flush();
      continue;
    }
    final HistorySlice? before = run;
    if (before != null && slice.index == before.index + 1) {
      run = before.merge(slice, index: slice.index);
    } else {
      flush();
      firstIndex = slice.index;
      run = slice;
    }
  }
  flush();
  return spans;
}

/// One row of "What happened": either a stretch of trouble or an event.
@immutable
class HistoryMoment {
  const HistoryMoment.trouble(TroubleSpan this.trouble) : event = null;
  const HistoryMoment.event(HistoryEvent this.event) : trouble = null;

  final TroubleSpan? trouble;
  final HistoryEvent? event;

  Duration get offset => trouble?.offset ?? event?.offset ?? Duration.zero;
}

/// What happened in [window] of [call], newest first and at most [limit],
/// and how many older ones that leaves out.
({List<HistoryMoment> moments, int omitted}) historyMoments(
  CallHistory call, {
  HistoryWindow window = HistoryWindow.wholeCall,
  int limit = kHistoryMaxMoments,
}) {
  final Duration start = _eventsStart(call, window);
  final List<HistoryMoment> all = <HistoryMoment>[
    for (final TroubleSpan span in troubleSpans(call, window))
      HistoryMoment.trouble(span),
    for (final HistoryEvent event in call.events)
      if (_reaches(event, start)) HistoryMoment.event(event),
  ]..sort((HistoryMoment a, HistoryMoment b) => b.offset.compareTo(a.offset));
  final int kept = math.min(limit, all.length);
  return (
    moments: all.sublist(0, kept),
    omitted:
        all.length -
        kept +
        (window == HistoryWindow.wholeCall ? call.omittedEvents : 0),
  );
}
