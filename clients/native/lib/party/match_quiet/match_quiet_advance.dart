import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';

/// Longest wait between two checks of a timed quiet, so a changed clock or a
/// PC that slept is noticed.
const Duration kMatchQuietLongestWait = Duration(minutes: 5);

/// Moves [state] on to [now] with one look at the game, and returns the
/// quiets that ended. A null [reading] (the look failed, or none was needed)
/// only lets quiets past their latest end go.
({MatchQuietState state, List<EndedMatchQuiet> ended}) advanceMatchQuiet(
  MatchQuietState state,
  GameReading? reading,
  DateTime now,
) {
  final List<EndedMatchQuiet> ended = <EndedMatchQuiet>[];
  final Map<String, MatchQuiet> quiets = <String, MatchQuiet>{};
  for (final MapEntry<String, MatchQuiet> entry in state.quiets.entries) {
    final MatchQuiet quiet = entry.value;
    if (!matchQuietIsOver(quiet, now)) {
      quiets[entry.key] = quiet;
      continue;
    }
    // A clock set back ends it as "time is up": six hours did not pass.
    final bool reachedEnd = !now.isBefore(quiet.endsAt);
    ended.add(
      EndedMatchQuiet(
        quiet,
        reachedEnd && quiet.waitsForGameEnd
            ? MatchQuietEndReason.safetyMax
            : MatchQuietEndReason.timeUp,
      ),
    );
  }
  final MatchQuietState current = state.withQuiets(quiets);
  if (!current.waitsForGameEnd || reading == null) {
    return (state: current, ended: ended);
  }

  final List<WatchedGame> games = _watch(current.games, reading, now);
  DateTime? goneSince = current.goneSince;
  bool gameEnded = false;
  if (games.isNotEmpty) {
    goneSince = null;
  } else if (quiets.values.any((MatchQuiet q) => q.gameSeen)) {
    goneSince ??= now;
    gameEnded = now.difference(goneSince) >= kMatchQuietGoneDelay;
    if (gameEnded) {
      goneSince = null;
    }
  } else {
    goneSince = null;
  }

  final Map<String, MatchQuiet> left = <String, MatchQuiet>{};
  for (final MapEntry<String, MatchQuiet> entry in quiets.entries) {
    MatchQuiet quiet = entry.value;
    if (quiet.waitsForGameEnd) {
      if (games.isNotEmpty && !quiet.gameSeen) {
        quiet = quiet.copyWith(gameSeen: true);
      }
      if (gameEnded && quiet.gameSeen) {
        ended.add(EndedMatchQuiet(quiet, MatchQuietEndReason.gameEnded));
        continue;
      }
      if (!quiet.gameSeen &&
          now.difference(quiet.startedAt) >= kMatchQuietStartWithin) {
        ended.add(EndedMatchQuiet(quiet, MatchQuietEndReason.noGameSeen));
        continue;
      }
    }
    left[entry.key] = quiet;
  }
  return (
    state: MatchQuietState(
      games: List<WatchedGame>.unmodifiable(games),
      goneSince: goneSince,
    ).withQuiets(left),
    ended: ended,
  );
}

bool _samePath(String? a, String? b) => a?.toLowerCase() == b?.toLowerCase();

/// [games] without the closed ones and with the one in front.
List<WatchedGame> _watch(
  List<WatchedGame> games,
  GameReading reading,
  DateTime now,
) {
  final List<WatchedGame> watched = <WatchedGame>[
    for (final WatchedGame game in games)
      if (game.exePath != null
          ? reading.running.contains(game.pid)
          : now.difference(game.lastInFront) <= kMatchQuietUnidentifiedGone)
        game,
  ];
  final ({int pid, String? exePath})? inFront = reading.inFront;
  if (inFront == null) {
    return watched;
  }
  final int at = watched.indexWhere((WatchedGame g) => g.pid == inFront.pid);
  String? path = inFront.exePath;
  if (at >= 0) {
    final WatchedGame known = watched.removeAt(at);
    // Still running, only not readable this time: keep who it is.
    if (path == null || _samePath(path, known.exePath)) {
      path = known.exePath;
    }
  }
  watched.add(WatchedGame(pid: inFront.pid, exePath: path, lastInFront: now));
  while (watched.length > kMatchQuietMaxGames) {
    // The one in front was added last, so on a tie another one goes.
    int oldest = 0;
    for (int i = 1; i < watched.length; i++) {
      if (watched[i].lastInFront.isBefore(watched[oldest].lastInFront)) {
        oldest = i;
      }
    }
    watched.removeAt(oldest);
  }
  return watched;
}

/// When to look again: soon while a quiet waits for the game to close,
/// otherwise when the next one ends (or within [kMatchQuietLongestWait]).
/// Null when nothing is quiet.
DateTime? matchQuietNextWake(MatchQuietState state, DateTime now) {
  if (state.isEmpty) {
    return null;
  }
  final DateTime latest = now.add(
    state.waitsForGameEnd ? kMatchQuietPoll : kMatchQuietLongestWait,
  );
  final DateTime ends = matchQuietNearestEnd(state)!;
  return ends.isBefore(latest) ? ends : latest;
}

/// The earliest [MatchQuiet.endsAt], or null when nothing is quiet.
DateTime? matchQuietNearestEnd(MatchQuietState state) {
  DateTime? nearest;
  for (final MatchQuiet quiet in state.quiets.values) {
    if (nearest == null || quiet.endsAt.isBefore(nearest)) {
      nearest = quiet.endsAt;
    }
  }
  return nearest;
}
