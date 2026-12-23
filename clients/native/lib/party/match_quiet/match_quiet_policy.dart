import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';

/// How far the clock may run behind the start of a quiet before the quiet
/// no longer counts. A small correction by the time service is normal.
const Duration kMatchQuietClockSlack = Duration(minutes: 1);

/// One entry of the "Quiet on this device" menu.
@immutable
class MatchQuietChoice {
  /// Until the player's game closes.
  const MatchQuietChoice.untilGameEnds() : seconds = null;

  /// For [seconds], one of [kMatchQuietDurationsSeconds].
  const MatchQuietChoice.lasting(int this.seconds);

  /// Null for "until I stop playing".
  final int? seconds;

  bool get isUntilGameEnds => seconds == null;

  @override
  bool operator ==(Object other) =>
      other is MatchQuietChoice && other.seconds == seconds;

  @override
  int get hashCode => seconds.hashCode;

  @override
  String toString() => 'MatchQuietChoice(${seconds ?? 'game'})';
}

/// What the menu offers here. Phones get nothing: their notifications are
/// decided by the server. "Until I stop playing" comes first, and only where
/// Party can see a game close.
List<MatchQuietChoice> matchQuietChoices({
  required bool desktop,
  required bool canDetectGame,
}) => <MatchQuietChoice>[
  if (desktop) ...<MatchQuietChoice>[
    if (canDetectGame) const MatchQuietChoice.untilGameEnds(),
    for (final int seconds in kMatchQuietDurationsSeconds)
      MatchQuietChoice.lasting(seconds),
  ],
];

/// Whether [quiet] is over at [now], or [now] is before it began.
bool matchQuietIsOver(MatchQuiet quiet, DateTime now) =>
    !now.isBefore(quiet.endsAt) ||
    now.isBefore(quiet.startedAt.subtract(kMatchQuietClockSlack));

/// The quiet a message in [channelId] falls under: the channel or DM itself,
/// then the channel a thread belongs to ([parentChannelId]), then the
/// server. An entry that is over does not count even when no timer has
/// removed it yet. Without a [guildId] no server quiet applies: when in
/// doubt the message alerts.
MatchQuiet? matchQuietFor(
  MatchQuietState state, {
  required String channelId,
  required String? guildId,
  required String? parentChannelId,
  required DateTime now,
}) {
  MatchQuiet? live(String key) {
    final MatchQuiet? quiet = state.quiets[key];
    return quiet == null || matchQuietIsOver(quiet, now) ? null : quiet;
  }

  return live(matchQuietChannelKey(channelId)) ??
      (parentChannelId == null
          ? null
          : live(matchQuietChannelKey(parentChannelId))) ??
      (guildId == null ? null : live(matchQuietGuildKey(guildId)));
}

/// Whether a quiet of [kind] holds this message back.
///
/// The channel the player is looking at and calls are never held. A DM is
/// held whole: every message in it is for the player, so a mention or a
/// reply says nothing more. Elsewhere a mention of the player gets through
/// while [letMentionsThrough] is on; [mentionsMe] is the triage's own
/// answer, so a highlight word counts and @everyone does not.
bool matchQuietHolds({
  required MatchQuietKind kind,
  required PartyUrgency urgency,
  required bool mentionsMe,
  required bool letMentionsThrough,
}) {
  if (urgency == PartyUrgency.ambient || urgency == PartyUrgency.ring) {
    return false;
  }
  return switch (kind) {
    MatchQuietKind.dm => true,
    MatchQuietKind.channel ||
    MatchQuietKind.guild ||
    MatchQuietKind.groupDm => !(mentionsMe && letMentionsThrough),
  };
}
