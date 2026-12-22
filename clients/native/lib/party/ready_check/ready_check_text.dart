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
