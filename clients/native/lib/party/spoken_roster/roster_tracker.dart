// Who joined or left the player's call, decided from snapshots of the voice
// states. Pure: no provider, no timer, and the time is a parameter, so every
// rule can be tested as a table. The binding feeds it.

import 'package:flutter/foundation.dart' show immutable, listEquals, setEquals;
import 'package:fluxer_app/party/cues/social_cue_policy.dart';
import 'package:fluxer_dart/gateway.dart';

/// How long after the call's roster became trustworthy its changes are
/// adopted without a word: the list is still filling in.
const Duration kRosterSettle = Duration(seconds: 3);

/// This many changes in one observation are a new snapshot of the call, not
/// people coming and going: real joins arrive as separate events.
const int kRosterBulkChange = 3;

/// How many unsaid changes are kept per direction.
const int kRosterMaxPending = 25;

/// How long after the oldest unsaid join the joins are said, so that a squad
/// arriving together is one sentence.
const Duration kRosterJoinWindow = Duration(milliseconds: 1200);

/// How long after the oldest unsaid leave the leaves are said. Longer than
/// for joins, because most quick leaves are a dropped connection that comes
/// straight back.
const Duration kRosterLeaveGrace = Duration(milliseconds: 2500);

/// A change that could not be said for this long is old news and is dropped.
const Duration kRosterMaxAge = Duration(seconds: 12);

/// One look at the player's call.
@immutable
final class RosterObservation {
  const RosterObservation({
    required this.callKey,
    required this.memberIds,
    required this.trusted,
  });

  /// Which call this is; null outside voice.
  final String? callKey;

  /// The other people in the call, each once, without blocked ones.
  final Set<String> memberIds;

  /// Whether [memberIds] can be believed: the call is connected and the
  /// server lists the player in it.
  final bool trusted;

  /// The same look, marked as not to be believed.
  RosterObservation get untrusted =>
      RosterObservation(callKey: callKey, memberIds: memberIds, trusted: false);
}

/// Reads the call [guildId]/[channelId] out of [voiceStates].
///
/// A null and an empty [guildId] both mean a private call. A person with
/// several connections is one member; the player's own connections, on this
/// or another device, are none. The result is trusted only while the player's
/// own state for [activeConnectionId] is listed in this channel (any own
/// state when that id is null), so being moved, recovering the call and an
/// emptied map are not read as people leaving.
RosterObservation rosterObservationFrom({
  required Map<String, VoiceState> voiceStates,
  required String? guildId,
  required String? channelId,
  required String? activeConnectionId,
  required bool phaseConnected,
  required String accountUserId,
  required Set<String> blockedUserIds,
}) {
  if (channelId == null || channelId.isEmpty) {
    return const RosterObservation(
      callKey: null,
      memberIds: <String>{},
      trusted: false,
    );
  }
  final String guild = guildId ?? '';
  final Set<String> memberIds = <String>{};
  bool selfListed = false;
  for (final VoiceState state in voiceStates.values) {
    if (state.channelId != channelId || (state.guildId ?? '') != guild) {
      continue;
    }
    if (state.userId == accountUserId) {
      selfListed =
          selfListed ||
          activeConnectionId == null ||
          state.connectionId == activeConnectionId;
    } else if (!blockedUserIds.contains(state.userId)) {
      memberIds.add(state.userId);
    }
  }
  return RosterObservation(
    callKey: '$guild|$channelId',
    memberIds: memberIds,
    trusted: phaseConnected && selfListed,
  );
}

/// Someone came or went at [at].
@immutable
final class RosterChange {
  const RosterChange({required this.userId, required this.at});

  final String userId;
  final DateTime at;

  @override
  bool operator ==(Object other) =>
      other is RosterChange && other.userId == userId && other.at == at;

  @override
  int get hashCode => Object.hash(userId, at);
}

/// What the tracker remembers between observations. [joined] and [left] are
/// the unsaid changes, oldest first; they are also the bounded queue while
/// something else is being said.
@immutable
final class RosterTrackerState {
  const RosterTrackerState({
    this.callKey,
    this.baseline = const <String>{},
    this.returning = const <String>{},
    this.trustedSince,
    this.joined = const <RosterChange>[],
    this.left = const <RosterChange>[],
  });

  final String? callKey;

  /// Who was in the call at the last trusted look.
  final Set<String> baseline;

  /// People the list lost while it was not trusted. After a full recovery it
  /// can come back only in part, and a teammate's next mute would otherwise
  /// read as "Ada joined". Each is let back in silently, once.
  final Set<String> returning;

  /// Since when the observations have been trusted without a break.
  final DateTime? trustedSince;

  final List<RosterChange> joined;
  final List<RosterChange> left;

  /// Everyone with an unsaid change.
  Set<String> get pendingIds => <String>{
    for (final RosterChange change in joined) change.userId,
    for (final RosterChange change in left) change.userId,
  };

  /// This state with nothing left to say.
  RosterTrackerState withoutPending() => _with();

  /// A copy; [joined] and [left] are emptied unless given.
  RosterTrackerState _with({
    Set<String>? baseline,
    Set<String>? returning,
    List<RosterChange> joined = const <RosterChange>[],
    List<RosterChange> left = const <RosterChange>[],
  }) => RosterTrackerState(
    callKey: callKey,
    baseline: baseline ?? this.baseline,
    returning: returning ?? this.returning,
    trustedSince: trustedSince,
    joined: joined,
    left: left,
  );

  @override
  bool operator ==(Object other) =>
      other is RosterTrackerState &&
      other.callKey == callKey &&
      setEquals(other.baseline, baseline) &&
      setEquals(other.returning, returning) &&
      other.trustedSince == trustedSince &&
      listEquals(other.joined, joined) &&
      listEquals(other.left, left);

  @override
  int get hashCode => Object.hash(
    callKey,
    Object.hashAllUnordered(baseline),
    Object.hashAllUnordered(returning),
    trustedSince,
    Object.hashAll(joined),
    Object.hashAll(left),
  );
}

/// The state after [observation], made at [now].
RosterTrackerState observeRoster(
  RosterTrackerState state,
  RosterObservation observation,
  DateTime now,
) {
  final Set<String> members = observation.memberIds;
  if (observation.callKey == null || observation.callKey != state.callKey) {
    return RosterTrackerState(
      callKey: observation.callKey,
      baseline: members,
      trustedSince: observation.trusted ? now : null,
    );
  }
  if (!observation.trusted) {
    return RosterTrackerState(
      callKey: state.callKey,
      baseline: state.baseline,
      returning: state.returning,
    );
  }

  final DateTime? trustedSince = state.trustedSince;
  if (trustedSince == null || now.difference(trustedSince) < kRosterSettle) {
    return RosterTrackerState(
      callKey: state.callKey,
      baseline: members,
      returning: <String>{
        ...state.returning,
        ...state.baseline,
      }.difference(members),
      trustedSince: trustedSince ?? now,
    );
  }

  final Set<String> arrived = members.difference(state.baseline);
  final Set<String> departed = state.baseline.difference(members);
  final Set<String> returning = state.returning.difference(members);
  if (arrived.length + departed.length >= kRosterBulkChange ||
      members.length + 1 > kSocialCueMaxParticipants) {
    return state._with(baseline: members, returning: returning);
  }

  final List<RosterChange> joined = List<RosterChange>.of(state.joined);
  final List<RosterChange> left = List<RosterChange>.of(state.left);
  for (final String userId in arrived.difference(state.returning)) {
    _record(userId, now, into: joined, cancels: left);
  }
  for (final String userId in departed) {
    _record(userId, now, into: left, cancels: joined);
  }
  return state._with(
    baseline: members,
    returning: returning,
    joined: joined,
    left: left,
  );
}

/// Notes a change, unless it undoes an unsaid one: then neither is news.
void _record(
  String userId,
  DateTime now, {
  required List<RosterChange> into,
  required List<RosterChange> cancels,
}) {
  final int undone = cancels.indexWhere(
    (RosterChange change) => change.userId == userId,
  );
  if (undone >= 0) {
    cancels.removeAt(undone);
    return;
  }
  into.add(RosterChange(userId: userId, at: now));
  if (into.length > kRosterMaxPending) {
    into.removeAt(0);
  }
}

/// Follows [observation] without anything to say: for the time the player
/// must not or does not want to hear it, and for a changed block list.
RosterTrackerState adoptSilently(
  RosterTrackerState state,
  RosterObservation observation,
  DateTime now,
) => observeRoster(state, observation, now).withoutPending();

enum RosterDirection { joined, left }

/// What [takeDue] took out of the state.
@immutable
final class RosterFlush {
  const RosterFlush({
    required this.state,
    required this.direction,
    required this.userIds,
  });

  /// The state without what was taken or had expired.
  final RosterTrackerState state;
  final RosterDirection direction;

  /// Who to announce, oldest change first. Empty when changes had only
  /// expired; there may still be more to take from [state].
  final List<String> userIds;
}

/// Takes the changes to announce at [now], one direction at a time, the one
/// due first before the other. Changes older than [kRosterMaxAge] are
/// dropped. Null when there is nothing to take or drop.
RosterFlush? takeDue(RosterTrackerState state, DateTime now) {
  bool fresh(RosterChange change) => now.difference(change.at) <= kRosterMaxAge;
  final RosterTrackerState current = state._with(
    joined: state.joined.where(fresh).toList(),
    left: state.left.where(fresh).toList(),
  );
  final DateTime? joinDue = _joinsDueAt(current);
  final DateTime? leaveDue = _leavesDueAt(current);
  final bool joinsReady = joinDue != null && !joinDue.isAfter(now);
  final bool leavesReady = leaveDue != null && !leaveDue.isAfter(now);
  if (joinsReady && !(leavesReady && leaveDue.isBefore(joinDue))) {
    return RosterFlush(
      state: current._with(left: current.left),
      direction: RosterDirection.joined,
      userIds: <String>[
        for (final RosterChange change in current.joined) change.userId,
      ],
    );
  }
  if (leavesReady) {
    return RosterFlush(
      state: current._with(joined: current.joined),
      direction: RosterDirection.left,
      userIds: <String>[
        for (final RosterChange change in current.left) change.userId,
      ],
    );
  }
  if (current == state) {
    return null;
  }
  return RosterFlush(
    state: current,
    direction: RosterDirection.joined,
    userIds: const <String>[],
  );
}

/// When [takeDue] next has something to do; null with nothing pending.
DateTime? nextDueAt(RosterTrackerState state) {
  final DateTime? joins = _joinsDueAt(state);
  final DateTime? leaves = _leavesDueAt(state);
  if (joins == null || (leaves != null && leaves.isBefore(joins))) {
    return leaves;
  }
  return joins;
}

DateTime? _joinsDueAt(RosterTrackerState state) =>
    state.joined.firstOrNull?.at.add(kRosterJoinWindow);

DateTime? _leavesDueAt(RosterTrackerState state) =>
    state.left.firstOrNull?.at.add(kRosterLeaveGrace);

/// Keeps one person from being announced over and over: at most
/// [kMaxMentions] times per [kWindow].
class RosterMentionLimiter {
  static const int kMaxMentions = 4;
  static const Duration kWindow = Duration(seconds: 60);

  /// How many people are remembered; far more than can be announced in one
  /// window.
  static const int kMaxTracked = 200;

  final Map<String, List<DateTime>> _mentions = <String, List<DateTime>>{};

  /// How many people are remembered now.
  int get tracked => _mentions.length;

  /// The people of [userIds] who may be announced at [now]; each counts as
  /// announced. The others are left out of names and counts.
  List<String> take(List<String> userIds, DateTime now) {
    _mentions.removeWhere((_, List<DateTime> times) {
      times.removeWhere((DateTime at) => now.difference(at) >= kWindow);
      return times.isEmpty;
    });
    final List<String> allowed = <String>[];
    for (final String userId in userIds) {
      final List<DateTime> times = _mentions[userId] ?? <DateTime>[];
      if (times.length >= kMaxMentions) {
        continue;
      }
      times.add(now);
      allowed.add(userId);
      _mentions[userId] = times;
      if (_mentions.length > kMaxTracked) {
        _mentions.remove(_mentions.keys.first);
      }
    }
    return allowed;
  }
}
