import 'package:flutter/foundation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

/// Longest name on the bar and in a line with two names, so the words that
/// say what is going on stay visible.
const int kMatchQuietShortName = 24;

/// How times are written for this player.
typedef MatchQuietClockStyle = ({String locale, bool use12Hour});

/// How a quieted place is called: "#general" for a channel, its name for
/// the rest. With [max] a longer name ends in "…".
String matchQuietName(
  FluxerLocalizations l10n,
  MatchQuietTarget target, {
  int? max,
}) {
  if (target.name.isEmpty) {
    return l10n.partyMatchQuietUnnamed;
  }
  final String name = max == null || target.name.length <= max
      ? target.name
      : '${cleanMatchQuietName(target.name, max: max - 1)}…';
  return target.kind == MatchQuietKind.channel ? '#$name' : name;
}

/// What kind of place it is, in a word.
String matchQuietKindText(FluxerLocalizations l10n, MatchQuietKind kind) =>
    switch (kind) {
      MatchQuietKind.channel => l10n.partyMatchQuietKindChannel,
      MatchQuietKind.guild => l10n.partyMatchQuietKindCommunity,
      MatchQuietKind.dm => l10n.partyMatchQuietKindDm,
      MatchQuietKind.groupDm => l10n.partyMatchQuietKindGroupDm,
    };

/// [time] as the player's clock shows it.
String matchQuietTime(DateTime time, MatchQuietClockStyle clock) {
  final DateTime local = time.toLocal();
  try {
    return formatUserTime(local, clock.locale, use12Hour: clock.use12Hour);
  } on Object catch (error) {
    // Date formatting for this language is not loaded.
    debugPrint('Party: formatting a quiet time failed: ${error.runtimeType}');
    String two(int value) => value.toString().padLeft(2, '0');
    return '${two(local.hour)}:${two(local.minute)}';
  }
}

/// What ends a quiet, and when at the latest. [gameClosed] is
/// [MatchQuietState.gameClosedFor]: the player has stopped, and the place
/// alerts again after [kMatchQuietGoneDelay].
String matchQuietReason(
  FluxerLocalizations l10n,
  MatchQuietTiming timing,
  MatchQuietClockStyle clock, {
  required DateTime now,
  required bool gameClosed,
}) {
  if (timing.until is UntilTime) {
    return l10n.partyMatchQuietReasonTime(matchQuietTime(timing.endsAt, clock));
  }
  if (gameClosed) {
    return l10n.partyMatchQuietReasonGameClosed;
  }
  final DateTime startBy = timing.startedAt.add(kMatchQuietStartWithin);
  // Party stops waiting at startBy, unless it cannot look for a game just
  // then; a time already past would be wrong.
  return !timing.gameSeen && now.isBefore(startBy)
      ? l10n.partyMatchQuietReasonWaiting(matchQuietTime(startBy, clock))
      : l10n.partyMatchQuietReasonGame(matchQuietTime(timing.endsAt, clock));
}

/// "14 messages, 1 mention", or null when nothing was held.
String? matchQuietArrived(FluxerLocalizations l10n, MatchQuietHeld held) {
  if (held.messages == 0) {
    return null;
  }
  final String messages = l10n.partyMatchQuietMessages(held.messages);
  return held.mentions == 0
      ? messages
      : l10n.partyMatchQuietArrivedBoth(
          messages,
          l10n.partyMatchQuietMentions(held.mentions),
        );
}

/// The line in the user area. [target] and [timing] are those of the only
/// quiet place, and [gameClosed] is [MatchQuietState.gameClosedFor] of it;
/// without them, or while [hideNames] is on, it is a count.
String matchQuietBarText(
  FluxerLocalizations l10n, {
  required int count,
  required MatchQuietTarget? target,
  required MatchQuietTiming? timing,
  required bool gameClosed,
  required bool hideNames,
  required MatchQuietClockStyle clock,
  int? maxName,
}) {
  if (count != 1 || target == null || timing == null || hideNames) {
    return l10n.partyMatchQuietBarCount(count);
  }
  final String name = matchQuietName(l10n, target, max: maxName);
  if (timing.until is UntilTime) {
    return l10n.partyMatchQuietBarTime(
      name,
      matchQuietTime(timing.endsAt, clock),
    );
  }
  if (gameClosed) {
    return l10n.partyMatchQuietBarGameClosed(name);
  }
  return timing.gameSeen
      ? l10n.partyMatchQuietBarGame(name)
      : l10n.partyMatchQuietBarWaiting(name);
}

/// The line shown right after the player quieted [quiet].
String matchQuietStartedText(
  FluxerLocalizations l10n,
  MatchQuiet quiet, {
  required bool hideNames,
  required bool letMentionsThrough,
  required MatchQuietClockStyle clock,
}) {
  final String time = matchQuietTime(quiet.endsAt, clock);
  final String name = matchQuietName(l10n, quiet.target);
  final String what = switch ((quiet.waitsForGameEnd, hideNames)) {
    (true, false) => l10n.partyMatchQuietStartedGame(name),
    (true, true) => l10n.partyMatchQuietStartedGameNoName,
    (false, false) => l10n.partyMatchQuietStartedTime(name, time),
    (false, true) => l10n.partyMatchQuietStartedTimeNoName(time),
  };
  return letMentionsThrough && quiet.target.kind != MatchQuietKind.dm
      ? l10n.partyMatchQuietTwoSentences(
          what,
          l10n.partyMatchQuietMentionsThrough,
        )
      : what;
}

/// What to say about quiets that ended by themselves.
@immutable
class MatchQuietEndNotice {
  const MatchQuietEndNotice({
    required this.spoken,
    required this.firstPath,
    this.stillQuiet = const <EndedMatchQuiet>[],
  });

  /// The quiets worth a word.
  final List<EndedMatchQuiet> spoken;

  /// Those of [spoken] that give no alert yet all the same: the community
  /// is quiet, or the player quieted the place again.
  final List<EndedMatchQuiet> stillQuiet;

  /// The first held message, to open it; null when more than one place
  /// ended, since one button cannot lead to all of them.
  final String? firstPath;
}

/// Whether [ended] deserves a line. A quiet that ended as the player asked
/// is mentioned only when it held something. One that gave up waiting for a
/// game, or reached its limit, is too: the player did not expect that. Not
/// when the place is quiet all the same in [state], what is quiet by now:
/// then nothing changed for the player.
MatchQuietEndNotice? matchQuietEndNotice(
  List<EndedMatchQuiet> ended, {
  required MatchQuietState state,
}) {
  bool isStillQuiet(EndedMatchQuiet e) =>
      state.quiets.containsKey(e.quiet.target.key) ||
      state.communityQuiet(e.quiet.target);
  final List<EndedMatchQuiet> spoken = <EndedMatchQuiet>[
    for (final EndedMatchQuiet e in ended)
      if (e.quiet.held.messages > 0 ||
          (_isUnexpected(e.reason) && !isStillQuiet(e)))
        e,
  ];
  if (spoken.isEmpty) {
    return null;
  }
  return MatchQuietEndNotice(
    spoken: List<EndedMatchQuiet>.unmodifiable(spoken),
    stillQuiet: List<EndedMatchQuiet>.unmodifiable(spoken.where(isStillQuiet)),
    firstPath: spoken.length == 1 ? spoken.single.quiet.held.firstPath : null,
  );
}

bool _isUnexpected(MatchQuietEndReason reason) => switch (reason) {
  MatchQuietEndReason.noGameSeen || MatchQuietEndReason.safetyMax => true,
  MatchQuietEndReason.gameEnded || MatchQuietEndReason.timeUp => false,
};

/// Up to two names, then how many others: "#general, Bob and 2 others".
/// Without names: "one chat" or "3 chats".
String _names(
  FluxerLocalizations l10n,
  List<EndedMatchQuiet> ended, {
  required bool hideNames,
  bool startsSentence = false,
}) {
  if (hideNames) {
    if (ended.length == 1) {
      return startsSentence
          ? l10n.partyMatchQuietOneChatStart
          : l10n.partyMatchQuietOneChat;
    }
    return startsSentence
        ? l10n.partyMatchQuietSomeChatsStart(ended.length)
        : l10n.partyMatchQuietSomeChats(ended.length);
  }
  final int? max = ended.length == 1 ? null : kMatchQuietShortName;
  String name(int at) => matchQuietName(l10n, ended[at].quiet.target, max: max);
  return switch (ended.length) {
    1 => name(0),
    2 => l10n.partyMatchQuietNamesTwo(name(0), name(1)),
    final int count => l10n.partyMatchQuietNamesMore(
      name(0),
      name(1),
      count - 2,
    ),
  };
}

/// The line for [notice]: why anything ended that the player did not expect,
/// what is quiet all the same, and what arrived meanwhile. The counts say
/// what arrived, not what is still unread.
String matchQuietEndText(
  FluxerLocalizations l10n,
  MatchQuietEndNotice notice, {
  required bool hideNames,
}) {
  List<EndedMatchQuiet> of(MatchQuietEndReason reason) => <EndedMatchQuiet>[
    for (final EndedMatchQuiet e in notice.spoken)
      // "Alerts again" would be wrong for one that is quiet all the same.
      if (e.reason == reason && !notice.stillQuiet.contains(e)) e,
  ];
  final List<EndedMatchQuiet> noGame = of(MatchQuietEndReason.noGameSeen);
  final List<EndedMatchQuiet> atLimit = of(MatchQuietEndReason.safetyMax);
  final List<EndedMatchQuiet> still = notice.stillQuiet;
  final List<EndedMatchQuiet> holders = <EndedMatchQuiet>[
    for (final EndedMatchQuiet e in notice.spoken)
      if (e.quiet.held.messages > 0) e,
  ];
  final String? arrived = matchQuietArrived(
    l10n,
    holders.fold(
      MatchQuietHeld.none,
      (MatchQuietHeld sum, EndedMatchQuiet e) => sum.plus(e.quiet.held),
    ),
  );
  final List<String> sentences = <String>[
    if (noGame.isNotEmpty)
      l10n.partyMatchQuietNoGameSeen(
        noGame.length,
        _names(l10n, noGame, hideNames: hideNames),
      ),
    if (atLimit.isNotEmpty)
      l10n.partyMatchQuietSafetyMax(
        atLimit.length,
        _names(l10n, atLimit, hideNames: hideNames, startsSentence: true),
        kMatchQuietSafetyMax.inHours,
      ),
    if (still.isNotEmpty)
      l10n.partyMatchQuietStillQuiet(
        still.length,
        _names(l10n, still, hideNames: hideNames, startsSentence: true),
      ),
  ];
  if (arrived != null) {
    // Without names only when the sentences before are about every place that
    // held something; else its messages would seem to be from another one.
    final bool named = holders.every(
      (EndedMatchQuiet e) =>
          noGame.contains(e) || atLimit.contains(e) || still.contains(e),
    );
    sentences.add(
      !named
          ? l10n.partyMatchQuietWhileQuiet(
              holders.length,
              _names(l10n, holders, hideNames: hideNames),
              arrived,
            )
          : l10n.partyMatchQuietArrivedMeanwhile(arrived),
    );
  }
  return sentences.reduce(l10n.partyMatchQuietTwoSentences);
}
