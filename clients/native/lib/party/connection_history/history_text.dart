import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_timeline.dart';
import 'package:fluxer_app/party/connection_history/history_verdict.dart';

/// Longest report, so that it fits one chat message with room to write
/// around it.
const int kHistoryReportMaxLength = 1800;

/// Moments listed in a report.
const int kHistoryReportMaxMoments = 10;

/// [duration] in the two largest units that matter: "40 s", "1 min 20 s",
/// "40 min", "2 h 5 min". Seconds are left out from ten minutes on.
String historyDurationText(FluxerLocalizations l10n, Duration duration) {
  final int seconds = (duration.inMilliseconds / 1000).round();
  if (seconds < 60) {
    return l10n.partyConnectionHistoryDurationSeconds(
      seconds < 1 ? 1 : seconds,
    );
  }
  final int minutes = seconds ~/ 60;
  if (minutes < 10 && seconds % 60 != 0) {
    return l10n.partyConnectionHistoryDurationMinutesSeconds(
      minutes,
      seconds % 60,
    );
  }
  return _minutesText(l10n, minutes);
}

String _minutesText(FluxerLocalizations l10n, int minutes) => minutes < 60
    ? l10n.partyConnectionHistoryDurationMinutes(minutes)
    : l10n.partyConnectionHistoryDurationHoursMinutes(
        minutes ~/ 60,
        minutes % 60,
      );

/// How long ago [ago] is, without a clock time.
String historyAgoText(FluxerLocalizations l10n, Duration ago) {
  final int seconds = ago.inSeconds;
  if (seconds < 1) {
    return l10n.partyConnectionHistoryJustNow;
  }
  return l10n.partyConnectionHistoryAgo(
    seconds < 60
        ? l10n.partyConnectionHistoryDurationSeconds(seconds)
        : _minutesText(l10n, seconds ~/ 60),
  );
}

/// Time between [now] and the end of what is known of [call]; never
/// negative, also after the clock was set back.
Duration _sinceEnd(CallHistory call, DateTime now) {
  final DateTime end = call.endedAt ?? call.startedAt.add(call.elapsed);
  final Duration since = now.difference(end);
  return since.isNegative ? Duration.zero : since;
}

/// The title of [call]: "This call, 40 min so far" or "Ended 12 min ago,
/// lasted 40 min".
String historyCallTitle(
  FluxerLocalizations l10n,
  CallHistory call,
  DateTime now,
) {
  // Whole seconds, rounded down like the call timer.
  final String duration = historyDurationText(
    l10n,
    Duration(seconds: call.elapsed.inSeconds),
  );
  return call.endedAt == null
      ? l10n.partyConnectionHistoryHeaderCurrent(duration)
      : l10n.partyConnectionHistoryHeaderEnded(
          historyAgoText(l10n, _sinceEnd(call, now)),
          duration,
        );
}

String historyWindowText(FluxerLocalizations l10n, HistoryWindow window) =>
    switch (window) {
      HistoryWindow.lastFiveMinutes => l10n.partyConnectionHistoryWindowRecent,
      HistoryWindow.wholeCall => l10n.partyConnectionHistoryWindowWhole,
    };

String historyStateText(FluxerLocalizations l10n, HistoryState state) =>
    switch (state) {
      HistoryState.dropped => l10n.partyConnectionHistoryStateDropped,
      HistoryState.poor => l10n.partyLinkQualityPoor,
      HistoryState.fair => l10n.partyLinkQualityFair,
      HistoryState.good => l10n.partyLinkQualityGood,
      HistoryState.ratedFine => l10n.partyConnectionHistoryStateRatedFine,
      HistoryState.unknown => l10n.partyLinkQualityNotMeasured,
    };

/// "8 %" or "2.3 %": no decimal where it says nothing.
String _lossText(FluxerLocalizations l10n, double loss) {
  final String fixed = loss.toStringAsFixed(loss >= 10 ? 0 : 1);
  return l10n.partyLinkQualityLossValue(
    fixed.endsWith('.0') ? fixed.substring(0, fixed.length - 2) : fixed,
  );
}

String _jitterText(FluxerLocalizations l10n, double jitter) =>
    l10n.voiceConnectionJitterMs(jitter.toStringAsFixed(1));

/// The highest round trip, loss and jitter, each "Not measured" when null.
({String roundTrip, String loss, String jitter}) historyPeakTexts(
  FluxerLocalizations l10n,
  HistorySlice sum,
) {
  final String none = l10n.partyLinkQualityNotMeasured;
  final int? rtt = sum.peakRttMs;
  final double? loss = sum.peakLossPercent;
  final double? jitter = sum.peakJitterMs;
  return (
    roundTrip: rtt == null ? none : l10n.voiceConnectionLatencyMs(rtt),
    loss: loss == null ? none : _lossText(l10n, loss),
    jitter: jitter == null ? none : _jitterText(l10n, jitter),
  );
}

/// The answer in one sentence, to the player.
String historyVerdictText(FluxerLocalizations l10n, HistoryVerdict verdict) {
  final String duration = historyDurationText(l10n, verdict.duration);
  final Duration trouble = verdict.ownTrouble;
  final String own = historyDurationText(l10n, trouble);
  return switch (verdict.kind) {
    HistoryVerdictKind.dropped => l10n.partyConnectionHistoryVerdictDropped(
      duration,
    ),
    HistoryVerdictKind.directCall => l10n.partyConnectionHistoryVerdictDirect,
    HistoryVerdictKind.notEnough => l10n.partyConnectionHistoryVerdictNotEnough,
    HistoryVerdictKind.shared => l10n.partyConnectionHistoryVerdictShared(
      duration,
    ),
    HistoryVerdictKind.yours => _yoursText(l10n, verdict, duration),
    HistoryVerdictKind.unsteady => l10n.partyConnectionHistoryVerdictUnsteady(
      duration,
    ),
    HistoryVerdictKind.someoneElse =>
      trouble > Duration.zero
          ? l10n.partyConnectionHistoryVerdictSomeoneElseTrouble(own, duration)
          : l10n.partyConnectionHistoryVerdictSomeoneElse(duration),
    HistoryVerdictKind.ratedFine =>
      trouble > Duration.zero
          ? l10n.partyConnectionHistoryVerdictRatedFineTrouble(own)
          : l10n.partyConnectionHistoryVerdictRatedFine,
    HistoryVerdictKind.mostlyUnknown =>
      l10n.partyConnectionHistoryVerdictUnknown,
    HistoryVerdictKind.clean =>
      trouble > Duration.zero
          ? l10n.partyConnectionHistoryVerdictCleanTrouble(own)
          : l10n.partyConnectionHistoryVerdictClean,
  };
}

String _yoursText(
  FluxerLocalizations l10n,
  HistoryVerdict verdict,
  String duration,
) => switch (verdict.cause ?? HistoryCause.serverRating) {
  HistoryCause.loss => l10n.partyConnectionHistoryVerdictYoursLoss(
    duration,
    _lossText(l10n, verdict.peakLossPercent ?? 0),
  ),
  HistoryCause.roundTrip => l10n.partyConnectionHistoryVerdictYoursRoundTrip(
    duration,
    l10n.voiceConnectionLatencyMs(verdict.peakRttMs ?? 0),
  ),
  HistoryCause.jitter => l10n.partyConnectionHistoryVerdictYoursJitter(
    duration,
    _jitterText(l10n, verdict.peakJitterMs ?? 0),
  ),
  HistoryCause.serverRating => l10n.partyConnectionHistoryVerdictYoursRated(
    duration,
  ),
};

/// The answer as the player tells it to others. A report is read by the
/// teammate it is pasted for, to whom "your connection" would be their own.
String historyReportVerdictText(
  FluxerLocalizations l10n,
  HistoryVerdict verdict,
) {
  final String duration = historyDurationText(l10n, verdict.duration);
  final Duration trouble = verdict.ownTrouble;
  final String own = historyDurationText(l10n, trouble);
  return switch (verdict.kind) {
    HistoryVerdictKind.dropped => l10n.partyConnectionHistoryReportDropped(
      duration,
    ),
    HistoryVerdictKind.directCall => l10n.partyConnectionHistoryVerdictDirect,
    HistoryVerdictKind.notEnough => l10n.partyConnectionHistoryVerdictNotEnough,
    HistoryVerdictKind.shared => l10n.partyConnectionHistoryReportShared(
      duration,
    ),
    HistoryVerdictKind.yours => _mineText(l10n, verdict, duration),
    HistoryVerdictKind.unsteady => l10n.partyConnectionHistoryReportUnsteady(
      duration,
    ),
    HistoryVerdictKind.someoneElse =>
      trouble > Duration.zero
          ? l10n.partyConnectionHistoryReportSomeoneElseTrouble(own, duration)
          : l10n.partyConnectionHistoryReportSomeoneElse(duration),
    HistoryVerdictKind.ratedFine =>
      trouble > Duration.zero
          ? l10n.partyConnectionHistoryReportRatedFineTrouble(own)
          : l10n.partyConnectionHistoryReportRatedFine,
    HistoryVerdictKind.mostlyUnknown =>
      l10n.partyConnectionHistoryVerdictUnknown,
    HistoryVerdictKind.clean =>
      trouble > Duration.zero
          ? l10n.partyConnectionHistoryReportCleanTrouble(own)
          : l10n.partyConnectionHistoryReportClean,
  };
}

String _mineText(
  FluxerLocalizations l10n,
  HistoryVerdict verdict,
  String duration,
) => switch (verdict.cause ?? HistoryCause.serverRating) {
  HistoryCause.loss => l10n.partyConnectionHistoryReportMineLoss(
    duration,
    _lossText(l10n, verdict.peakLossPercent ?? 0),
  ),
  HistoryCause.roundTrip => l10n.partyConnectionHistoryReportMineRoundTrip(
    duration,
    l10n.voiceConnectionLatencyMs(verdict.peakRttMs ?? 0),
  ),
  HistoryCause.jitter => l10n.partyConnectionHistoryReportMineJitter(
    duration,
    _jitterText(l10n, verdict.peakJitterMs ?? 0),
  ),
  HistoryCause.serverRating => l10n.partyConnectionHistoryReportMineRated(
    duration,
  ),
};

String _eventText(
  FluxerLocalizations l10n,
  HistoryEvent event,
) => switch (event.kind) {
  HistoryEventKind.reconnected => l10n.partyConnectionHistoryEventReconnected(
    historyDurationText(l10n, event.duration ?? Duration.zero),
  ),
  HistoryEventKind.serverMoved => l10n.partyConnectionHistoryEventServerMoved,
  HistoryEventKind.microphoneLost =>
    l10n.partyConnectionHistoryEventMicrophoneLost,
  HistoryEventKind.outputLost => l10n.partyConnectionHistoryEventOutputLost,
  HistoryEventKind.headsetLost => l10n.partyConnectionHistoryEventHeadsetLost,
  HistoryEventKind.deviceReturned =>
    l10n.partyConnectionHistoryEventDeviceReturned,
  HistoryEventKind.microphoneChanged =>
    l10n.partyConnectionHistoryEventMicrophoneChanged,
  HistoryEventKind.outputChanged =>
    l10n.partyConnectionHistoryEventOutputChanged,
  HistoryEventKind.endedWhileReconnecting =>
    l10n.partyConnectionHistoryEventEndedReconnecting,
};

String _troubleText(FluxerLocalizations l10n, TroubleSpan span) {
  final String duration = historyDurationText(l10n, span.duration);
  final HistoryCause cause = mainHistoryCause(
    rttMs: span.peakRttMs,
    lossPercent: span.peakLossPercent,
    jitterMs: span.peakJitterMs,
  );
  return switch (cause) {
    HistoryCause.loss => l10n.partyConnectionHistoryTroubleLoss(
      duration,
      _lossText(l10n, span.peakLossPercent ?? 0),
    ),
    HistoryCause.roundTrip => l10n.partyConnectionHistoryTroubleRoundTrip(
      duration,
      l10n.voiceConnectionLatencyMs(span.peakRttMs ?? 0),
    ),
    HistoryCause.jitter => l10n.partyConnectionHistoryTroubleJitter(
      duration,
      _jitterText(l10n, span.peakJitterMs ?? 0),
    ),
    HistoryCause.serverRating => l10n.partyConnectionHistoryTroubleRated(
      duration,
    ),
  };
}

/// One line of "What happened": "4 min ago: Poor for 40 s, up to 8 % lost".
String historyMomentText(
  FluxerLocalizations l10n,
  CallHistory call,
  HistoryMoment moment,
  DateTime now,
) {
  final TroubleSpan? trouble = moment.trouble;
  final HistoryEvent? event = moment.event;
  final Duration ago = _sinceEnd(call, now) + call.elapsed - moment.offset;
  return l10n.partyConnectionHistoryMoment(
    historyAgoText(l10n, ago),
    trouble != null
        ? _troubleText(l10n, trouble)
        : event != null
        ? _eventText(l10n, event)
        : '',
  );
}

String historyReconnectsText(FluxerLocalizations l10n, HistoryTotals totals) =>
    l10n.partyConnectionHistoryReconnectsValue(
      totals.reconnects,
      historyDurationText(l10n, Duration(milliseconds: totals.sum.droppedMs)),
    );

/// The share of time in each state that occurred: "Good: 90 %, Poor: 10 %".
String historySharesText(FluxerLocalizations l10n, HistoryTotals totals) =>
    <String>[
      for (final HistoryState state in kHistoryStateOrder)
        if (totals.msOf(state) > 0)
          l10n.partyConnectionHistoryShare(
            historyStateText(l10n, state),
            _percentText(totals.shareOf(state)),
          ),
    ].join(', ');

/// The states as the legend and the shares list them: best first, as a reader
/// expects the usual state before the odd one.
const List<HistoryState> kHistoryStateOrder = <HistoryState>[
  HistoryState.good,
  HistoryState.ratedFine,
  HistoryState.fair,
  HistoryState.poor,
  HistoryState.dropped,
  HistoryState.unknown,
];

String _percentText(double share) {
  final int percent = (share * 100).round();
  return percent == 0 ? '<1' : '$percent';
}

/// A plain-text report of [window] of [call] to paste in a chat, told by
/// the player who pastes it.
///
/// It is built from [call] alone, which can hold no name, address or id
/// (history_models.dart), and says how long ago things were instead of a
/// clock time, which would give away the time zone.
String buildConnectionReport(
  FluxerLocalizations l10n,
  CallHistory call,
  HistoryWindow window,
  DateTime now,
) {
  final HistoryTotals totals = historyTotals(call, window);
  final HistoryVerdict verdict = judgeConnection(call, window);
  final ({String roundTrip, String loss, String jitter}) peaks =
      historyPeakTexts(l10n, totals.sum);
  final List<String> head = <String>[
    l10n.partyConnectionHistoryReportHeading,
    historyCallTitle(l10n, call, now),
    historyWindowText(l10n, window),
    historyReportVerdictText(l10n, verdict),
    if (!call.direct) ...<String>[
      l10n.partyConnectionHistoryReportPeaks(
        peaks.roundTrip,
        peaks.loss,
        peaks.jitter,
      ),
      historySharesText(l10n, totals),
    ],
    l10n.partyConnectionHistoryReportLine(
      l10n.partyConnectionHistoryReconnectsLabel,
      historyReconnectsText(l10n, totals),
    ),
  ];
  final String? note = verdict.needsNote
      ? l10n.partyConnectionHistoryReportNote
      : null;

  String build(int limit) {
    final (:List<HistoryMoment> moments, :int omitted) = historyMoments(
      call,
      window: window,
      limit: limit,
    );
    return <String>[
      ...head.where((String line) => line.isNotEmpty),
      for (final HistoryMoment moment in moments)
        '- ${historyMomentText(l10n, call, moment, now)}',
      if (omitted > 0) l10n.partyConnectionHistoryMomentsOmitted(omitted),
      ?note,
    ].join('\n');
  }

  int limit = kHistoryReportMaxMoments;
  String report = build(limit);
  while (report.length > kHistoryReportMaxLength && limit > 0) {
    limit--;
    report = build(limit);
  }
  return report;
}
