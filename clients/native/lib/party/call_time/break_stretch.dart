import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';

/// Away from calls and games for this long counts as a break.
const Duration kBreakGap = Duration(minutes: 5);

/// What "In 15 minutes" adds.
const Duration kBreakSnooze = Duration(minutes: 15);

/// How often a running stretch is looked at. A longer hole between two looks
/// is how sleep is noticed, so it must stay well under [kBreakGap].
const Duration kBreakCheck = Duration(seconds: 60);

const Duration _kMinimumWait = Duration(milliseconds: 50);

/// After how long Party suggests a break. The names are stored.
enum BreakReminderChoice {
  off(null),
  oneHour(Duration(hours: 1)),
  ninetyMinutes(Duration(minutes: 90)),
  twoHours(Duration(hours: 2)),
  threeHours(Duration(hours: 3));

  const BreakReminderChoice(this.interval);

  /// Null when off.
  final Duration? interval;
}

/// Time spent in calls and games since the last break.
@immutable
class BreakStretch {
  const BreakStretch({
    required this.played,
    required this.nextDue,
    required this.lastSeen,
    this.idleSince,
  });

  /// Counted time; pauses shorter than [kBreakGap] are not in it.
  final Duration played;

  /// The value of [played] at which the next suggestion is due.
  final Duration nextDue;

  /// When the stretch was last advanced.
  final DateTime lastSeen;

  /// Since when neither a call nor a game runs; null while one does.
  final DateTime? idleSince;

  bool get due => played >= nextDue;

  @override
  bool operator ==(Object other) =>
      other is BreakStretch &&
      other.played == played &&
      other.nextDue == nextDue &&
      other.lastSeen == lastSeen &&
      other.idleSince == idleSince;

  @override
  int get hashCode => Object.hash(played, nextDue, lastSeen, idleSince);
}

/// The stretch at [now], where [active] says whether a call or a game runs.
BreakStretch? advanceBreakStretch(
  BreakStretch? stretch, {
  required bool active,
  required Duration interval,
  required DateTime now,
}) {
  final BreakStretch? fresh = active
      ? BreakStretch(played: Duration.zero, nextDue: interval, lastSeen: now)
      : null;
  if (stretch == null) {
    return fresh;
  }
  final DateTime? idleSince = stretch.idleSince;
  Duration played = stretch.played;
  if (idleSince == null) {
    final Duration delta = now.difference(stretch.lastSeen);
    if (delta >= kBreakGap) {
      // The computer slept, or its clock jumped.
      return fresh;
    }
    if (!delta.isNegative) {
      played += delta;
    }
  } else if (now.difference(idleSince) >= kBreakGap) {
    return fresh;
  }
  return BreakStretch(
    played: played,
    nextDue: stretch.nextDue,
    lastSeen: now,
    idleSince: active
        ? null
        : idleSince == null || now.isBefore(idleSince)
        ? now
        : idleSince,
  );
}

/// The stretch after the player answered a suggestion: the next one comes
/// after [kBreakSnooze] or another whole [interval].
BreakStretch answerBreak(
  BreakStretch stretch, {
  required bool snooze,
  required Duration interval,
}) => BreakStretch(
  played: stretch.played,
  nextDue: stretch.played + (snooze ? kBreakSnooze : interval),
  lastSeen: stretch.lastSeen,
  idleSince: stretch.idleSince,
);

/// How long until the stretch has to be looked at again; null without one.
Duration? nextBreakCheck(BreakStretch? stretch, DateTime now) {
  if (stretch == null) {
    return null;
  }
  final DateTime? idleSince = stretch.idleSince;
  final Duration wait;
  if (idleSince != null) {
    wait = kBreakGap - now.difference(idleSince);
  } else {
    final Duration left = stretch.nextDue - stretch.played;
    wait = stretch.due || left > kBreakCheck ? kBreakCheck : left;
  }
  return wait < _kMinimumWait ? _kMinimumWait : wait;
}

/// Whether the card is on screen.
///
/// It never appears over a full-screen game or call, and first appears only
/// when the player looks at Party. Once there, it stays while another window
/// has focus.
bool showBreakCard({
  required bool due,
  required bool wasShown,
  required bool fullScreenGame,
  required bool fullScreenCallView,
  required WindowAttention attention,
}) {
  if (!due || fullScreenGame || fullScreenCallView) {
    return false;
  }
  return switch (attention) {
    WindowAttention.focused => true,
    WindowAttention.visibleUnfocused => wasShown,
    WindowAttention.hidden => false,
  };
}
