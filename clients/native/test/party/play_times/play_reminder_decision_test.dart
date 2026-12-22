import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_decision.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

import 'support/play_times_support.dart';

const int _target = 100000;
const int _fire = _target - kPlayReminderLeadSeconds;
const int _graceEnd = _target + kPlayReminderGraceSeconds;

const ReminderAlert _loud = (
  osNotification: true,
  sound: true,
  redacted: false,
);
const ReminderAlert _quiet = (
  osNotification: false,
  sound: false,
  redacted: false,
);

ReminderStep _decide(
  int now, {
  bool focused = false,
  bool notified = false,
  ReminderAlert alert = _loud,
}) => decideReminder(
  testReminder(targetUnix: _target, notified: notified),
  nowUnix: now,
  focused: focused,
  alert: alert,
);

void main() {
  test('planReminder: ten minutes before, at the start, or not at all', () {
    PlayReminderPlan? plan(int left) =>
        planReminder(targetUnix: _target, nowUnix: _target - left);
    expect(plan(601), (fireAtUnix: _fire, atStart: false));
    expect(plan(600), (fireAtUnix: _target, atStart: true));
    expect(plan(60), (fireAtUnix: _target, atStart: true));
    expect(plan(59), isNull);
    expect(plan(-1), isNull);
  });

  group('alertFor', () {
    // Every combination, against the rules written out independently.
    for (final bool enabled in <bool>[true, false]) {
      for (final bool dnd in <bool>[true, false]) {
        for (final bool gameMode in <bool>[true, false]) {
          for (final GameModeLetThrough let in GameModeLetThrough.values) {
            for (final bool noToasts in <bool>[true, false]) {
              for (final bool noSounds in <bool>[true, false]) {
                for (final bool breakthrough in <bool>[true, false]) {
                  final bool held =
                      gameMode && let == GameModeLetThrough.callsOnly;
                  final bool shows =
                      enabled && !dnd && !held && (!noToasts || breakthrough);
                  test('enabled $enabled, dnd $dnd, game mode $gameMode '
                      '${let.name}, streamer toasts off $noToasts, sounds off '
                      '$noSounds, breakthrough $breakthrough', () {
                    final ReminderAlert alert = alertFor(
                      TriageContext(
                        gameMode: gameMode,
                        letThrough: let,
                        selfDnd: dnd,
                        streamerDisablesNotifications: noToasts,
                        streamerDisablesSounds: noSounds,
                        streamerBreakthrough: breakthrough,
                      ),
                      notificationsEnabled: enabled,
                    );
                    expect(alert.osNotification, shows);
                    expect(alert.sound, shows && !noSounds);
                    if (shows) {
                      expect(alert.redacted, noToasts);
                    }
                  });
                }
              }
            }
          }
        }
      }
    }
  });

  group('decideReminder', () {
    test('waits until the moment, also when the window is in front', () {
      expect(_decide(_fire - 1), ReminderStep.wait);
      expect(_decide(_fire - 1, focused: true), ReminderStep.wait);
      expect(_decide(_fire), ReminderStep.notify);
      expect(_decide(_fire, focused: true), ReminderStep.showInApp);
    });

    test('stays useful until five minutes after the start', () {
      expect(_decide(_graceEnd), ReminderStep.notify);
      expect(_decide(_graceEnd, focused: true), ReminderStep.showInApp);
      expect(_decide(_graceEnd + 1), ReminderStep.missed);
      expect(_decide(_graceEnd + 1, focused: true), ReminderStep.missed);
      expect(_decide(_graceEnd + 1, notified: true), ReminderStep.forget);
    });

    test('is kept while nothing may show, and never notifies twice', () {
      expect(_decide(_fire, alert: _quiet), ReminderStep.keep);
      expect(_decide(_target, notified: true), ReminderStep.keep);
      expect(
        _decide(_target, notified: true, focused: true),
        ReminderStep.showInApp,
      );
    });

    test('a clock set back waits again but does not notify again', () {
      expect(_decide(_fire - 3600, notified: true), ReminderStep.wait);
      expect(_decide(_fire, notified: true), ReminderStep.keep);
    });
  });

  test('nextCheck stays between one and thirty seconds', () {
    final List<PlayReminder> one = <PlayReminder>[
      testReminder(targetUnix: _target),
    ];
    int seconds(int now) => nextCheck(one, now).inSeconds;
    expect(seconds(_fire - 100000), 30);
    expect(seconds(_fire - 12), 12);
    expect(seconds(_fire - 1), 1);
    expect(seconds(_fire), 30);
    expect(seconds(_graceEnd - 9), 10);
  });
}
