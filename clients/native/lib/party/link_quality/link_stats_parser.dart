import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show StatsReport;

/// One reading of the player's own microphone path, taken from the WebRTC
/// stats of the audio sender. Every field may be null: platforms differ in
/// what they fill, and nothing is made up for a missing field.
@immutable
class LinkStatsSnapshot {
  const LinkStatsSnapshot({
    this.rttMs,
    this.jitterMs,
    this.fractionLost,
    this.packetsLost,
    this.packetsSent,
  });

  /// Round trip to the voice server, in milliseconds. From the server's
  /// receiver report, or from the active ICE candidate pair when that is
  /// missing.
  final double? rttMs;

  /// Jitter the server sees on the player's audio, in milliseconds.
  final double? jitterMs;

  /// Share of the player's packets lost on the way, 0..1, from the last
  /// receiver report.
  final double? fractionLost;

  /// Packets lost on the way, counted since the call started.
  final int? packetsLost;

  /// Packets sent, counted since the call started.
  final int? packetsSent;

  bool get hasAnyValue =>
      rttMs != null ||
      jitterMs != null ||
      fractionLost != null ||
      packetsLost != null ||
      packetsSent != null;

  @override
  bool operator ==(Object other) =>
      other is LinkStatsSnapshot &&
      other.rttMs == rttMs &&
      other.jitterMs == jitterMs &&
      other.fractionLost == fractionLost &&
      other.packetsLost == packetsLost &&
      other.packetsSent == packetsSent;

  @override
  int get hashCode =>
      Object.hash(rttMs, jitterMs, fractionLost, packetsLost, packetsSent);

  @override
  String toString() =>
      'LinkStatsSnapshot(rttMs: $rttMs, jitterMs: $jitterMs, '
      'fractionLost: $fractionLost, packetsLost: $packetsLost, '
      'packetsSent: $packetsSent)';
}

/// Reads [reports] from the audio sender's `getStats()`.
///
/// The round trip, jitter and loss of the player's own audio live on the
/// `remote-inbound-rtp` report (the server's receiver report), which the
/// audio `outbound-rtp` report names in `remoteId`. When the round trip is
/// missing there, the succeeded (preferably nominated) `candidate-pair`
/// gives `currentRoundTripTime`. Returns null when no field is usable.
LinkStatsSnapshot? parseLinkStatsReports(List<StatsReport> reports) {
  if (reports.isEmpty) {
    return null;
  }
  final Map<String, StatsReport> byId = <String, StatsReport>{
    for (final StatsReport report in reports) report.id: report,
  };

  StatsReport? outbound;
  for (final StatsReport report in reports) {
    if (report.type == 'outbound-rtp' && _isAudio(report)) {
      outbound = report;
      break;
    }
  }

  StatsReport? remoteInbound;
  if (outbound != null) {
    final Object? remoteId = outbound.values['remoteId'];
    if (remoteId is String) {
      final StatsReport? candidate = byId[remoteId];
      if (candidate != null && candidate.type == 'remote-inbound-rtp') {
        remoteInbound = candidate;
      }
    }
  }

  final Map<dynamic, dynamic>? remote = remoteInbound?.values;
  double? rttMs = _seconds(remote?['roundTripTime']);
  final double? jitterMs = _seconds(remote?['jitter']);
  final double? fraction = _fraction(remote?['fractionLost']);
  final int? packetsLost = _count(remote?['packetsLost']);
  final int? packetsSent = _count(outbound?.values['packetsSent']);

  rttMs ??= _candidatePairRttMs(reports);

  final LinkStatsSnapshot snapshot = LinkStatsSnapshot(
    rttMs: rttMs,
    jitterMs: jitterMs,
    fractionLost: fraction,
    packetsLost: packetsLost,
    packetsSent: packetsSent,
  );
  return snapshot.hasAnyValue ? snapshot : null;
}

/// Packet loss on the player's audio between two readings, in percent.
///
/// Uses the server's `fractionLost` in [next] when present. Otherwise the
/// change in packets lost over the change in packets sent plus lost. Returns
/// null for the first reading, after a counter went down (a reset), and
/// when nothing was sent in between: a muted microphone sends nothing, and
/// that is not 0 % loss.
double? lossPercentBetween(LinkStatsSnapshot? prev, LinkStatsSnapshot next) {
  final double? fraction = next.fractionLost;
  if (fraction != null) {
    return fraction * 100;
  }
  if (prev == null) {
    return null;
  }
  final int? lostBefore = prev.packetsLost;
  final int? lostNow = next.packetsLost;
  final int? sentBefore = prev.packetsSent;
  final int? sentNow = next.packetsSent;
  if (lostBefore == null ||
      lostNow == null ||
      sentBefore == null ||
      sentNow == null) {
    return null;
  }
  final int lost = lostNow - lostBefore;
  final int sent = sentNow - sentBefore;
  if (lost < 0 || sent < 0) {
    return null;
  }
  final int total = sent + lost;
  if (total == 0) {
    return null;
  }
  return lost * 100 / total;
}

bool _isAudio(StatsReport report) {
  final Object? kind = report.values['kind'] ?? report.values['mediaType'];
  return kind == 'audio';
}

double? _candidatePairRttMs(List<StatsReport> reports) {
  double? anySucceeded;
  for (final StatsReport report in reports) {
    if (report.type != 'candidate-pair' ||
        report.values['state'] != 'succeeded') {
      continue;
    }
    final double? rtt = _seconds(report.values['currentRoundTripTime']);
    if (rtt == null) {
      continue;
    }
    if (_isTrue(report.values['nominated'])) {
      return rtt;
    }
    anySucceeded ??= rtt;
  }
  return anySucceeded;
}

bool _isTrue(Object? value) => value == true || value == 'true';

/// A finite, non-negative number from a num or a numeric String.
double? _number(Object? value) {
  final double? parsed = switch (value) {
    final num n => n.toDouble(),
    final String s => double.tryParse(s.trim()),
    _ => null,
  };
  if (parsed == null || !parsed.isFinite || parsed < 0) {
    return null;
  }
  return parsed;
}

double? _seconds(Object? value) {
  final double? seconds = _number(value);
  return seconds == null ? null : seconds * 1000;
}

double? _fraction(Object? value) {
  final double? fraction = _number(value);
  return fraction == null || fraction > 1 ? null : fraction;
}

int? _count(Object? value) => _number(value)?.round();
