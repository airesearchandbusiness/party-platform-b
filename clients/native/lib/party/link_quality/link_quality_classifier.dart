import 'package:flutter/foundation.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

/// What the call bar shows about the player's own voice link.
enum LinkQualityLevel {
  /// Nothing is known: the upstream icon shows instead.
  hidden,
  good,
  fair,
  poor,
}

/// Round trip at or above which the link is Fair, in milliseconds. Voice
/// starts to feel late in a fast game from here.
const int kLinkFairRttMs = 150;

/// Round trip at or above which the link is Poor, in milliseconds. Talking
/// over each other becomes common from here.
const int kLinkPoorRttMs = 300;

/// Packet loss at or above which the link is Fair, in percent. Opus covers
/// less than this without audible gaps.
const double kLinkFairLossPercent = 2;

/// Packet loss at or above which the link is Poor, in percent. Words start
/// to drop out from here.
const double kLinkPoorLossPercent = 5;

/// Jitter at or above which the link is Fair, in milliseconds.
const double kLinkFairJitterMs = 30;

/// Jitter at or above which the link is Poor, in milliseconds. The jitter
/// buffer stretches audibly from here.
const double kLinkPoorJitterMs = 50;

/// Same-level samples needed before a worse level shows.
const int kLinkWorseSamples = 2;

/// Same-level samples needed before a better level shows. Longer than
/// [kLinkWorseSamples] so a link that keeps dipping does not flash Good.
const int kLinkBetterSamples = 3;

/// Unknown samples in a row needed before the level hides again.
const int kLinkHiddenSamples = 3;

/// The level one sample shows on its own. The worst signal wins.
LinkQualityLevel rawLinkLevel({
  ConnectionQuality? quality,
  int? rttMs,
  double? lossPercent,
  double? jitterMs,
}) {
  final bool qualityKnown =
      quality != null && quality != ConnectionQuality.unknown;
  if (!qualityKnown &&
      rttMs == null &&
      lossPercent == null &&
      jitterMs == null) {
    return LinkQualityLevel.hidden;
  }
  if (quality == ConnectionQuality.poor ||
      quality == ConnectionQuality.lost ||
      (rttMs != null && rttMs >= kLinkPoorRttMs) ||
      (lossPercent != null && lossPercent >= kLinkPoorLossPercent) ||
      (jitterMs != null && jitterMs >= kLinkPoorJitterMs)) {
    return LinkQualityLevel.poor;
  }
  if ((rttMs != null && rttMs >= kLinkFairRttMs) ||
      (lossPercent != null && lossPercent >= kLinkFairLossPercent) ||
      (jitterMs != null && jitterMs >= kLinkFairJitterMs)) {
    return LinkQualityLevel.fair;
  }
  return LinkQualityLevel.good;
}

/// The level on screen, plus the level that is waiting to replace it.
@immutable
class LinkQualityHysteresis {
  const LinkQualityHysteresis({
    this.shown = LinkQualityLevel.hidden,
    this.pending,
    this.pendingCount = 0,
  });

  /// Nothing shown and nothing waiting.
  static const LinkQualityHysteresis initial = LinkQualityHysteresis();

  final LinkQualityLevel shown;

  /// The level seen in the last [pendingCount] samples, when it differs
  /// from [shown].
  final LinkQualityLevel? pending;
  final int pendingCount;

  @override
  bool operator ==(Object other) =>
      other is LinkQualityHysteresis &&
      other.shown == shown &&
      other.pending == pending &&
      other.pendingCount == pendingCount;

  @override
  int get hashCode => Object.hash(shown, pending, pendingCount);

  @override
  String toString() =>
      'LinkQualityHysteresis($shown, pending: $pending x$pendingCount)';
}

/// Feeds one sample's [raw] level into [prev].
///
/// The first known level shows at once. After that a worse level needs
/// [kLinkWorseSamples] samples in a row, a better one [kLinkBetterSamples],
/// and hiding needs [kLinkHiddenSamples]. [immediate] (a lost link) shows
/// [raw] at once.
LinkQualityHysteresis stepLinkLevel(
  LinkQualityHysteresis prev,
  LinkQualityLevel raw, {
  bool immediate = false,
}) {
  if (raw == prev.shown) {
    return LinkQualityHysteresis(shown: prev.shown);
  }
  if (immediate || prev.shown == LinkQualityLevel.hidden) {
    return LinkQualityHysteresis(shown: raw);
  }
  final int count = prev.pending == raw ? prev.pendingCount + 1 : 1;
  final int needed = switch (raw) {
    LinkQualityLevel.hidden => kLinkHiddenSamples,
    _ when raw.index > prev.shown.index => kLinkWorseSamples,
    _ => kLinkBetterSamples,
  };
  if (count >= needed) {
    return LinkQualityHysteresis(shown: raw);
  }
  return LinkQualityHysteresis(
    shown: prev.shown,
    pending: raw,
    pendingCount: count,
  );
}
