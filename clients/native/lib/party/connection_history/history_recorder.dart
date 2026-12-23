import 'dart:math' as math;

import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

/// How long one reading stands for the time after it. Readings come every 2
/// seconds, so this rides out two that failed.
const Duration kHistorySampleValidity = Duration(seconds: 5);

/// Device events closer together than this are one change: the app switches
/// device first and says what was unplugged about a second later.
const Duration kHistoryDeviceMergeWindow = Duration(seconds: 5);

/// What a stretch of a call counts as.
enum _Held { good, fair, poor, ratedFine, ratedPoor, dropped, unknown }

/// The numbers of one reading.
typedef _Peaks = ({int? rtt, double? loss, double? jitter});

const _Peaks _noPeaks = (rtt: null, loss: null, jitter: null);

/// Collects one call. Plain Dart without timers: each method takes the time
/// it happens at, and the time since the one before goes to whatever held
/// during it. The cost of a call is therefore the number of observations,
/// and its size is bounded however long it lasts.
class CallRecorder {
  CallRecorder({required this.startedAt}) : _last = startedAt;

  final DateTime startedAt;

  /// The time up to which the call was followed.
  DateTime _last;
  int _elapsedMs = 0;
  DateTime? _endedAt;

  // What holds now.
  _Held _sample = _Held.unknown;
  int _sampleUntilMs = 0;
  _Peaks _samplePeaks = _noPeaks;
  _Held _rating = _Held.unknown;
  bool _shared = false;
  bool _othersPoor = false;

  // The loss of the link that is going on, if any.
  bool _dropping = false;
  bool _dropObserved = false;
  int _dropStartMs = 0;
  int _dropMs = 0;

  int _dropCount = 0;
  int _droppedTotalMs = 0;
  bool _sawMesh = false;
  bool _sawServer = false;

  final _SliceList _whole = _SliceList(kHistoryBaseSlice.inMilliseconds);
  final _SliceList _recent = _SliceList(kHistoryBaseSlice.inMilliseconds);
  final List<HistoryEvent> _events = <HistoryEvent>[];
  int _omittedEvents = 0;

  /// The last moment anything was observed.
  DateTime get lastObservedAt => _last;

  bool get isRestoring => _dropping;

  /// A new record of the same call in the state this one is in. It knows
  /// nothing about the time before [now], except that it was.
  CallRecorder successor(DateTime now) {
    advanceTo(now);
    final CallRecorder next = CallRecorder(startedAt: startedAt)
      .._last = _last
      .._elapsedMs = _elapsedMs
      .._sample = _sample
      .._sampleUntilMs = _sampleUntilMs
      .._samplePeaks = _samplePeaks
      .._rating = _rating
      .._shared = _shared
      .._othersPoor = _othersPoor
      .._sawMesh = _sawMesh
      .._sawServer = _sawServer;
    next._whole.widenFor(_elapsedMs);
    next._recent.dropBefore(_elapsedMs - kHistoryRecentWindow.inMilliseconds);
    if (_dropping) {
      next.onDropStart(now);
    }
    return next;
  }

  /// Gives the time since the last observation to what held during it. A
  /// clock that went backwards adds nothing.
  void advanceTo(DateTime now) {
    if (_endedAt != null) {
      return;
    }
    final int delta = now.difference(_last).inMilliseconds;
    if (delta <= 0) {
      if (now.isBefore(_last)) {
        _last = now;
      }
      return;
    }
    // Not `now`, so the rest of a millisecond is not lost.
    _last = _last.add(Duration(milliseconds: delta));
    final int from = _elapsedMs;
    final int to = from + delta;
    _elapsedMs = to;
    _whole.widenFor(to);
    _recent.dropBefore(to - kHistoryRecentWindow.inMilliseconds);

    if (_dropping) {
      if (_dropObserved) {
        _add(_Held.dropped, from, to);
        _dropMs += delta;
        _droppedTotalMs += delta;
      }
      return;
    }
    final int split = _sample == _Held.unknown
        ? from
        : _sampleUntilMs.clamp(from, to);
    // With its numbers, so that no slice has the trouble without the cause.
    _add(_sample, from, split, peaks: _samplePeaks);
    _add(_rating, split, to);
  }

  void _add(_Held held, int from, int to, {_Peaks peaks = _noPeaks}) {
    if (held == _Held.unknown || to <= from) {
      return;
    }
    final bool poor = held == _Held.poor || held == _Held.ratedPoor;
    final bool fine = held == _Held.good || held == _Held.ratedFine;
    _whole.add(
      held,
      from,
      to,
      peaks: peaks,
      shared: poor && _shared,
      othersOnly: fine && _othersPoor,
    );
    _recent.add(
      held,
      math.max(from, _recent.firstKeptMs),
      to,
      peaks: peaks,
      shared: poor && _shared,
      othersOnly: fine && _othersPoor,
    );
  }

  /// Takes in one reading of the player's own link.
  void onSample(DateTime now, PartyLinkSample sample) {
    advanceTo(now);
    if (_endedAt != null) {
      return;
    }
    final _Held rated = _heldFor(sample.serverQuality);
    if (rated != _Held.unknown) {
      _rating = rated;
    }
    if (_dropping) {
      // It describes the lost link, not what comes after it.
      return;
    }
    _sampleUntilMs = _elapsedMs + kHistorySampleValidity.inMilliseconds;
    // Nothing was sent: the numbers are left over from before.
    final bool stale = sample.sending == false;
    final int? rtt = stale ? null : sample.rttMs;
    final double? loss = stale ? null : sample.lossPercent;
    final double? jitter = stale ? null : sample.jitterMs;
    final LinkQualityLevel measured = rawLinkLevel(
      rttMs: rtt,
      lossPercent: loss,
      jitterMs: jitter,
    );
    if (measured == LinkQualityLevel.hidden) {
      _sample = rated;
      _samplePeaks = _noPeaks;
      return;
    }
    _sample = switch (measured) {
      LinkQualityLevel.poor => _Held.poor,
      _ when rated == _Held.ratedPoor => _Held.ratedPoor,
      LinkQualityLevel.fair => _Held.fair,
      LinkQualityLevel.good || LinkQualityLevel.hidden => _Held.good,
    };
    _samplePeaks = (rtt: rtt, loss: loss, jitter: jitter);
    // Now as well, in case another reading replaces this one at once.
    _whole.peak(_elapsedMs, _samplePeaks);
    _recent.peak(_elapsedMs, _samplePeaks);
  }

  /// Takes in the voice server's ratings: the player's [own], and how many
  /// others are rated and how many of them poorly. Counts only, so nobody
  /// can be named later.
  void onRatings(
    DateTime now, {
    required ConnectionQuality own,
    required int othersRated,
    required int othersPoor,
  }) {
    advanceTo(now);
    _rating = _heldFor(own);
    _othersPoor = othersPoor > 0;
    // At least two, so that one other person's bad line does not make the
    // player's own a shared problem.
    _shared = othersRated >= 2 && othersPoor * 2 > othersRated;
  }

  static _Held _heldFor(ConnectionQuality quality) => switch (quality) {
    ConnectionQuality.excellent || ConnectionQuality.good => _Held.ratedFine,
    ConnectionQuality.poor || ConnectionQuality.lost => _Held.ratedPoor,
    ConnectionQuality.unknown => _Held.unknown,
  };

  /// Says what the call runs over. It is a direct call only if it never had
  /// a voice server.
  void onTransport({required bool mesh, required bool server}) {
    _sawMesh = _sawMesh || mesh;
    _sawServer = _sawServer || server;
  }

  /// The link was lost. Further phases of the same loss change nothing.
  void onDropStart(DateTime now) {
    advanceTo(now);
    if (_endedAt != null) {
      return;
    }
    _dropObserved = true;
    if (_dropping) {
      return;
    }
    _dropping = true;
    _dropStartMs = _elapsedMs;
    _dropMs = 0;
    _dropCount++;
    _sample = _Held.unknown;
  }

  /// The link is back.
  void onDropEnd(DateTime now) {
    advanceTo(now);
    _closeDrop(HistoryEventKind.reconnected);
  }

  void _closeDrop(HistoryEventKind kind) {
    if (!_dropping) {
      return;
    }
    _dropping = false;
    _addEvent(
      HistoryEvent(
        kind,
        offset: Duration(milliseconds: _dropStartMs),
        duration: Duration(milliseconds: _dropMs),
      ),
    );
  }

  /// The voice server moved the call and the new link works.
  void onServerMoved(DateTime now) {
    advanceTo(now);
    _addEvent(
      HistoryEvent(
        HistoryEventKind.serverMoved,
        offset: Duration(milliseconds: _elapsedMs),
      ),
    );
  }

  /// A device change. Several within [kHistoryDeviceMergeWindow] are one, and
  /// the one that says most about it stays.
  void onDevice(DateTime now, HistoryEventKind kind) {
    assert(_devicePriority(kind) >= 0, 'Not a device event: $kind');
    advanceTo(now);
    if (_endedAt != null) {
      return;
    }
    final Duration offset = Duration(milliseconds: _elapsedMs);
    final int last = _events.lastIndexWhere(
      (HistoryEvent e) => _devicePriority(e.kind) >= 0,
    );
    if (last >= 0 &&
        offset - _events[last].offset < kHistoryDeviceMergeWindow) {
      final HistoryEvent earlier = _events[last];
      final HistoryEventKind merged = _mergedDevice(earlier.kind, kind);
      if (merged != earlier.kind) {
        _events[last] = HistoryEvent(merged, offset: earlier.offset);
      }
      return;
    }
    _addEvent(HistoryEvent(kind, offset: offset));
  }

  static HistoryEventKind _mergedDevice(
    HistoryEventKind earlier,
    HistoryEventKind later,
  ) {
    const Set<HistoryEventKind> halves = <HistoryEventKind>{
      HistoryEventKind.microphoneLost,
      HistoryEventKind.outputLost,
    };
    if (earlier != later &&
        halves.contains(earlier) &&
        halves.contains(later)) {
      return HistoryEventKind.headsetLost;
    }
    return _devicePriority(later) > _devicePriority(earlier) ? later : earlier;
  }

  static int _devicePriority(HistoryEventKind kind) => switch (kind) {
    HistoryEventKind.headsetLost => 3,
    HistoryEventKind.microphoneLost || HistoryEventKind.outputLost => 2,
    HistoryEventKind.deviceReturned => 1,
    HistoryEventKind.microphoneChanged || HistoryEventKind.outputChanged => 0,
    HistoryEventKind.reconnected ||
    HistoryEventKind.serverMoved ||
    HistoryEventKind.endedWhileReconnecting => -1,
  };

  void _addEvent(HistoryEvent event) {
    if (_endedAt != null) {
      return;
    }
    // A loss is added when it ends but began before what happened meanwhile.
    int at = _events.length;
    while (at > 0 && _events[at - 1].offset > event.offset) {
      at--;
    }
    _events.insert(at, event);
    if (_events.length > kHistoryMaxEvents) {
      _events.removeAt(0);
      _omittedEvents++;
    }
  }

  /// Nobody watches the call from [now] on, so the time until the next
  /// observation is unknown.
  void markUnobserved(DateTime now) {
    advanceTo(now);
    _sample = _Held.unknown;
    _rating = _Held.unknown;
    _shared = false;
    _othersPoor = false;
    _dropObserved = false;
  }

  /// Ends the call. Nothing is taken in afterwards.
  void end(DateTime now) {
    if (_endedAt != null) {
      return;
    }
    advanceTo(now);
    _closeDrop(HistoryEventKind.endedWhileReconnecting);
    _endedAt = _last;
  }

  /// The call as it is at [now].
  CallHistory snapshot(DateTime now) {
    advanceTo(now);
    return CallHistory(
      startedAt: startedAt,
      endedAt: _endedAt,
      elapsed: Duration(milliseconds: _elapsedMs),
      sliceWidth: Duration(milliseconds: _whole.widthMs),
      slices: _whole.toList(),
      recentSlices: _recent.toList(),
      events: List<HistoryEvent>.unmodifiable(_events),
      omittedEvents: _omittedEvents,
      dropCount: _dropCount,
      droppedTotal: Duration(milliseconds: _droppedTotalMs),
      restoring: _dropping,
      direct: _sawMesh && !_sawServer,
    );
  }
}

/// Slices of one width by index, only those in which something is known.
class _SliceList {
  _SliceList(this.widthMs);

  int widthMs;

  /// The start of the first slice that is still kept.
  int firstKeptMs = 0;

  /// In index order, because time only goes forward.
  Map<int, HistorySlice> _slices = <int, HistorySlice>{};

  /// Doubles the width until the slice at [ms] fits [kHistoryMaxSlices].
  void widenFor(int ms) {
    while (ms ~/ widthMs >= kHistoryMaxSlices) {
      widthMs *= 2;
      final Map<int, HistorySlice> merged = <int, HistorySlice>{};
      for (final HistorySlice slice in _slices.values) {
        final int index = slice.index ~/ 2;
        final HistorySlice into = merged[index] ?? HistorySlice(index: index);
        merged[index] = into.merge(slice, index: index);
      }
      _slices = merged;
    }
  }

  /// Forgets the slices that ended at or before [ms].
  void dropBefore(int ms) {
    if (ms <= 0) {
      return;
    }
    final int first = ms ~/ widthMs;
    firstKeptMs = first * widthMs;
    _slices.removeWhere((int index, HistorySlice _) => index < first);
  }

  void add(
    _Held held,
    int from,
    int to, {
    required _Peaks peaks,
    required bool shared,
    required bool othersOnly,
  }) {
    int at = from;
    while (at < to) {
      final int index = at ~/ widthMs;
      final int stop = math.min(to, (index + 1) * widthMs);
      final int ms = stop - at;
      _mergeIn(
        HistorySlice(
          index: index,
          measuredGoodMs: held == _Held.good ? ms : 0,
          measuredFairMs: held == _Held.fair ? ms : 0,
          measuredPoorMs: held == _Held.poor ? ms : 0,
          ratedFineMs: held == _Held.ratedFine ? ms : 0,
          ratedPoorMs: held == _Held.ratedPoor ? ms : 0,
          droppedMs: held == _Held.dropped ? ms : 0,
          sharedTroubleMs: shared ? ms : 0,
          othersOnlyTroubleMs: othersOnly ? ms : 0,
          peakRttMs: peaks.rtt,
          peakLossPercent: peaks.loss,
          peakJitterMs: peaks.jitter,
        ),
      );
      at = stop;
    }
  }

  void peak(int at, _Peaks peaks) => _mergeIn(
    HistorySlice(
      index: at ~/ widthMs,
      peakRttMs: peaks.rtt,
      peakLossPercent: peaks.loss,
      peakJitterMs: peaks.jitter,
    ),
  );

  void _mergeIn(HistorySlice part) {
    final HistorySlice? before = _slices[part.index];
    _slices[part.index] = before == null
        ? part
        : before.merge(part, index: part.index);
  }

  List<HistorySlice> toList() =>
      List<HistorySlice>.unmodifiable(_slices.values);
}
