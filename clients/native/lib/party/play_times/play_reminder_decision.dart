// What to do with a reminder right now. Pure.

import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

/// How long after the start a reminder is still worth showing.
const int kPlayReminderGraceSeconds = 5 * 60;

const Duration _kShortestCheck = Duration(seconds: 1);

/// The clock is read at least this often, so sleep, a time zone change or a
/// corrected clock never delays a reminder by more.
const Duration _kLongestCheck = Duration(seconds: 30);

/// How a reminder may reach the player outside Party.
typedef ReminderAlert = ({bool osNotification, bool sound, bool redacted});

/// The quiet modes applied to a reminder, which counts as a message to the
/// player: Game mode, Do Not Disturb, streamer mode and the notification
/// switch. A sound only ever comes with a notification.
ReminderAlert alertFor(
  TriageContext ctx, {
  required bool notificationsEnabled,
}) {
  final TriageDecision decision = decideTriage(PartyUrgency.direct, ctx);
  // The triage leaves Do Not Disturb to each output's own rules.
  final bool shows = notificationsEnabled && !ctx.selfDnd && decision.toast;
  return (
    osNotification: shows,
    sound: shows && decision.sound,
    redacted: decision.redactToast,
  );
}

enum ReminderStep {
  /// Not due yet.
  wait,

  /// Say it inside Party, then forget it.
  showInApp,

  /// Show a system notification.
  notify,

  /// Due, but nothing may show now; it stays until the player looks.
  keep,

  /// The notification did its job.
  forget,

  /// Too late, and nothing was ever shown.
  missed,
}

/// Compares wall time only, so sleep and clock changes need no special case.
ReminderStep decideReminder(
  PlayReminder reminder, {
  required int nowUnix,
  required bool focused,
  required ReminderAlert alert,
}) {
  if (nowUnix < reminder.fireAtUnix) {
    return ReminderStep.wait;
  }
  if (nowUnix > reminder.targetUnix + kPlayReminderGraceSeconds) {
    return reminder.notified ? ReminderStep.forget : ReminderStep.missed;
  }
  if (focused) {
    // Also after a notification: Windows may have hidden it behind a game.
    return ReminderStep.showInApp;
  }
  if (!reminder.notified && alert.osNotification) {
    return ReminderStep.notify;
  }
  return ReminderStep.keep;
}

/// How long until the next moment at which a decision can change, between
/// one second and thirty.
Duration nextCheck(Iterable<PlayReminder> reminders, int nowUnix) {
  int soonest = _kLongestCheck.inSeconds;
  for (final PlayReminder reminder in reminders) {
    for (final int boundary in <int>[
      reminder.fireAtUnix,
      reminder.targetUnix + kPlayReminderGraceSeconds + 1,
    ]) {
      final int left = boundary - nowUnix;
      if (left > 0 && left < soonest) {
        soonest = left;
      }
    }
  }
  final Duration wait = Duration(seconds: soonest);
  return wait < _kShortestCheck ? _kShortestCheck : wait;
}
