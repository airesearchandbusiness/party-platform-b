import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';

/// Loss of the link that decides the verdict. Shorter ones are over before
/// a teammate has said anything.
const Duration kVerdictDropped = Duration(milliseconds: 1500);

/// Poor time that counts as trouble: three readings, so one odd one does
/// not blame the player's connection.
const Duration kVerdictPoor = Duration(seconds: 6);

/// Trouble of others only that is worth saying: as long as the player's own.
const Duration kVerdictOthers = Duration(seconds: 6);

/// Share of the poor time that must be shared before it is called shared.
const double kVerdictSharedShare = 0.5;

/// Fair time below this is an ordinary wobble.
const Duration kVerdictFair = Duration(seconds: 20);

/// Share of the measured time that must be fair, so that a long good call
/// is not called unsteady for a few bad minutes.
const double kVerdictFairShare = 0.25;

/// Share of the time that must be known before anything is called fine.
const double kVerdictKnownShare = 0.5;

/// The answer to "was it me?".
enum HistoryVerdictKind {
  dropped,
  directCall,
  notEnough,
  shared,
  yours,
  unsteady,
  someoneElse,
  ratedFine,
  mostlyUnknown,
  clean,
}

/// What made the player's connection poor.
enum HistoryCause { roundTrip, loss, jitter, serverRating }

/// The answer, with the numbers its sentence needs.
@immutable
class HistoryVerdict {
  const HistoryVerdict(
    this.kind, {
    this.duration = Duration.zero,
    this.ownTrouble = Duration.zero,
    this.cause,
    this.peakRttMs,
    this.peakLossPercent,
    this.peakJitterMs,
  });

  final HistoryVerdictKind kind;

  /// How long the trouble lasted, where the kind is about trouble.
  final Duration duration;

  /// Poor or lost time of the player's own that was too short to decide the
  /// verdict. Set where the verdict is that their side looked fine: the
  /// timeline shows that time, so the sentence must not deny it.
  final Duration ownTrouble;

  /// Set for [HistoryVerdictKind.yours].
  final HistoryCause? cause;
  final int? peakRttMs;
  final double? peakLossPercent;
  final double? peakJitterMs;

  /// Whether the reader needs to know that the numbers are about what the
  /// player sends, not what they hear.
  bool get needsNote => switch (kind) {
    HistoryVerdictKind.notEnough || HistoryVerdictKind.directCall => false,
    HistoryVerdictKind.dropped ||
    HistoryVerdictKind.shared ||
    HistoryVerdictKind.yours ||
    HistoryVerdictKind.unsteady ||
    HistoryVerdictKind.someoneElse ||
    HistoryVerdictKind.ratedFine ||
    HistoryVerdictKind.mostlyUnknown ||
    HistoryVerdictKind.clean => true,
  };
}

/// Judges [window] of [call]. The first rule that matches wins.
HistoryVerdict judgeConnection(CallHistory call, HistoryWindow window) {
  final HistoryTotals totals = historyTotals(call, window);
  final HistorySlice sum = totals.sum;

  if (sum.droppedMs >= kVerdictDropped.inMilliseconds) {
    return HistoryVerdict(
      HistoryVerdictKind.dropped,
      duration: Duration(milliseconds: sum.droppedMs),
    );
  }
  if (call.direct) {
    return const HistoryVerdict(HistoryVerdictKind.directCall);
  }
  if (sum.observedMs == 0) {
    return const HistoryVerdict(HistoryVerdictKind.notEnough);
  }
  if (sum.poorMs >= kVerdictPoor.inMilliseconds) {
    final Duration poor = Duration(milliseconds: sum.poorMs);
    if (sum.sharedTroubleMs >= sum.poorMs * kVerdictSharedShare) {
      return HistoryVerdict(HistoryVerdictKind.shared, duration: poor);
    }
    return HistoryVerdict(
      HistoryVerdictKind.yours,
      duration: poor,
      cause: mainHistoryCause(
        rttMs: sum.peakRttMs,
        lossPercent: sum.peakLossPercent,
        jitterMs: sum.peakJitterMs,
      ),
      peakRttMs: sum.peakRttMs,
      peakLossPercent: sum.peakLossPercent,
      peakJitterMs: sum.peakJitterMs,
    );
  }
  if (sum.measuredFairMs >= kVerdictFair.inMilliseconds &&
      sum.measuredFairMs >= sum.measuredMs * kVerdictFairShare) {
    return HistoryVerdict(
      HistoryVerdictKind.unsteady,
      duration: Duration(milliseconds: sum.measuredFairMs),
    );
  }
  final Duration ownTrouble = Duration(
    milliseconds: sum.poorMs + sum.droppedMs,
  );
  // Before the rules about how much is known: it is told by ratings alone,
  // which still arrive while Party is minimized.
  if (sum.othersOnlyTroubleMs >= kVerdictOthers.inMilliseconds) {
    return HistoryVerdict(
      HistoryVerdictKind.someoneElse,
      duration: Duration(milliseconds: sum.othersOnlyTroubleMs),
      ownTrouble: ownTrouble,
    );
  }
  final double enough = totals.windowMs * kVerdictKnownShare;
  if (sum.measuredMs < enough) {
    return sum.measuredGoodMs + sum.ratedFineMs >= enough
        ? HistoryVerdict(HistoryVerdictKind.ratedFine, ownTrouble: ownTrouble)
        : const HistoryVerdict(HistoryVerdictKind.mostlyUnknown);
  }
  return HistoryVerdict(HistoryVerdictKind.clean, ownTrouble: ownTrouble);
}

/// The measure whose peak went furthest over its Poor threshold, or the
/// server's rating when none reached it.
HistoryCause mainHistoryCause({
  int? rttMs,
  double? lossPercent,
  double? jitterMs,
}) {
  HistoryCause cause = HistoryCause.serverRating;
  double worst = 0;
  void consider(HistoryCause candidate, num? peak, num threshold) {
    if (peak == null || peak < threshold) {
      return;
    }
    final double ratio = peak / threshold;
    if (ratio > worst) {
      worst = ratio;
      cause = candidate;
    }
  }

  // Loss first: on a tie it is what the others heard.
  consider(HistoryCause.loss, lossPercent, kLinkPoorLossPercent);
  consider(HistoryCause.roundTrip, rttMs, kLinkPoorRttMs);
  consider(HistoryCause.jitter, jitterMs, kLinkPoorJitterMs);
  return cause;
}
