// The rules of a ready check. Pure: every input is passed in, so each rule
// can be tested on its own.
//
// Trust. A check is a normal message, and anyone in the call can type one
// that looks the same. That is accepted, because all it can do is show the
// same quiet bar, one at a time, with a Hide button: no sound, no toast, no
// notification, and none of its text. Everything that decides something
// comes from the server's own ids: who wrote it, where, when, and who
// reacted. People outside the call, bots, webhooks, blocked people and other
// channels can do nothing at all.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';

enum ReadyCheckStartBlockKind {
  notInCall,
  offline,
  alreadyRunning,
  starting,
  alone,
  permissionsUnknown,
  cannotSend,
  cannotReact,
  slowMode,
  cooldown,
}

/// Why a check cannot start now.
@immutable
class ReadyCheckStartBlock {
  const ReadyCheckStartBlock(this.kind, {this.remaining = Duration.zero});

  final ReadyCheckStartBlockKind kind;

  /// How long until it can, for slow mode and the cooldown.
  final Duration remaining;

  /// [remaining] in whole seconds, rounded up, at least 1.
  int get seconds {
    final int s = (remaining.inMilliseconds / 1000).ceil();
    return s < 1 ? 1 : s;
  }

  @override
  bool operator ==(Object other) =>
      other is ReadyCheckStartBlock &&
      other.kind == kind &&
      other.remaining == remaining;

  @override
  int get hashCode => Object.hash(kind, remaining);

  @override
  String toString() => 'ReadyCheckStartBlock(${kind.name}, $remaining)';
}

@immutable
class ReadyCheckStartInput {
  const ReadyCheckStartInput({
    required this.connected,
    required this.online,
    required this.checkRunning,
    required this.starting,
    required this.othersInCall,
    required this.isGuild,
    required this.permissionBits,
    required this.composerAllowed,
    required this.recipientIsBotOrSystem,
    required this.slowModeRemaining,
    required this.cooldownRemaining,
  });

  /// In a call and not reconnecting to it.
  final bool connected;

  /// The gateway session is up.
  final bool online;

  /// A live check is on screen. A finished one still showing its result does
  /// not count.
  final bool checkRunning;
  final bool starting;

  /// People in the call besides the player, without bots.
  final int othersInCall;
  final bool isGuild;

  /// The player's permissions in the channel, null when not known.
  final int? permissionBits;

  /// False when the server would refuse the message: a timeout, a limited or
  /// unverified account.
  final bool composerAllowed;

  /// A direct call with a bot or the system user.
  final bool recipientIsBotOrSystem;
  final Duration slowModeRemaining;
  final Duration cooldownRemaining;
}

/// Why [input] cannot start a check, or null when it can. One reason, in a
/// fixed order: first what the player can see for themselves.
ReadyCheckStartBlock? decideReadyCheckStart(ReadyCheckStartInput input) {
  final ReadyCheckStartBlockKind? visible = decideReadyCheckVisibleBlock(
    connected: input.connected,
    online: input.online,
    checkRunning: input.checkRunning,
    starting: input.starting,
    othersInCall: input.othersInCall,
  );
  if (visible != null) {
    return ReadyCheckStartBlock(visible);
  }
  final int? bits = input.permissionBits;
  if (input.isGuild && bits == null) {
    return const ReadyCheckStartBlock(
      ReadyCheckStartBlockKind.permissionsUnknown,
    );
  }
  bool has(Permission permission) =>
      !input.isGuild || (bits != null && hasPermission(bits, permission));
  if (!input.composerAllowed ||
      input.recipientIsBotOrSystem ||
      !has(Permission.viewChannel) ||
      !has(Permission.sendMessages) ||
      !has(Permission.readMessageHistory)) {
    return const ReadyCheckStartBlock(ReadyCheckStartBlockKind.cannotSend);
  }
  if (!has(Permission.addReactions)) {
    return const ReadyCheckStartBlock(ReadyCheckStartBlockKind.cannotReact);
  }
  if (input.slowModeRemaining > Duration.zero) {
    return ReadyCheckStartBlock(
      ReadyCheckStartBlockKind.slowMode,
      remaining: input.slowModeRemaining,
    );
  }
  if (input.cooldownRemaining > Duration.zero) {
    return ReadyCheckStartBlock(
      ReadyCheckStartBlockKind.cooldown,
      remaining: input.cooldownRemaining,
    );
  }
  return null;
}

/// The reasons known without asking anything: the first part of
/// [decideReadyCheckStart], also used to disable the start buttons.
ReadyCheckStartBlockKind? decideReadyCheckVisibleBlock({
  required bool connected,
  required bool online,
  required bool checkRunning,
  required bool starting,
  required int othersInCall,
}) {
  if (!connected) {
    return ReadyCheckStartBlockKind.notInCall;
  }
  if (!online) {
    return ReadyCheckStartBlockKind.offline;
  }
  if (checkRunning) {
    return ReadyCheckStartBlockKind.alreadyRunning;
  }
  if (starting) {
    return ReadyCheckStartBlockKind.starting;
  }
  if (othersInCall < 1) {
    return ReadyCheckStartBlockKind.alone;
  }
  return null;
}

/// How much of a cooldown of [length] begun at [since] is left at [now].
Duration readyCheckRemaining({
  required DateTime? since,
  required Duration length,
  required DateTime now,
}) {
  if (since == null) {
    return Duration.zero;
  }
  final Duration left = since.add(length).difference(now);
  if (left.isNegative) {
    return Duration.zero;
  }
  // A clock set back meanwhile must not stretch the wait.
  return left > length ? length : left;
}

/// Everything known about a message that may be someone's ready check.
@immutable
class ReadyCheckMessageInput {
  const ReadyCheckMessageInput({
    required this.settingOn,
    required this.call,
    required this.guildId,
    required this.channelId,
    required this.messageId,
    required this.isDefaultType,
    required this.webhookId,
    required this.authorId,
    required this.authorIsBotOrSystem,
    required this.content,
    required this.nonce,
    required this.inCall,
    required this.blocked,
    required this.hiddenUntil,
    required this.lastSurfacedAt,
    required this.current,
    required this.starting,
    required this.ownNonces,
    required this.now,
  });

  final bool settingOn;

  /// The connected call, null outside one.
  final ReadyCheckCall? call;
  final String? guildId;
  final String channelId;
  final String messageId;
  final bool isDefaultType;
  final String? webhookId;
  final String authorId;
  final bool authorIsBotOrSystem;
  final String content;
  final String? nonce;

  /// The author is in the call.
  final bool inCall;

  /// The player blocked the author.
  final bool blocked;

  /// Until when the player hid this author's checks.
  final DateTime? hiddenUntil;

  /// When a check of this author was last shown.
  final DateTime? lastSurfacedAt;
  final ReadyCheck? current;

  /// This device is starting its own check.
  final bool starting;

  /// Nonces of this device's own checks.
  final Set<String> ownNonces;
  final DateTime now;
}

/// Whether the message opens the bar. Every condition must hold.
bool acceptReadyCheckMessage(ReadyCheckMessageInput input) {
  final ReadyCheckCall? call = input.call;
  if (!input.settingOn || call == null || input.starting) {
    return false;
  }
  final String? guildId = input.guildId == '' ? null : input.guildId;
  if (input.channelId != call.channelId || guildId != call.guildId) {
    return false;
  }
  final String? webhookId = input.webhookId;
  if (!input.isDefaultType ||
      (webhookId != null && webhookId.isNotEmpty) ||
      input.authorIsBotOrSystem ||
      !looksLikeReadyCheck(input.content)) {
    return false;
  }
  if (!input.inCall || input.blocked) {
    return false;
  }
  final DateTime? hiddenUntil = input.hiddenUntil;
  if (hiddenUntil != null && input.now.isBefore(hiddenUntil)) {
    return false;
  }
  if (readyCheckRemaining(
        since: input.lastSurfacedAt,
        length: kReadyCheckAuthorSurfaceCooldown,
        now: input.now,
      ) >
      Duration.zero) {
    return false;
  }
  final ReadyCheck? current = input.current;
  if (current != null) {
    if (current.messageId == input.messageId) {
      return false;
    }
    if (current.isLive && current.initiatorId != input.authorId) {
      return false;
    }
  }
  final String? nonce = input.nonce;
  if (nonce != null && input.ownNonces.contains(nonce)) {
    return false;
  }
  final DateTime? sentAt = readyCheckSentAt(input.messageId, now: input.now);
  return sentAt != null && input.now.difference(sentAt) < kReadyCheckTimeout;
}

/// When the server stamped message [messageId]; null if the id cannot be
/// read. A time ahead of this device's clock counts as now.
DateTime? readyCheckSentAt(String messageId, {required DateTime now}) {
  final int? ms = snowflakeTimestampMsOrNull(messageId);
  if (ms == null) {
    return null;
  }
  final DateTime sentAt = DateTime.fromMillisecondsSinceEpoch(ms);
  return sentAt.isAfter(now) ? now : sentAt;
}

/// Counts the answers of the people in the call. Answers from anyone else
/// are ignored, the starter counts as ready, someone who joins late is
/// waited for, and someone who leaves drops out (their answer counts again
/// if they come back while the check runs).
ReadyCheckTally tallyReadyCheck(ReadyCheck check, List<String> rosterIds) {
  final List<String> ready = <String>[];
  final List<String> notReady = <String>[];
  final List<String> waiting = <String>[];
  for (final String id in <String>{...check.closedRoster ?? rosterIds}) {
    if (id == check.initiatorId) {
      ready.add(id);
      continue;
    }
    switch (check.votes.of(id).latest) {
      case ReadyAnswer.ready:
        ready.add(id);
      case ReadyAnswer.notReady:
        notReady.add(id);
      case null:
        waiting.add(id);
    }
  }
  return ReadyCheckTally(ready: ready, notReady: notReady, waiting: waiting);
}

/// [timeIsUp] says that the check's own timer has run out. It counts even
/// when the clock disagrees: a clock corrected backwards meanwhile must not
/// keep the check open.
ReadyCheckPhase decideReadyCheckPhase(
  ReadyCheck check,
  List<String> rosterIds, {
  required DateTime now,
  bool timeIsUp = false,
}) {
  if (!check.isLive) {
    return check.phase;
  }
  final ReadyCheckTally tally = tallyReadyCheck(check, rosterIds);
  final bool someoneElse = rosterIds.any(
    (String id) => id != check.initiatorId,
  );
  if (someoneElse && tally.waiting.isEmpty) {
    return ReadyCheckPhase.complete;
  }
  if (timeIsUp || !now.isBefore(check.startedAt.add(kReadyCheckTimeout))) {
    return ReadyCheckPhase.timedOut;
  }
  return ReadyCheckPhase.live;
}

/// How long a finished check stays on screen.
Duration readyCheckLinger(ReadyCheckTally tally, ReadyCheckPhase phase) =>
    phase == ReadyCheckPhase.complete && tally.everyoneReady
    ? kReadyCheckAllReadyLinger
    : kReadyCheckResultLinger;

enum ReadyCheckKeyAction {
  start,
  answerReady,

  /// Say that a check the player hid may still be running.
  explainHidden,
  none,
}

/// What the one ready check key does. With any check on screen it never
/// starts one, also not when that check has just finished: a press a moment
/// too late must not post a new message. The same goes for a check that the
/// player hid ([hiddenRunning]): from a game they cannot tell whether the
/// key would answer or start.
ReadyCheckKeyAction readyCheckKeyAction(
  ReadyCheckState state,
  String selfId, {
  required bool hiddenRunning,
}) {
  final ReadyCheck? check = state.check;
  if (check == null) {
    return hiddenRunning
        ? ReadyCheckKeyAction.explainHidden
        : ReadyCheckKeyAction.start;
  }
  if (check.isLive &&
      check.initiatorId != selfId &&
      check.votes.of(selfId).latest != ReadyAnswer.ready) {
    return ReadyCheckKeyAction.answerReady;
  }
  return ReadyCheckKeyAction.none;
}

/// Whether someone else's check may be spoken by the screen reader.
bool readyCheckAnnouncementAllowed({
  required bool selfDnd,
  required bool streamerDisablesNotifications,
}) => !selfDnd && !streamerDisablesNotifications;
