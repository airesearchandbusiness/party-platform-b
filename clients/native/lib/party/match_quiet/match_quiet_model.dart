import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart'
    show cleanAppName;

/// At most this many places are quiet at once.
const int kMatchQuietMaxTargets = 25;

/// Longest a quiet that waits for the game to close may last. It ends on its
/// own after this even when the game still runs, so a place can never stay
/// quiet because a game was left open.
const Duration kMatchQuietSafetyMax = Duration(hours: 6);

/// How long a quiet waits to see a game before it gives up.
const Duration kMatchQuietStartWithin = Duration(minutes: 30);

/// How long the last game must be gone before its quiets end. A crash or a
/// restart (a patch, a changed graphics setting, a launcher that hands over
/// to the game) closes the process too and must not end them.
const Duration kMatchQuietGoneDelay = Duration(seconds: 90);

/// How long after it was last in front an app that could not be identified
/// counts as closed. Party cannot ask whether it still runs.
const Duration kMatchQuietUnidentifiedGone = Duration(minutes: 5);

/// At most this many games are watched.
const int kMatchQuietMaxGames = 4;

/// How often the game is looked for while a quiet waits for it to close.
const Duration kMatchQuietPoll = Duration(seconds: 10);

/// The lengths of time on offer. Each must be a case of `muteDurationLabel`,
/// which throws for any other value.
const List<int> kMatchQuietDurationsSeconds = <int>[3600, 10800];

/// Longest name kept for a quieted place, in UTF-16 units.
const int kMatchQuietNameMaxLength = 64;

/// What kind of place is quiet.
enum MatchQuietKind { channel, guild, dm, groupDm }

/// [raw] without control characters, at most [max] units long, never cut
/// between the two halves of a surrogate pair.
String cleanMatchQuietName(String raw, {int max = kMatchQuietNameMaxLength}) {
  final String name = cleanAppName(raw);
  if (name.length <= max) {
    return name;
  }
  final int last = name.codeUnitAt(max - 1);
  final bool splitsPair = last >= 0xD800 && last <= 0xDBFF;
  return name.substring(0, splitsPair ? max - 1 : max).trimRight();
}

/// One place that can be quiet: a server channel, a whole server, a DM or a
/// group DM.
@immutable
class MatchQuietTarget {
  const MatchQuietTarget({
    required this.kind,
    required this.id,
    required this.name,
    this.guildId,
  });

  /// A target whose name comes from another person: it is cleaned and cut.
  factory MatchQuietTarget.named({
    required MatchQuietKind kind,
    required String id,
    required String name,
    String? guildId,
  }) => MatchQuietTarget(
    kind: kind,
    id: id,
    name: cleanMatchQuietName(name),
    guildId: guildId,
  );

  final MatchQuietKind kind;
  final String id;

  /// The server of a [MatchQuietKind.channel].
  final String? guildId;

  /// The name when the player quieted it. May be empty; the text layer then
  /// says something generic.
  final String name;

  String get key => kind == MatchQuietKind.guild
      ? matchQuietGuildKey(id)
      : matchQuietChannelKey(id);

  @override
  bool operator ==(Object other) =>
      other is MatchQuietTarget &&
      other.kind == kind &&
      other.id == id &&
      other.guildId == guildId &&
      other.name == name;

  @override
  int get hashCode => Object.hash(kind, id, guildId, name);

  // Without the name: this may reach a log.
  @override
  String toString() => 'MatchQuietTarget(${kind.name}, $id)';
}

/// The key of a quieted server.
String matchQuietGuildKey(String guildId) => 'g:$guildId';

/// The key of a quieted channel, DM or group DM.
String matchQuietChannelKey(String channelId) => 'c:$channelId';

/// What ends a quiet.
@immutable
sealed class MatchQuietUntil {
  const MatchQuietUntil();
}

/// It ends when the player's game closes.
final class UntilGameEnds extends MatchQuietUntil {
  const UntilGameEnds();

  @override
  bool operator ==(Object other) => other is UntilGameEnds;

  @override
  int get hashCode => (UntilGameEnds).hashCode;
}

/// It ends at [MatchQuiet.endsAt].
final class UntilTime extends MatchQuietUntil {
  const UntilTime();

  @override
  bool operator ==(Object other) => other is UntilTime;

  @override
  int get hashCode => (UntilTime).hashCode;
}

/// What a quiet held back so far.
@immutable
class MatchQuietHeld {
  const MatchQuietHeld({this.messages = 0, this.mentions = 0, this.firstPath});

  static const MatchQuietHeld none = MatchQuietHeld();

  /// Every held message, mentions included.
  final int messages;

  /// How many of [messages] mentioned the player. Not counted in a DM.
  final int mentions;

  /// The route of the first held message.
  final String? firstPath;

  MatchQuietHeld plus(MatchQuietHeld later) => MatchQuietHeld(
    messages: messages + later.messages,
    mentions: mentions + later.mentions,
    firstPath: firstPath ?? later.firstPath,
  );

  @override
  bool operator ==(Object other) =>
      other is MatchQuietHeld &&
      other.messages == messages &&
      other.mentions == mentions &&
      other.firstPath == firstPath;

  @override
  int get hashCode => Object.hash(messages, mentions, firstPath);

  @override
  String toString() =>
      'MatchQuietHeld(messages: $messages, mentions: $mentions, '
      'first: $firstPath)';
}

/// The part of a [MatchQuiet] the reason line is written from. It does not
/// change when a message is held.
typedef MatchQuietTiming = ({
  MatchQuietUntil until,
  DateTime startedAt,
  DateTime endsAt,
  bool gameSeen,
});

/// One quiet place.
@immutable
class MatchQuiet {
  const MatchQuiet({
    required this.target,
    required this.until,
    required this.startedAt,
    required this.endsAt,
    this.gameSeen = false,
    this.held = MatchQuietHeld.none,
  });

  final MatchQuietTarget target;
  final MatchQuietUntil until;
  final DateTime startedAt;

  /// When it ends at the latest. For [UntilGameEnds] this is
  /// [kMatchQuietSafetyMax] after [startedAt].
  final DateTime endsAt;

  /// Whether a game was seen while this quiet was on.
  final bool gameSeen;

  final MatchQuietHeld held;

  bool get waitsForGameEnd => until is UntilGameEnds;

  MatchQuietTiming get timing =>
      (until: until, startedAt: startedAt, endsAt: endsAt, gameSeen: gameSeen);

  MatchQuiet copyWith({bool? gameSeen, MatchQuietHeld? held}) => MatchQuiet(
    target: target,
    until: until,
    startedAt: startedAt,
    endsAt: endsAt,
    gameSeen: gameSeen ?? this.gameSeen,
    held: held ?? this.held,
  );

  @override
  bool operator ==(Object other) =>
      other is MatchQuiet &&
      other.target == target &&
      other.until == until &&
      other.startedAt == startedAt &&
      other.endsAt == endsAt &&
      other.gameSeen == gameSeen &&
      other.held == held;

  @override
  int get hashCode =>
      Object.hash(target, until, startedAt, endsAt, gameSeen, held);

  @override
  String toString() =>
      'MatchQuiet($target, ${waitsForGameEnd ? 'game' : 'time'}, '
      '$startedAt to $endsAt, seen: $gameSeen, $held)';
}

/// A game seen in front while a quiet waited for it to close.
@immutable
class WatchedGame {
  const WatchedGame({
    required this.pid,
    required this.lastInFront,
    this.exePath,
  });

  final int pid;

  /// Null when the process could not be identified.
  final String? exePath;

  final DateTime lastInFront;

  @override
  bool operator ==(Object other) =>
      other is WatchedGame &&
      other.pid == pid &&
      other.exePath == exePath &&
      other.lastInFront == lastInFront;

  @override
  int get hashCode => Object.hash(pid, exePath, lastInFront);

  // Without the path: it names the game, and this may reach a log.
  @override
  String toString() =>
      'WatchedGame($pid, identified: ${exePath != null}, $lastInFront)';
}

/// Everything that is quiet, and the games it waits for.
@immutable
class MatchQuietState {
  const MatchQuietState({
    this.quiets = const <String, MatchQuiet>{},
    this.games = const <WatchedGame>[],
    this.goneSince,
  });

  static const MatchQuietState empty = MatchQuietState();

  /// By [MatchQuietTarget.key], in the order they were added.
  final Map<String, MatchQuiet> quiets;

  final List<WatchedGame> games;

  /// When the last watched game was found to be gone.
  final DateTime? goneSince;

  bool get isEmpty => quiets.isEmpty;

  /// Whether any quiet waits for the game to close.
  bool get waitsForGameEnd =>
      quiets.values.any((MatchQuiet q) => q.waitsForGameEnd);

  /// Whether the community that [target] belongs to is quiet itself, so
  /// [target] gives no alert even without a quiet of its own.
  bool communityQuiet(MatchQuietTarget target) {
    final String? guildId = target.guildId;
    return guildId != null && quiets.containsKey(matchQuietGuildKey(guildId));
  }

  /// Whether [quiet] is about to end because its game closed.
  bool gameClosedFor(MatchQuiet quiet) =>
      goneSince != null && quiet.waitsForGameEnd && quiet.gameSeen;

  /// This state with other [quiets]. Forgets the games once no quiet waits
  /// for one, so an old game cannot end or start a later quiet.
  MatchQuietState withQuiets(Map<String, MatchQuiet> quiets) {
    final bool waits = quiets.values.any((MatchQuiet q) => q.waitsForGameEnd);
    return MatchQuietState(
      quiets: Map<String, MatchQuiet>.unmodifiable(quiets),
      games: waits ? games : const <WatchedGame>[],
      goneSince: waits ? goneSince : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is MatchQuietState &&
      mapEquals(other.quiets, quiets) &&
      listEquals(other.games, games) &&
      other.goneSince == goneSince;

  @override
  int get hashCode => Object.hash(
    Object.hashAllUnordered(quiets.values),
    Object.hashAll(games),
    goneSince,
  );

  @override
  String toString() =>
      'MatchQuietState(${quiets.values.toList()}, games: $games, '
      'gone: $goneSince)';
}

/// One look at the game: the app in front when it is a full-screen game, and
/// the pids of the already watched, identified games that still run.
typedef GameReading = ({
  ({int pid, String? exePath})? inFront,
  Set<int> running,
});

/// Why a quiet ended by itself.
enum MatchQuietEndReason {
  /// The game closed.
  gameEnded,

  /// No game was seen within [kMatchQuietStartWithin].
  noGameSeen,

  /// It reached [kMatchQuietSafetyMax].
  safetyMax,

  /// The chosen time ran out, or the clock was set back.
  timeUp,
}

/// A quiet that ended by itself.
@immutable
class EndedMatchQuiet {
  const EndedMatchQuiet(this.quiet, this.reason);

  final MatchQuiet quiet;
  final MatchQuietEndReason reason;

  @override
  bool operator ==(Object other) =>
      other is EndedMatchQuiet &&
      other.quiet == quiet &&
      other.reason == reason;

  @override
  int get hashCode => Object.hash(quiet, reason);

  @override
  String toString() => 'EndedMatchQuiet(${reason.name}, $quiet)';
}
