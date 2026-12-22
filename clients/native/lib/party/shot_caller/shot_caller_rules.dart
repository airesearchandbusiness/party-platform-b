// Who counts as a shot caller, for how long, and when their voice may lower
// the others. Pure rules; the providers feed them.
//
// "Shot caller" is a mark the player sets on this device. It has nothing to
// do with the server's Priority Speaker permission.

import 'package:flutter/foundation.dart' show immutable, setEquals;
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

/// How many people can be marked at once.
const int kMaxShotCallers = 5;

/// How long the marks wait for the player to come back to the same call.
const Duration kShotCallerRejoinGrace = Duration(minutes: 10);

/// The call the marks belong to. A private call has an empty [guildId].
///
/// The account is not part of it: switching accounts empties the marks.
@immutable
class ShotCallerCallKey {
  const ShotCallerCallKey({required this.channelId, this.guildId = ''});

  final String guildId;
  final String channelId;

  @override
  bool operator ==(Object other) =>
      other is ShotCallerCallKey &&
      other.guildId == guildId &&
      other.channelId == channelId;

  @override
  int get hashCode => Object.hash(guildId, channelId);

  @override
  String toString() => 'ShotCallerCallKey($guildId/$channelId)';
}

/// The people marked in one call.
@immutable
class ShotCallerMarks {
  const ShotCallerMarks({
    this.callKey,
    this.userIds = const <String>{},
    this.leftAt,
  });

  static const ShotCallerMarks none = ShotCallerMarks();

  final ShotCallerCallKey? callKey;
  final Set<String> userIds;

  /// When the player left the call, or null while in it.
  final Duration? leftAt;

  /// Whether anyone is marked in the call the player is in now.
  bool get isActive => userIds.isNotEmpty && callKey != null && leftAt == null;

  /// Whether [userId] is marked and [channelId] of [guildId] is the current
  /// call.
  bool marksIn({
    required String? guildId,
    required String channelId,
    required String userId,
  }) =>
      isActive &&
      callKey!.channelId == channelId &&
      callKey!.guildId == (guildId ?? '') &&
      userIds.contains(userId);

  @override
  bool operator ==(Object other) =>
      other is ShotCallerMarks &&
      other.callKey == callKey &&
      other.leftAt == leftAt &&
      setEquals(other.userIds, userIds);

  @override
  int get hashCode =>
      Object.hash(callKey, leftAt, Object.hashAllUnordered(userIds));

  // Counts only: who is marked does not belong in a log.
  @override
  String toString() =>
      'ShotCallerMarks(${userIds.length} marked, leftAt: $leftAt)';
}

/// The marked people whose voice lowers the others right now.
///
/// Someone the player cannot hear must never make the others quieter, so a
/// caller counts only while they talk, are still in the channel ([present];
/// the engine reports a speaker for a moment after they left), are not the
/// player, and are not muted, blocked or set to 0% by the player.
Set<String> audibleSpeakingCallers({
  required Set<String> marked,
  required Set<String> speaking,
  required Set<String> present,
  required String? selfUserId,
  required Map<String, bool> localMutes,
  required Set<String> blocked,
  required Map<String, int> volumes,
}) => <String>{
  for (final String id in marked)
    if (speaking.contains(id) &&
        present.contains(id) &&
        id != selfUserId &&
        !(localMutes[id] ?? false) &&
        !blocked.contains(id) &&
        (volumes[id] ?? kDefaultVoiceVolumePercent) > 0)
      id,
};

/// Whether lowering others is allowed at all. [selfDeafened] covers both the
/// player's own choice and the server's.
bool shotCallerDuckAllowed({
  required bool enabled,
  required VoiceConnectionPhase phase,
  required bool selfDeafened,
}) => enabled && phase == VoiceConnectionPhase.connected && !selfDeafened;

/// The marks after the player's call became [next] (null: not in voice).
ShotCallerMarks marksAfterCallChange(
  ShotCallerMarks marks, {
  required ShotCallerCallKey? next,
  required Duration now,
}) {
  if (marks.userIds.isEmpty) {
    return ShotCallerMarks.none;
  }
  if (next == null) {
    return marks.leftAt != null
        ? marks
        : ShotCallerMarks(
            callKey: marks.callKey,
            userIds: marks.userIds,
            leftAt: now,
          );
  }
  if (next != marks.callKey) {
    return ShotCallerMarks.none;
  }
  final Duration? leftAt = marks.leftAt;
  if (leftAt == null) {
    return marks;
  }
  return now - leftAt <= kShotCallerRejoinGrace
      ? ShotCallerMarks(callKey: marks.callKey, userIds: marks.userIds)
      : ShotCallerMarks.none;
}

enum ShotCallerToggleOutcome {
  marked,
  unmarked,

  /// The player's own id, or no id.
  notAllowed,

  /// [kMaxShotCallers] others are marked already.
  limitReached,
}

@immutable
class ShotCallerToggleResult {
  const ShotCallerToggleResult(this.marks, this.outcome);

  /// The marks to keep; the ones passed in when nothing changed.
  final ShotCallerMarks marks;
  final ShotCallerToggleOutcome outcome;
}

/// Marks [userId], or removes the mark. Keeps the call the marks are for.
ShotCallerToggleResult toggleShotCaller(
  ShotCallerMarks marks,
  String userId, {
  required String? selfUserId,
}) {
  if (userId.isEmpty || userId == selfUserId) {
    return ShotCallerToggleResult(marks, ShotCallerToggleOutcome.notAllowed);
  }
  final bool remove = marks.userIds.contains(userId);
  if (!remove && marks.userIds.length >= kMaxShotCallers) {
    return ShotCallerToggleResult(marks, ShotCallerToggleOutcome.limitReached);
  }
  return ShotCallerToggleResult(
    ShotCallerMarks(
      callKey: marks.callKey,
      leftAt: marks.leftAt,
      userIds: Set<String>.unmodifiable(<String>{
        for (final String id in marks.userIds)
          if (id != userId) id,
        if (!remove) userId,
      }),
    ),
    remove ? ShotCallerToggleOutcome.unmarked : ShotCallerToggleOutcome.marked,
  );
}
