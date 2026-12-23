import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_decision.dart';

import 'support/message_reminders_support.dart';

/// The binding's calls, one line each. Party starts unfocused.
class _Game {
  GameWatch watch = const GameWatch();
  int now = kNow;
  List<MessageReminder> reminders = <MessageReminder>[];
  Set<String> loaded = <String>{};

  void _sync() =>
      watch = watch.onReminders(reminders, loadedIds: loaded, nowMs: now);

  void signal(GameSignal value) {
    watch = watch.onSignal(value, now);
    _sync();
  }

  void focus({required bool on}) {
    watch = watch.onFocus(focused: on, nowMs: now);
    _sync();
  }

  void set(MessageReminder reminder) {
    reminders = <MessageReminder>[reminder];
    _sync();
  }

  void wait(int seconds) {
    now += seconds * kSecond;
    watch = watch.onTick(now);
    _sync();
  }

  bool get isDue => isReminderDue(reminders.single, watch, now);
  bool get isArmed => watch.armedIds.isNotEmpty;
}

void main() {
  late _Game game;
  setUp(() => game = _Game()..focus(on: false));

  group('a reminder for when the player stops', () {
    test('comes 30 seconds after the game left the front', () {
      game
        ..signal(GameSignal.playing)
        ..focus(on: true)
        ..set(afterGameOf('1'))
        ..focus(on: false)
        ..wait(600);
      expect(game.isArmed, isTrue);
      expect(game.isDue, isFalse);
      game
        ..signal(GameSignal.notPlaying)
        ..wait(29);
      expect(game.isDue, isFalse);
      game.wait(1);
      expect(game.isDue, isTrue);
    });

    test('a short Alt-Tab to a browser starts the count again', () {
      game
        ..signal(GameSignal.playing)
        ..set(afterGameOf('1'))
        ..signal(GameSignal.notPlaying)
        ..wait(25)
        ..signal(GameSignal.playing)
        ..wait(60)
        ..signal(GameSignal.notPlaying)
        ..wait(29);
      expect(game.isDue, isFalse);
      game.wait(1);
      expect(game.isDue, isTrue);
    });

    test('set in Party, it does not come because the detection timed out', () {
      game
        ..signal(GameSignal.playing)
        ..focus(on: true)
        ..set(afterGameOf('1'))
        ..wait(60)
        ..signal(GameSignal.notPlaying)
        ..wait(600);
      expect(game.isArmed, isFalse);
      expect(game.isDue, isFalse);
      // Back in the match.
      game
        ..focus(on: false)
        ..wait(1)
        ..signal(GameSignal.playing);
      expect(game.isArmed, isTrue);
      game.wait(900);
      expect(game.isDue, isFalse);
      game
        ..signal(GameSignal.notPlaying)
        ..wait(30);
      expect(game.isDue, isTrue);
    });

    test('and comes if the player went elsewhere from Party', () {
      game
        ..signal(GameSignal.playing)
        ..focus(on: true)
        ..set(afterGameOf('1'))
        ..signal(GameSignal.notPlaying)
        ..wait(300)
        ..focus(on: false)
        ..wait(29);
      expect(game.isArmed, isFalse);
      game.wait(1);
      expect(game.isArmed, isTrue);
      expect(game.isDue, isTrue);
    });

    test('from an earlier run it counts at once', () {
      final MessageReminder reminder = afterGameOf('1');
      game
        ..loaded = <String>{reminder.instanceKey}
        ..focus(on: true)
        ..set(reminder)
        ..signal(GameSignal.notPlaying);
      expect(game.isArmed, isTrue);
      game.wait(30);
      expect(game.isDue, isTrue);
    });

    test('turning the detection off is not the end of a game', () {
      game
        ..signal(GameSignal.playing)
        ..set(afterGameOf('1'))
        ..signal(GameSignal.unavailable)
        ..wait(3600);
      expect(game.isDue, isFalse);
      expect(game.watch.notPlayingSinceMs, isNull);
      game.wait(3 * 3600);
      expect(game.isDue, isTrue, reason: 'the fallback');
    });

    test('the fallback waits for the end of a detected game', () {
      game
        ..signal(GameSignal.playing)
        ..set(afterGameOf('1'))
        ..wait(5 * 3600);
      expect(game.isDue, isFalse);
      game
        ..signal(GameSignal.notPlaying)
        ..wait(29);
      expect(game.isDue, isFalse, reason: 'it may be an Alt-Tab');
      game.wait(1);
      expect(game.isDue, isTrue);
    });

    test('is forgotten when it goes, and a new one starts afresh', () {
      game
        ..signal(GameSignal.playing)
        ..set(afterGameOf('1'));
      expect(game.isArmed, isTrue);
      game
        ..focus(on: true)
        ..set(afterGameOf('1', createdAtMs: kNow + 1));
      expect(game.isArmed, isFalse);
    });

    test('a timed one is never armed', () {
      game
        ..signal(GameSignal.playing)
        ..set(reminderOf('1'));
      expect(game.isArmed, isFalse);
    });
  });

  group('the choice', () {
    test('is there during a game and right after switching to Party', () {
      expect(offerAfterGame(game.watch), isFalse);
      game.signal(GameSignal.playing);
      expect(offerAfterGame(game.watch), isTrue);
      game
        ..focus(on: true)
        ..wait(60)
        ..signal(GameSignal.notPlaying)
        ..wait(900);
      expect(offerAfterGame(game.watch), isTrue);
      // Back in the game: the detection takes over again.
      game
        ..focus(on: false)
        ..wait(2)
        ..signal(GameSignal.playing);
      expect(game.watch.gameMayStillRun, isFalse);
      expect(offerAfterGame(game.watch), isTrue);
      game.signal(GameSignal.notPlaying);
      expect(offerAfterGame(game.watch), isFalse, reason: 'a real end');
    });

    test('goes once the player is away from both', () {
      game
        ..signal(GameSignal.playing)
        ..focus(on: true)
        ..signal(GameSignal.notPlaying)
        ..focus(on: false)
        ..wait(29);
      expect(offerAfterGame(game.watch), isTrue);
      game.wait(1);
      expect(offerAfterGame(game.watch), isFalse);
    });

    test('goes with the detection', () {
      game
        ..signal(GameSignal.playing)
        ..focus(on: true)
        ..signal(GameSignal.notPlaying)
        ..signal(GameSignal.unavailable);
      expect(offerAfterGame(game.watch), isFalse);
    });
  });

  test('a timed one is due at its time', () {
    final MessageReminder reminder = reminderOf('1', dueAtMs: kNow + 1);
    const GameWatch playing = GameWatch(signal: GameSignal.playing);
    expect(isReminderDue(reminder, playing, kNow), isFalse);
    expect(isReminderDue(reminder, playing, kNow + 1), isTrue);
    expect(isReminderDue(reminder, playing, kNow + kDay), isTrue);
  });

  test('a clock set back counts again from now', () {
    game
      ..signal(GameSignal.playing)
      ..set(afterGameOf('1'))
      ..signal(GameSignal.notPlaying)
      ..wait(-7200)
      ..wait(29);
    expect(game.isDue, isFalse);
    game.wait(1);
    expect(game.isDue, isTrue);
  });

  group('the delivery', () {
    MessageReminderDelivery decide({
      MessageReminderStage stage = MessageReminderStage.waiting,
      bool isDue = true,
      bool focused = false,
      GameSignal signal = GameSignal.notPlaying,
      bool notificationsEnabled = true,
      bool gameMode = false,
      bool selfDnd = false,
      bool osQuiet = false,
      bool streamer = false,
    }) => decideReminderDelivery(
      reminderOf('1', dueAtMs: isDue ? kNow : kNow + 1, stage: stage),
      watch: GameWatch(signal: signal, focused: focused),
      nowMs: kNow,
      notificationsEnabled: notificationsEnabled,
      gameMode: gameMode,
      selfDnd: selfDnd,
      osQuiet: osQuiet,
      streamerDisablesNotifications: streamer,
    );

    test('waits for its time, and comes once', () {
      expect(decide(isDue: false), MessageReminderDelivery.none);
      expect(decide(isDue: false, focused: true), MessageReminderDelivery.none);
      for (final bool focused in <bool>[true, false]) {
        expect(
          decide(stage: MessageReminderStage.shown, focused: focused),
          MessageReminderDelivery.none,
        );
      }
    });

    test('notifies away from Party, once', () {
      expect(decide(), MessageReminderDelivery.notify);
      expect(
        decide(signal: GameSignal.unavailable),
        MessageReminderDelivery.notify,
      );
      expect(
        decide(stage: MessageReminderStage.notified),
        MessageReminderDelivery.none,
      );
    });

    test('each kind of quiet holds the notification', () {
      expect(decide(signal: GameSignal.playing), MessageReminderDelivery.none);
      expect(decide(notificationsEnabled: false), MessageReminderDelivery.none);
      expect(decide(gameMode: true), MessageReminderDelivery.none);
      expect(decide(selfDnd: true), MessageReminderDelivery.none);
      expect(decide(osQuiet: true), MessageReminderDelivery.none);
      expect(decide(streamer: true), MessageReminderDelivery.none);
    });

    test('a game that just left the front holds the notification', () {
      final GameWatch left = const GameWatch(
        signal: GameSignal.playing,
      ).onSignal(GameSignal.notPlaying, kNow);
      MessageReminderDelivery after(int seconds, {bool focused = false}) =>
          decideReminderDelivery(
            reminderOf('1', dueAtMs: kNow),
            watch: left.onFocus(focused: focused, nowMs: kNow),
            nowMs: kNow + seconds * kSecond,
            notificationsEnabled: true,
            gameMode: false,
            selfDnd: false,
            osQuiet: false,
            streamerDisablesNotifications: false,
          );
      expect(after(29), MessageReminderDelivery.none);
      expect(after(30), MessageReminderDelivery.notify);
      expect(after(1, focused: true), MessageReminderDelivery.showInApp);
    });

    test('is a line in Party whatever is on', () {
      for (final MessageReminderStage stage in <MessageReminderStage>[
        MessageReminderStage.waiting,
        MessageReminderStage.notified,
      ]) {
        expect(
          decide(
            stage: stage,
            focused: true,
            signal: GameSignal.playing,
            notificationsEnabled: false,
            gameMode: true,
            selfDnd: true,
            osQuiet: true,
            streamer: true,
          ),
          MessageReminderDelivery.showInApp,
        );
      }
    });

    test('a notified one still shows after the clock went back', () {
      expect(
        decide(
          stage: MessageReminderStage.notified,
          isDue: false,
          focused: true,
        ),
        MessageReminderDelivery.showInApp,
      );
    });
  });

  group('the next check', () {
    Duration? next(MessageReminder reminder, GameWatch watch) =>
        nextReminderCheck(<MessageReminder>[reminder], watch, kNow);

    test('is between 1 and 30 seconds', () {
      const GameWatch idle = GameWatch(signal: GameSignal.notPlaying);
      expect(
        next(reminderOf('1', dueAtMs: kNow + 5), idle),
        const Duration(seconds: 1),
      );
      expect(
        next(reminderOf('1', dueAtMs: kNow + 7 * kSecond), idle),
        const Duration(seconds: 7),
      );
      expect(
        next(reminderOf('1', dueAtMs: kNow + kDay), idle),
        const Duration(seconds: 30),
      );
    });

    test('is not needed when only an event can change anything', () {
      const GameWatch playing = GameWatch(signal: GameSignal.playing);
      expect(nextReminderCheck(<MessageReminder>[], playing, kNow), isNull);
      expect(next(reminderOf('1', dueAtMs: kNow), playing), isNull);
      expect(next(afterGameOf('1'), playing), isNull);
      expect(
        next(reminderOf('1', stage: MessageReminderStage.shown), playing),
        isNull,
      );
    });

    test('is at the end of the 30 seconds', () {
      final MessageReminder reminder = afterGameOf('1');
      expect(
        next(
          reminder,
          GameWatch(
            signal: GameSignal.notPlaying,
            notPlayingSinceMs: kNow - 20 * kSecond,
            armedIds: <String>{reminder.instanceKey},
          ),
        ),
        const Duration(seconds: 10),
      );
      expect(
        next(
          reminder,
          GameWatch(
            signal: GameSignal.notPlaying,
            notPlayingSinceMs: kNow - kHour,
            awaySinceMs: kNow - 25 * kSecond,
          ),
        ),
        const Duration(seconds: 5),
        reason: 'when it can be armed',
      );
    });

    test('is when a late reminder is no longer held by the game', () {
      final GameWatch left = const GameWatch(
        signal: GameSignal.playing,
      ).onSignal(GameSignal.notPlaying, kNow - 10 * kSecond);
      expect(
        next(afterGameOf('1', dueAtMs: kNow - kHour), left),
        const Duration(seconds: 20),
      );
      expect(
        next(reminderOf('1', dueAtMs: kNow - kHour), left),
        const Duration(seconds: 20),
      );
    });
  });
}
