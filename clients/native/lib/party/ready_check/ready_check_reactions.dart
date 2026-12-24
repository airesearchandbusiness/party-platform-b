// Turns reaction events into answers. Pure: no providers, no clock.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_dart/gateway.dart';

/// One change to the answers on a check.
@immutable
sealed class ReadyCheckDelta {
  const ReadyCheckDelta();
}

final class ReadyCheckAdd extends ReadyCheckDelta {
  const ReadyCheckAdd(this.userId, this.answer);

  final String userId;
  final ReadyAnswer answer;

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckAdd &&
      other.userId == userId &&
      other.answer == answer;

  @override
  int get hashCode => Object.hash(ReadyCheckAdd, userId, answer);

  @override
  String toString() => 'Add(${answer.name})';
}

final class ReadyCheckRemove extends ReadyCheckDelta {
  const ReadyCheckRemove(this.userId, this.answer);

  final String userId;
  final ReadyAnswer answer;

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckRemove &&
      other.userId == userId &&
      other.answer == answer;

  @override
  int get hashCode => Object.hash(ReadyCheckRemove, userId, answer);

  @override
  String toString() => 'Remove(${answer.name})';
}

/// A moderator removed one of the two reactions from everybody.
final class ReadyCheckClearAnswer extends ReadyCheckDelta {
  const ReadyCheckClearAnswer(this.answer);

  final ReadyAnswer answer;

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckClearAnswer && other.answer == answer;

  @override
  int get hashCode => Object.hash(ReadyCheckClearAnswer, answer);
}

/// A moderator removed every reaction.
final class ReadyCheckClearAll extends ReadyCheckDelta {
  const ReadyCheckClearAll();

  @override
  bool operator ==(Object other) => other is ReadyCheckClearAll;

  @override
  int get hashCode => (ReadyCheckClearAll).hashCode;
}

ReadyAnswer? _answerOf({required String? name, required String? id}) {
  if (id != null) {
    // A custom emoji may carry any name, also one that looks like ours.
    return null;
  }
  return switch (name) {
    kReadyEmoji => ReadyAnswer.ready,
    kNotReadyEmoji => ReadyAnswer.notReady,
    _ => null,
  };
}

ReadyAnswer? _answerOfEmoji(ReactionEmoji emoji) =>
    _answerOf(name: emoji.name, id: emoji.id);

/// What [event] changes on the check [messageId] in [channelId]; empty for
/// everything else. Never throws, also not for malformed grouped entries.
List<ReadyCheckDelta> readyCheckDeltas(
  GatewayEvent event, {
  required String channelId,
  required String messageId,
}) {
  bool here(String channel, String message) =>
      channel == channelId && message == messageId;
  switch (event) {
    case MessageReactionAddEvent()
        when here(event.channelId, event.messageId) && event.userId.isNotEmpty:
      final ReadyAnswer? answer = _answerOfEmoji(event.emoji);
      return <ReadyCheckDelta>[
        if (answer != null) ReadyCheckAdd(event.userId, answer),
      ];
    case MessageReactionRemoveEvent()
        when here(event.channelId, event.messageId) && event.userId.isNotEmpty:
      final ReadyAnswer? answer = _answerOfEmoji(event.emoji);
      return <ReadyCheckDelta>[
        if (answer != null) ReadyCheckRemove(event.userId, answer),
      ];
    case MessageReactionAddManyEvent()
        when here(event.channelId, event.messageId):
      return _addManyDeltas(event.reactions);
    case MessageReactionRemoveAllEvent()
        when here(event.channelId, event.messageId):
      return const <ReadyCheckDelta>[ReadyCheckClearAll()];
    case MessageReactionRemoveEmojiEvent()
        when here(event.channelId, event.messageId):
      final ReadyAnswer? answer = _answerOfEmoji(event.emoji);
      return <ReadyCheckDelta>[
        if (answer != null) ReadyCheckClearAnswer(answer),
      ];
    default:
      return const <ReadyCheckDelta>[];
  }
}

List<ReadyCheckDelta> _addManyDeltas(List<Map<String, dynamic>> reactions) {
  final List<ReadyCheckDelta> deltas = <ReadyCheckDelta>[];
  for (int i = 0; i < reactions.length; i++) {
    final Object? entry;
    try {
      // The parser hands over a lazily cast list, so reading an entry that
      // is not a map throws here and nowhere else.
      entry = reactions[i];
    } on Object catch (_) {
      continue;
    }
    if (entry case {
      'user_id': final String userId,
      'emoji': {'name': final String name} && final Map<Object?, Object?> emoji,
    } when userId.isNotEmpty) {
      final Object? id = emoji['id'];
      final ReadyAnswer? answer = id == null
          ? _answerOf(name: name, id: null)
          : null;
      if (answer != null) {
        deltas.add(ReadyCheckAdd(userId, answer));
      }
    }
  }
  return deltas;
}

ReadyCheckVote _with(ReadyCheckVote vote, ReadyAnswer answer) => ReadyCheckVote(
  ready: vote.ready || answer == ReadyAnswer.ready,
  notReady: vote.notReady || answer == ReadyAnswer.notReady,
  latest: answer,
);

ReadyCheckVote _without(ReadyCheckVote vote, ReadyAnswer answer) {
  final bool otherHeld = vote.holds(answer.opposite);
  return ReadyCheckVote(
    ready: answer != ReadyAnswer.ready && vote.ready,
    notReady: answer != ReadyAnswer.notReady && vote.notReady,
    latest: vote.latest == answer
        ? (otherHeld ? answer.opposite : null)
        : vote.latest,
  );
}

/// [votes] after [deltas], in order. Idempotent: an add for a reaction the
/// person already holds changes nothing, so a late echo of an old answer
/// cannot undo a newer one. Otherwise the newest add counts. Losing the
/// reaction that counts falls back to the other one if it is still held.
ReadyCheckVotes applyReadyCheckDeltas(
  ReadyCheckVotes votes,
  Iterable<ReadyCheckDelta> deltas,
) {
  Map<String, ReadyCheckVote>? changed;
  Map<String, ReadyCheckVote> current() => changed ?? votes.byUser;
  Map<String, ReadyCheckVote> edit() =>
      changed ??= Map<String, ReadyCheckVote>.of(votes.byUser);

  void remove(String userId, ReadyAnswer answer) {
    final ReadyCheckVote? vote = current()[userId];
    if (vote == null || !vote.holds(answer)) {
      return;
    }
    final ReadyCheckVote next = _without(vote, answer);
    if (next.latest == null) {
      edit().remove(userId);
    } else {
      edit()[userId] = next;
    }
  }

  for (final ReadyCheckDelta delta in deltas) {
    switch (delta) {
      case ReadyCheckAdd(:final String userId, :final ReadyAnswer answer):
        final ReadyCheckVote? vote = current()[userId];
        if (vote == null && current().length >= kReadyCheckMaxVoters) {
          continue;
        }
        if (vote != null && vote.holds(answer)) {
          continue;
        }
        edit()[userId] = _with(vote ?? const ReadyCheckVote(), answer);
      case ReadyCheckRemove(:final String userId, :final ReadyAnswer answer):
        remove(userId, answer);
      case ReadyCheckClearAnswer(:final ReadyAnswer answer):
        for (final String userId in current().keys.toList()) {
          remove(userId, answer);
        }
      case ReadyCheckClearAll():
        if (current().isNotEmpty) {
          changed = <String, ReadyCheckVote>{};
        }
    }
  }
  return changed == null ? votes : ReadyCheckVotes(changed!);
}

/// The answers as the server lists them. The lists do not say which of two
/// reactions is newer, so for somebody holding both, the answer known from
/// [previous] stays, and otherwise "not ready" counts: a wrong "ready" would
/// start a match without them.
ReadyCheckVotes votesFromSnapshot({
  required Iterable<String> readyIds,
  required Iterable<String> notReadyIds,
  required ReadyCheckVotes previous,
}) {
  final Set<String> ready = readyIds
      .where((String id) => id.isNotEmpty)
      .toSet();
  final Set<String> notReady = notReadyIds
      .where((String id) => id.isNotEmpty)
      .toSet();
  final Set<String> all = <String>{...ready, ...notReady};
  final Map<String, ReadyCheckVote> votes = <String, ReadyCheckVote>{};
  // People already counted keep their place under the cap.
  for (final String id in <String>[
    ...all.where(previous.byUser.containsKey),
    ...all.where((String id) => !previous.byUser.containsKey(id)),
  ]) {
    if (votes.length >= kReadyCheckMaxVoters) {
      break;
    }
    final bool isReady = ready.contains(id);
    final bool isNotReady = notReady.contains(id);
    votes[id] = ReadyCheckVote(
      ready: isReady,
      notReady: isNotReady,
      latest: isReady && isNotReady
          ? previous.of(id).latest ?? ReadyAnswer.notReady
          : isReady
          ? ReadyAnswer.ready
          : ReadyAnswer.notReady,
    );
  }
  return ReadyCheckVotes(votes);
}

/// [snapshot] with everything replayed that arrived while it was fetched.
ReadyCheckVotes mergeSnapshot(
  ReadyCheckVotes snapshot,
  Iterable<ReadyCheckDelta> deltasSinceFetchBegan,
) => applyReadyCheckDeltas(snapshot, deltasSinceFetchBegan);

/// Which of the two reactions the player holds, from the message row.
typedef ReadyCheckOwnReactions = ({bool ready, bool notReady});

/// What changed for the player between two readings of the message row. Only
/// an edge counts: the row lags behind the server, so its steady value must
/// not override a newer answer. The first reading only adds what is held.
List<ReadyCheckDelta> ownReactionDeltas(
  ReadyCheckOwnReactions? previous,
  ReadyCheckOwnReactions next,
  String selfId,
) {
  final ReadyCheckOwnReactions before =
      previous ?? (ready: false, notReady: false);
  return <ReadyCheckDelta>[
    if (before.ready && !next.ready)
      ReadyCheckRemove(selfId, ReadyAnswer.ready),
    if (before.notReady && !next.notReady)
      ReadyCheckRemove(selfId, ReadyAnswer.notReady),
    if (!before.ready && next.ready) ReadyCheckAdd(selfId, ReadyAnswer.ready),
    if (!before.notReady && next.notReady)
      ReadyCheckAdd(selfId, ReadyAnswer.notReady),
  ];
}
