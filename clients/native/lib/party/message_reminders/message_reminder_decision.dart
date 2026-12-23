// When a reminder is due, and how it may reach the player. Pure: every rule
// takes the time and the state it depends on.
//
// A message reminder is deliberately stricter than a reminder for a planned
// time (lib/party/play_times): nothing is lost when it comes ten minutes
// late, so it never shows while a game is detected and never breaks through
// Game mode, whatever that lets through.

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';

/// How long a game must stay away before "When I stop playing" is due, and
/// before any reminder may notify. Longer than an Alt-Tab to a browser or a
/// loading screen that drops full screen.
const Duration kAfterGameSettle = Duration(seconds: 30);

const Duration _kMinCheck = Duration(seconds: 1);
const Duration _kMaxCheck = Duration(seconds: 30);

/// What the full-screen detection says.
enum GameSignal {
  /// Detection is off or this device has none. Says nothing about a game.
  unavailable,
  playing,
  notPlaying,
}

/// What is known about the game, as it develops. Every transition returns
/// the next value and first applies the time that has passed.
@immutable
final class GameWatch {
  const GameWatch({
    this.signal = GameSignal.unavailable,
    this.focused = false,
    this.notPlayingSinceMs,
    this.awaySinceMs,
    this.cameFromGame = false,
    this.gameMayStillRun = false,
    this.armedIds = const <String>{},
  });

  final GameSignal signal;

  /// Whether Party is the focused window.
  final bool focused;

  /// Since when [signal] says there is no game; null otherwise.
  final int? notPlayingSinceMs;

  /// Since when Party has not been focused; null while it is.
  final int? awaySinceMs;

  /// [notPlayingSinceMs] is when a detected game ended, not when the
  /// detection began.
  final bool cameFromGame;

  /// The signal ended while Party was focused. Nothing is read then, so it
  /// ended on a timer and the game may still be running behind Party.
  final bool gameMayStillRun;

  /// [MessageReminder.instanceKey] of the reminders for which the next end
  /// of a game counts.
  final Set<String> armedIds;

  GameWatch _copy({
    GameSignal? signal,
    bool? focused,
    int? Function()? notPlayingSinceMs,
    int? Function()? awaySinceMs,
    bool? cameFromGame,
    bool? gameMayStillRun,
    Set<String>? armedIds,
  }) => GameWatch(
    signal: signal ?? this.signal,
    focused: focused ?? this.focused,
    notPlayingSinceMs: notPlayingSinceMs == null
        ? this.notPlayingSinceMs
        : notPlayingSinceMs(),
    awaySinceMs: awaySinceMs == null ? this.awaySinceMs : awaySinceMs(),
    cameFromGame: cameFromGame ?? this.cameFromGame,
    gameMayStillRun: gameMayStillRun ?? this.gameMayStillRun,
    armedIds: armedIds ?? this.armedIds,
  );

  /// Applies the time that has passed.
  GameWatch onTick(int nowMs) {
    GameWatch next = this;
    // The clock was set back: count again from now rather than wait for it
    // to catch up.
    if ((notPlayingSinceMs ?? nowMs) > nowMs) {
      next = next._copy(notPlayingSinceMs: () => nowMs);
    }
    if ((awaySinceMs ?? nowMs) > nowMs) {
      next = next._copy(awaySinceMs: () => nowMs);
    }
    if (next.gameMayStillRun && next._quietAwayMs(nowMs) >= _settleMs) {
      next = next._copy(gameMayStillRun: false);
    }
    return next == this ? this : next;
  }

  GameWatch onSignal(GameSignal value, int nowMs) {
    final GameWatch now = onTick(nowMs);
    if (value == now.signal) {
      return now;
    }
    return switch (value) {
      GameSignal.playing => now._copy(
        signal: value,
        notPlayingSinceMs: () => null,
        cameFromGame: false,
        gameMayStillRun: false,
      ),
      GameSignal.unavailable => now._copy(
        signal: value,
        notPlayingSinceMs: () => null,
        cameFromGame: false,
        gameMayStillRun: false,
      ),
      GameSignal.notPlaying => now._copy(
        signal: value,
        notPlayingSinceMs: () => nowMs,
        cameFromGame: now.signal == GameSignal.playing,
        gameMayStillRun: now.signal == GameSignal.playing && now.focused,
      ),
    };
  }

  GameWatch onFocus({required bool focused, required int nowMs}) {
    final GameWatch now = onTick(nowMs);
    if (now.focused == focused && (focused || now.awaySinceMs != null)) {
      return now;
    }
    return now._copy(
      focused: focused,
      awaySinceMs: () => focused ? null : nowMs,
    );
  }

  /// Arms the "When I stop playing" reminders and forgets the ones that are
  /// gone.
  ///
  /// One from an earlier run ([loadedIds]) is armed at once. A new one waits
  /// until the player is back in the game, or away from both for a while:
  /// one set while lingering in Party must not fire only because the
  /// detection timed out there.
  GameWatch onReminders(
    Iterable<MessageReminder> reminders, {
    required Set<String> loadedIds,
    required int nowMs,
  }) {
    final GameWatch now = onTick(nowMs);
    final bool armsNew =
        !now.focused &&
        (now.signal == GameSignal.playing ||
            now._quietAwayMs(nowMs) >= _settleMs);
    final Set<String> armed = <String>{
      for (final MessageReminder reminder in reminders)
        if (reminder.trigger == MessageReminderTrigger.afterGame &&
            (armsNew ||
                now.armedIds.contains(reminder.instanceKey) ||
                loadedIds.contains(reminder.instanceKey)))
          reminder.instanceKey,
    };
    return setEquals(armed, now.armedIds)
        ? now
        : now._copy(armedIds: Set<String>.unmodifiable(armed));
  }

  /// Whether no game has been detected for [kAfterGameSettle].
  bool isSettled(int nowMs) {
    final int? quietSince = notPlayingSinceMs;
    return quietSince != null && nowMs - quietSince >= _settleMs;
  }

  /// Whether a game left the front only just now, so that the player may
  /// still be in the match.
  bool isGameJustGone(int nowMs) => cameFromGame && !isSettled(nowMs);

  /// How long Party has been unfocused with no game, without a break; -1
  /// when it is not.
  int _quietAwayMs(int nowMs) {
    final int? quietSince = notPlayingSinceMs;
    final int? awaySince = awaySinceMs;
    return quietSince == null || awaySince == null
        ? -1
        : nowMs - math.max(quietSince, awaySince);
  }

  static final int _settleMs = kAfterGameSettle.inMilliseconds;

  @override
  bool operator ==(Object other) =>
      other is GameWatch &&
      other.signal == signal &&
      other.focused == focused &&
      other.notPlayingSinceMs == notPlayingSinceMs &&
      other.awaySinceMs == awaySinceMs &&
      other.cameFromGame == cameFromGame &&
      other.gameMayStillRun == gameMayStillRun &&
      setEquals(other.armedIds, armedIds);

  @override
  int get hashCode => Object.hash(
    signal,
    focused,
    notPlayingSinceMs,
    awaySinceMs,
    cameFromGame,
    gameMayStillRun,
    Object.hashAllUnordered(armedIds),
  );

  @override
  String toString() =>
      'GameWatch(${signal.name}, focused: $focused, '
      'notPlayingSince: $notPlayingSinceMs, awaySince: $awaySinceMs, '
      'mayStillRun: $gameMayStillRun, armed: ${armedIds.length})';
}

/// Whether the menu offers "When I stop playing". Also right after the player
/// switched from the game to Party, when the detection has timed out but
/// the game most likely still runs.
bool offerAfterGame(GameWatch watch) =>
    watch.signal == GameSignal.playing || watch.gameMayStillRun;

/// Whether [reminder]'s moment has come.
bool isReminderDue(MessageReminder reminder, GameWatch watch, int nowMs) {
  final bool timeCame = nowMs >= reminder.dueAtMs;
  switch (reminder.trigger) {
    case MessageReminderTrigger.time:
      return timeCame;
    case MessageReminderTrigger.afterGame:
      return switch (watch.signal) {
        // Never while a game is detected, however late it is.
        GameSignal.playing => false,
        GameSignal.unavailable => timeCame,
        // However late it is, an Alt-Tab is not the end of the game.
        GameSignal.notPlaying =>
          watch.isSettled(nowMs) &&
              (timeCame || watch.armedIds.contains(reminder.instanceKey)),
      };
  }
}

/// [isReminderDue], or the player was already told once.
bool isReminderListedAsDue(
  MessageReminder reminder,
  GameWatch watch,
  int nowMs,
) =>
    reminder.stage != MessageReminderStage.waiting ||
    isReminderDue(reminder, watch, nowMs);

enum MessageReminderDelivery {
  /// Nothing now; it waits.
  none,

  /// One silent system notification.
  notify,

  /// A line inside Party.
  showInApp,
}

/// How [reminder] may reach the player now.
///
/// Focused on Party it is a line there, whatever mode is on, because the
/// player is looking at Party. That also covers a system notification that
/// was not pressed: Windows may have held it back. Otherwise it notifies
/// once, and only when nothing at all asks for quiet.
MessageReminderDelivery decideReminderDelivery(
  MessageReminder reminder, {
  required GameWatch watch,
  required int nowMs,
  required bool notificationsEnabled,
  required bool gameMode,
  required bool selfDnd,
  required bool osQuiet,
  required bool streamerDisablesNotifications,
}) {
  // One already notified stays due, also when the clock was set back.
  if (reminder.stage == MessageReminderStage.shown ||
      !isReminderListedAsDue(reminder, watch, nowMs)) {
    return MessageReminderDelivery.none;
  }
  if (watch.focused) {
    return MessageReminderDelivery.showInApp;
  }
  final bool quiet =
      !notificationsEnabled ||
      watch.signal == GameSignal.playing ||
      watch.isGameJustGone(nowMs) ||
      gameMode ||
      selfDnd ||
      osQuiet ||
      streamerDisablesNotifications;
  return reminder.stage == MessageReminderStage.waiting && !quiet
      ? MessageReminderDelivery.notify
      : MessageReminderDelivery.none;
}

/// How long until time alone can make a difference, between 1 and 30
/// seconds so that sleep and a changed clock are noticed. Null when only an
/// event can: nothing is left to deliver, everything left is due and waits
/// for the player, or a game is running and its end will be reported.
Duration? nextReminderCheck(
  Iterable<MessageReminder> reminders,
  GameWatch watch,
  int nowMs,
) {
  int? soonest;
  void at(int ms) => soonest = math.min(soonest ?? ms, ms);
  for (final MessageReminder reminder in reminders) {
    final int? quietSince = watch.notPlayingSinceMs;
    final int? settledAt = quietSince == null
        ? null
        : quietSince + kAfterGameSettle.inMilliseconds;
    if (isReminderListedAsDue(reminder, watch, nowMs)) {
      if (settledAt != null &&
          reminder.stage == MessageReminderStage.waiting &&
          watch.isGameJustGone(nowMs)) {
        // Due, and held until the game is surely over.
        at(settledAt);
      }
      continue;
    }
    if (reminder.trigger == MessageReminderTrigger.time) {
      at(reminder.dueAtMs);
      continue;
    }
    if (watch.signal == GameSignal.playing) {
      continue;
    }
    if (quietSince == null || settledAt == null) {
      at(reminder.dueAtMs);
      continue;
    }
    at(math.max(reminder.dueAtMs, settledAt));
    if (watch.armedIds.contains(reminder.instanceKey)) {
      at(settledAt);
    } else if (watch.awaySinceMs case final int awaySince) {
      // When it can be armed.
      at(math.max(quietSince, awaySince) + kAfterGameSettle.inMilliseconds);
    }
  }
  if (soonest case final int next) {
    return Duration(
      milliseconds: (next - nowMs).clamp(
        _kMinCheck.inMilliseconds,
        _kMaxCheck.inMilliseconds,
      ),
    );
  }
  return null;
}
