// What Connection history remembers. Structural privacy rule: no field here
// may hold text or an untyped object. Only numbers, bools, enums, durations
// and a call's start and end time, so that no name, address or id of a
// person, channel, server or device can get into the history or its report.

import 'package:flutter/foundation.dart';

/// Calls kept, the current one included. Enough for an evening's queue.
const int kHistoryMaxCalls = 5;

/// Slices kept for a whole call. Longer calls get wider slices.
const int kHistoryMaxSlices = 240;

/// Events kept per call; the oldest go first and are counted.
const int kHistoryMaxEvents = 64;

/// Width of a slice until a call outgrows [kHistoryMaxSlices], and always in
/// [CallHistory.recentSlices].
const Duration kHistoryBaseSlice = Duration(seconds: 10);

/// How far back [CallHistory.recentSlices] reaches.
const Duration kHistoryRecentWindow = Duration(minutes: 5);

/// The most slices [CallHistory.recentSlices] can hold: 30, and one more
/// because the window rarely starts on a slice edge.
const int kHistoryMaxRecentSlices = 31;

/// What part of a call to look at.
enum HistoryWindow { lastFiveMinutes, wholeCall }

/// What happened to the connection at one moment.
enum HistoryEventKind {
  reconnected,
  serverMoved,
  microphoneLost,
  outputLost,
  headsetLost,
  deviceReturned,
  microphoneChanged,
  outputChanged,
  endedWhileReconnecting,
}

/// One slice of a call: how much of it was spent in each state. Time in none
/// of them is unknown.
@immutable
class HistorySlice {
  const HistorySlice({
    required this.index,
    this.measuredGoodMs = 0,
    this.measuredFairMs = 0,
    this.measuredPoorMs = 0,
    this.ratedFineMs = 0,
    this.ratedPoorMs = 0,
    this.droppedMs = 0,
    this.sharedTroubleMs = 0,
    this.othersOnlyTroubleMs = 0,
    this.peakRttMs,
    this.peakLossPercent,
    this.peakJitterMs,
  });

  /// Position in the call, in slice widths from its start.
  final int index;

  /// Time with a level measured from the player's own microphone path.
  final int measuredGoodMs;
  final int measuredFairMs;
  final int measuredPoorMs;

  /// Time with nothing measured but a rating by the voice server.
  final int ratedFineMs;

  /// Time that was poor by the voice server's rating alone.
  final int ratedPoorMs;

  /// Time without a link to the voice server.
  final int droppedMs;

  /// Poor time in which most of the others were poor too.
  final int sharedTroubleMs;

  /// Good time in which somebody else was poor.
  final int othersOnlyTroubleMs;

  final int? peakRttMs;
  final double? peakLossPercent;
  final double? peakJitterMs;

  int get measuredMs => measuredGoodMs + measuredFairMs + measuredPoorMs;

  /// Measured and rated poor together.
  int get poorMs => measuredPoorMs + ratedPoorMs;

  /// Time in any known state.
  int get observedMs => measuredMs + ratedFineMs + ratedPoorMs + droppedMs;

  /// Both slices as one with [index]: times add up, peaks keep the larger.
  HistorySlice merge(HistorySlice other, {required int index}) => HistorySlice(
    index: index,
    measuredGoodMs: measuredGoodMs + other.measuredGoodMs,
    measuredFairMs: measuredFairMs + other.measuredFairMs,
    measuredPoorMs: measuredPoorMs + other.measuredPoorMs,
    ratedFineMs: ratedFineMs + other.ratedFineMs,
    ratedPoorMs: ratedPoorMs + other.ratedPoorMs,
    droppedMs: droppedMs + other.droppedMs,
    sharedTroubleMs: sharedTroubleMs + other.sharedTroubleMs,
    othersOnlyTroubleMs: othersOnlyTroubleMs + other.othersOnlyTroubleMs,
    peakRttMs: largerOf(peakRttMs, other.peakRttMs),
    peakLossPercent: largerOf(peakLossPercent, other.peakLossPercent),
    peakJitterMs: largerOf(peakJitterMs, other.peakJitterMs),
  );

  @override
  String toString() =>
      'HistorySlice($index, good: $measuredGoodMs, fair: $measuredFairMs, '
      'poor: $measuredPoorMs, ratedFine: $ratedFineMs, '
      'ratedPoor: $ratedPoorMs, dropped: $droppedMs, '
      'shared: $sharedTroubleMs, othersOnly: $othersOnlyTroubleMs, '
      'rtt: $peakRttMs, loss: $peakLossPercent, jitter: $peakJitterMs)';
}

/// The larger of two peaks, where null means not measured.
T? largerOf<T extends num>(T? a, T? b) {
  if (a == null || b == null) {
    return a ?? b;
  }
  return a >= b ? a : b;
}

/// Something that happened during a call.
@immutable
class HistoryEvent {
  const HistoryEvent(this.kind, {required this.offset, this.duration});

  final HistoryEventKind kind;

  /// Time from the start of the call to when it began.
  final Duration offset;

  /// How long it lasted; null for a moment.
  final Duration? duration;

  @override
  String toString() =>
      'HistoryEvent(${kind.name}, at: $offset, for: $duration)';
}

/// The connection during one call.
@immutable
class CallHistory {
  const CallHistory({
    required this.startedAt,
    required this.elapsed,
    this.endedAt,
    this.sliceWidth = kHistoryBaseSlice,
    this.slices = const <HistorySlice>[],
    this.recentSlices = const <HistorySlice>[],
    this.events = const <HistoryEvent>[],
    this.omittedEvents = 0,
    this.dropCount = 0,
    this.droppedTotal = Duration.zero,
    this.restoring = false,
    this.direct = false,
  });

  final DateTime startedAt;

  /// Null while the call is running.
  final DateTime? endedAt;

  /// Length of the call as far as it was followed.
  final Duration elapsed;

  /// Width of [slices].
  final Duration sliceWidth;

  /// The whole call, sorted by index, without the slices where nothing is
  /// known.
  final List<HistorySlice> slices;

  /// The last [kHistoryRecentWindow] of the call in [kHistoryBaseSlice]
  /// steps, whatever [sliceWidth] has grown to.
  final List<HistorySlice> recentSlices;

  /// Oldest first, at most [kHistoryMaxEvents].
  final List<HistoryEvent> events;

  /// Older events that no longer fit.
  final int omittedEvents;

  /// How often the link was lost, a loss still going on included.
  final int dropCount;
  final Duration droppedTotal;

  /// Whether the link is lost right now.
  final bool restoring;

  /// Whether this was a direct (peer-to-peer) call, which has no voice
  /// server to measure against.
  final bool direct;

  @override
  String toString() =>
      'CallHistory(start: $startedAt, end: $endedAt, elapsed: $elapsed, '
      'width: $sliceWidth, slices: $slices, recent: $recentSlices, '
      'events: $events, omitted: $omittedEvents, drops: $dropCount, '
      'dropped: $droppedTotal, restoring: $restoring, direct: $direct)';
}

/// The calls Party remembers, newest first.
@immutable
class ConnectionHistoryState {
  const ConnectionHistoryState({this.calls = const <CallHistory>[]});

  static const ConnectionHistoryState empty = ConnectionHistoryState();

  final List<CallHistory> calls;

  @override
  String toString() => 'ConnectionHistoryState($calls)';
}
