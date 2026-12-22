import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/ready_check/ready_check_decision.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';

const String _kSeparator = ' · ';

/// The counts of a running check, or the result of a finished one. Names
/// nobody, so it is safe while streaming.
String readyCheckSummary(
  FluxerLocalizations l10n,
  ReadyCheck check,
  ReadyCheckTally tally,
) {
  if (!check.isLive && tally.everyoneReady) {
    return l10n.partyReadyCheckEveryoneReady;
  }
  final int waiting = tally.waiting.length;
  return <String>[
    if (check.phase == ReadyCheckPhase.timedOut) l10n.partyReadyCheckTimeUp,
    l10n.partyReadyCheckTally(tally.ready.length, tally.total),
    if (tally.notReady.isNotEmpty)
      l10n.partyReadyCheckNotReadyCount(tally.notReady.length),
    if (waiting > 0)
      if (check.isLive)
        l10n.partyReadyCheckWaitingCount(waiting)
      else
        l10n.partyReadyCheckNoAnswerCount(waiting),
  ].join(_kSeparator);
}

/// The widest text [readyCheckSummary] gives a running check with [total]
/// people. Its space is kept free from the start, so the bar does not move
/// when an answer comes in.
String readyCheckWidestLiveSummary(FluxerLocalizations l10n, int total) {
  // 8 is as wide as a digit gets.
  final int count = int.parse('8' * '$total'.length);
  return <String>[
    l10n.partyReadyCheckTally(count, count),
    l10n.partyReadyCheckNotReadyCount(count),
    l10n.partyReadyCheckWaitingCount(count),
  ].join(_kSeparator);
}

/// What the cross does. [mutes]: it also keeps the person's next checks
/// away, which nothing else on screen would tell. [name] is null when it is
/// unknown or hidden.
String readyCheckHideLabel(
  FluxerLocalizations l10n, {
  required bool mutes,
  required String? name,
}) {
  final int minutes = kReadyCheckHideAuthorFor.inMinutes;
  return !mutes
      ? l10n.partyReadyCheckHideButton
      : name == null
      ? l10n.partyReadyCheckHidePersonButton(minutes)
      : l10n.partyReadyCheckHideFromButton(name, minutes);
}

/// The bar's title. [name] is null when it is unknown or hidden.
String readyCheckTitle(
  FluxerLocalizations l10n, {
  required bool own,
  required String? name,
}) => own
    ? l10n.partyReadyCheckTitleOwn
    : name == null
    ? l10n.partyReadyCheckTitle
    : l10n.partyReadyCheckTitleFrom(name);

String readyCheckStartedAnnouncement(FluxerLocalizations l10n, String? name) =>
    name == null
    ? l10n.partyReadyCheckAnnounce
    : l10n.partyReadyCheckAnnounceFrom(name);

/// Why a check cannot start, as a sentence.
String readyCheckBlockText(
  FluxerLocalizations l10n,
  ReadyCheckStartBlock block,
) => switch (block.kind) {
  ReadyCheckStartBlockKind.notInCall => l10n.partyReadyCheckBlockedNotInCall,
  ReadyCheckStartBlockKind.offline => l10n.partyReadyCheckBlockedOffline,
  ReadyCheckStartBlockKind.alreadyRunning =>
    l10n.partyReadyCheckBlockedAlreadyRunning,
  ReadyCheckStartBlockKind.starting => l10n.partyReadyCheckBlockedStarting,
  ReadyCheckStartBlockKind.alone => l10n.partyReadyCheckBlockedAlone,
  ReadyCheckStartBlockKind.permissionsUnknown =>
    l10n.partyReadyCheckBlockedPermissionsUnknown,
  ReadyCheckStartBlockKind.cannotSend => l10n.partyReadyCheckBlockedCannotSend,
  ReadyCheckStartBlockKind.cannotReact =>
    l10n.partyReadyCheckBlockedCannotReact,
  ReadyCheckStartBlockKind.slowMode => l10n.partyReadyCheckBlockedSlowMode(
    block.seconds,
  ),
  ReadyCheckStartBlockKind.cooldown => l10n.partyReadyCheckBlockedCooldown(
    block.seconds,
  ),
};
