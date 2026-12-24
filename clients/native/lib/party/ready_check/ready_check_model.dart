import 'package:flutter/foundation.dart';

/// How long a ready check waits for answers.
const Duration kReadyCheckTimeout = Duration(minutes: 2);

/// How long the player waits before starting another check in the same call.
const Duration kReadyCheckStartCooldown = Duration(seconds: 30);

/// How long after one check from an author another one from them is ignored.
/// Shorter than [kReadyCheckStartCooldown]: otherwise a legitimate second
/// check would show for the leader and for nobody else.
const Duration kReadyCheckAuthorSurfaceCooldown = Duration(seconds: 20);

/// How long Hide on someone else's running check ignores that author.
const Duration kReadyCheckHideAuthorFor = Duration(minutes: 10);

/// How long a finished check stays on screen when everyone is ready.
const Duration kReadyCheckAllReadyLinger = Duration(seconds: 8);

/// How long a finished check stays on screen when someone is not ready or
/// did not answer: the leader needs time to read who.
const Duration kReadyCheckResultLinger = Duration(seconds: 20);

/// Most people whose answers are remembered for one check.
const int kReadyCheckMaxVoters = 200;

/// The call a ready check belongs to. The call's text chat has the same
/// channel id.
@immutable
class ReadyCheckCall {
  const ReadyCheckCall({
    required this.accountId,
    required this.channelId,
    String? guildId,
  }) : guildId = guildId == '' ? null : guildId;

  final String accountId;

  /// Null in a direct or group call.
  final String? guildId;
  final String channelId;

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckCall &&
      other.accountId == accountId &&
      other.guildId == guildId &&
      other.channelId == channelId;

  @override
  int get hashCode => Object.hash(accountId, guildId, channelId);
}

enum ReadyAnswer {
  ready,
  notReady;

  ReadyAnswer get opposite => switch (this) {
    ReadyAnswer.ready => ReadyAnswer.notReady,
    ReadyAnswer.notReady => ReadyAnswer.ready,
  };
}

/// The reactions one person holds, and which one counts.
@immutable
class ReadyCheckVote {
  const ReadyCheckVote({
    this.ready = false,
    this.notReady = false,
    this.latest,
  });

  final bool ready;
  final bool notReady;

  /// The newest reaction still held, null when none is.
  final ReadyAnswer? latest;

  bool holds(ReadyAnswer answer) => switch (answer) {
    ReadyAnswer.ready => ready,
    ReadyAnswer.notReady => notReady,
  };

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckVote &&
      other.ready == ready &&
      other.notReady == notReady &&
      other.latest == latest;

  @override
  int get hashCode => Object.hash(ready, notReady, latest);
}

/// Everyone's reactions on one check. People without one are not listed.
@immutable
class ReadyCheckVotes {
  const ReadyCheckVotes([this.byUser = const <String, ReadyCheckVote>{}]);

  final Map<String, ReadyCheckVote> byUser;

  ReadyCheckVote of(String userId) => byUser[userId] ?? const ReadyCheckVote();

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckVotes && mapEquals(other.byUser, byUser);

  @override
  int get hashCode => Object.hashAllUnordered(<Object>[
    for (final MapEntry<String, ReadyCheckVote> e in byUser.entries)
      Object.hash(e.key, e.value),
  ]);
}

enum ReadyCheckPhase {
  live,

  /// Everyone in the call answered.
  complete,

  /// [kReadyCheckTimeout] passed first.
  timedOut,
}

/// One ready check: a message in the call's chat and the answers on it.
@immutable
class ReadyCheck {
  const ReadyCheck({
    required this.call,
    required this.messageId,
    required this.initiatorId,
    required this.startedByThisDevice,
    required this.startedAt,
    this.votes = const ReadyCheckVotes(),
    this.phase = ReadyCheckPhase.live,
    this.endedAt,
    this.closedRoster,
  });

  final ReadyCheckCall call;
  final String messageId;
  final String initiatorId;
  final bool startedByThisDevice;
  final DateTime startedAt;
  final ReadyCheckVotes votes;
  final ReadyCheckPhase phase;
  final DateTime? endedAt;

  /// Who was in the call when the check finished. The result on screen is
  /// about them, so people joining or leaving afterwards do not change it.
  final List<String>? closedRoster;

  bool get isLive => phase == ReadyCheckPhase.live;

  ReadyCheck withVotes(ReadyCheckVotes votes) => ReadyCheck(
    call: call,
    messageId: messageId,
    initiatorId: initiatorId,
    startedByThisDevice: startedByThisDevice,
    startedAt: startedAt,
    votes: votes,
    phase: phase,
    endedAt: endedAt,
    closedRoster: closedRoster,
  );

  ReadyCheck finished({
    required ReadyCheckPhase phase,
    required DateTime at,
    required List<String> roster,
  }) => ReadyCheck(
    call: call,
    messageId: messageId,
    initiatorId: initiatorId,
    startedByThisDevice: startedByThisDevice,
    startedAt: startedAt,
    votes: votes,
    phase: phase,
    endedAt: at,
    closedRoster: roster,
  );

  @override
  bool operator ==(Object other) =>
      other is ReadyCheck &&
      other.call == call &&
      other.messageId == messageId &&
      other.initiatorId == initiatorId &&
      other.startedByThisDevice == startedByThisDevice &&
      other.startedAt == startedAt &&
      other.votes == votes &&
      other.phase == phase &&
      other.endedAt == endedAt &&
      listEquals(other.closedRoster, closedRoster);

  @override
  int get hashCode => Object.hash(
    call,
    messageId,
    initiatorId,
    startedByThisDevice,
    startedAt,
    votes,
    phase,
    endedAt,
    closedRoster == null ? null : Object.hashAll(closedRoster!),
  );
}

@immutable
class ReadyCheckState {
  const ReadyCheckState({
    this.starting = false,
    this.check,
    this.sendingAnswer,
  });

  /// This device is posting a check and adding its reactions.
  final bool starting;

  /// The check on screen: running, or finished and about to go.
  final ReadyCheck? check;

  /// The answer on its way to the server. The tally counts it only once the
  /// server has it.
  final ReadyAnswer? sendingAnswer;

  bool get hasLiveCheck => check?.isLive ?? false;

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckState &&
      other.starting == starting &&
      other.check == check &&
      other.sendingAnswer == sendingAnswer;

  @override
  int get hashCode => Object.hash(starting, check, sendingAnswer);
}

/// Who answered what, as user ids in the order of the call.
@immutable
class ReadyCheckTally {
  const ReadyCheckTally({
    required this.ready,
    required this.notReady,
    required this.waiting,
  });

  final List<String> ready;
  final List<String> notReady;
  final List<String> waiting;

  int get total => ready.length + notReady.length + waiting.length;

  /// Everyone is ready, and that is more than the leader alone.
  bool get everyoneReady => total > 1 && ready.length == total;

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckTally &&
      listEquals(other.ready, ready) &&
      listEquals(other.notReady, notReady) &&
      listEquals(other.waiting, waiting);

  @override
  int get hashCode => Object.hash(
    Object.hashAll(ready),
    Object.hashAll(notReady),
    Object.hashAll(waiting),
  );
}

/// A person in the call. [name] is null until their profile has loaded.
@immutable
class ReadyCheckPerson {
  const ReadyCheckPerson({required this.id, this.name});

  final String id;
  final String? name;

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckPerson && other.id == id && other.name == name;

  @override
  int get hashCode => Object.hash(id, name);
}

/// The people in the call, each once, without bots.
@immutable
class ReadyCheckRoster {
  const ReadyCheckRoster([this.people = const <ReadyCheckPerson>[]]);

  final List<ReadyCheckPerson> people;

  List<String> get ids => <String>[
    for (final ReadyCheckPerson person in people) person.id,
  ];

  bool contains(String userId) =>
      people.any((ReadyCheckPerson person) => person.id == userId);

  String? nameOf(String userId) {
    for (final ReadyCheckPerson person in people) {
      if (person.id == userId) {
        return person.name;
      }
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckRoster && listEquals(other.people, people);

  @override
  int get hashCode => Object.hashAll(people);
}
