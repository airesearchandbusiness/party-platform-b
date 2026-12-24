import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_binding.dart';
import 'package:fluxer_app/party/play_times/play_reminder_presenter.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../desktop_toasts/support/fake_window_attention.dart';
import '../quiet_status/quiet_status_test_support.dart';
import 'support/play_times_support.dart';

const int _t0 = 1784000000;

class _User extends CurrentUserId {
  @override
  String? build() => 'a';

  @override
  void set(String? id) => state = id;
}

_User _user(ProviderContainer container) =>
    container.read(currentUserIdProvider.notifier) as _User;

class _Status extends Notifier<String> {
  @override
  String build() => 'online';

  // Driven like the app's own events; a setter would read as configuration.
  // ignore: use_setters_to_change_properties
  void set(String status) => state = status;
}

class _GameMode extends GameModeStateNotifier {
  @override
  GameModeState build() => const GameModeState();

  void turn({required bool on}) => state = GameModeState(
    sources: <GameModeSource>{if (on) GameModeSource.manual},
  );
}

class _Notifications extends NotificationPreferences {
  @override
  NotificationPreferencesState build() => const NotificationPreferencesState();

  void turn({required bool on}) =>
      state = state.copyWith(notificationsEnabled: on);
}

/// Records what the player got.
class _Presenter implements PlayReminderPresenter {
  /// 'notify m1,m2', 'sound', 'in app m1', 'missed m1,m2', 'cancel'.
  final List<String> log = <String>[];
  final List<bool> redacted = <bool>[];
  Completer<void>? hold;
  bool succeeds = true;
  bool throws = false;

  String _names(List<PlayReminder> due) =>
      due.map((PlayReminder reminder) => reminder.messageId).join(',');

  @override
  Future<bool> notify(
    List<PlayReminder> due, {
    required int nowUnix,
    required bool redacted,
  }) async {
    log.add('notify ${_names(due)}');
    this.redacted.add(redacted);
    await hold?.future;
    if (throws) {
      throw StateError('no notifications');
    }
    return succeeds;
  }

  @override
  void playSound() => log.add('sound');

  @override
  void showInApp(List<PlayReminder> due, {required int nowUnix}) =>
      log.add('in app ${_names(due)}');

  @override
  void showMissed(List<PlayReminder> missed) =>
      log.add('missed ${_names(missed)}');

  @override
  Future<void> cancel(int notificationId) async => log.add('cancel');
}

class _FakeTimer implements Timer {
  _FakeTimer(this.delay, this.onFire);

  final Duration delay;
  final void Function() onFire;

  @override
  bool isActive = true;

  @override
  void cancel() => isActive = false;

  @override
  int get tick => 0;
}

class _Harness {
  _Harness(this.container, this.clock, this.presenter, this.timers);

  final ProviderContainer container;
  final FakeClock clock;
  final _Presenter presenter;
  final List<_FakeTimer> timers;

  /// What keeps the binding running, as the shell does.
  late final ProviderSubscription<void> shell;

  List<_FakeTimer> get active => <_FakeTimer>[
    for (final _FakeTimer timer in timers)
      if (timer.isActive) timer,
  ];

  PlayRemindersNotifier get store =>
      container.read(playRemindersProvider.notifier);

  List<PlayReminder> get reminders => container.read(playRemindersProvider);

  void add(PlayReminder reminder) => expect(
    store.add(reminder, userId: store.userId),
    AddReminderResult.added,
  );

  void focus() => fakeAttention(container).set(WindowAttention.focused);

  void hide() => fakeAttention(container).set(WindowAttention.hidden);

  void signIn(String? id) => _user(container).set(id);

  /// An expired session or a sign-out from the app lock: only the flag goes,
  /// the user id stays set.
  void setAuthenticated({required bool value}) =>
      container.read(authStateProvider.notifier).setAuthenticated(value: value);

  /// Moves the clock to [unix] and lets the running timer fire, as the
  /// first tick after a sleep does.
  Future<void> tickAt(int unix) async {
    clock.setUnix(unix);
    final List<_FakeTimer> due = active;
    expect(due, hasLength(1), reason: 'one timer at a time');
    due.single
      ..isActive = false
      ..onFire();
    await settle();
  }

  /// What happened since the last call.
  List<String> take() {
    final List<String> log = List<String>.of(presenter.log);
    presenter.log.clear();
    return log;
  }
}

Future<void> settle() async {
  for (int i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

final NotifierProvider<_Status, String> _statusProvider =
    NotifierProvider<_Status, String>(_Status.new);

Future<_Harness> _start(
  FluxerDatabase database, {
  int now = _t0,
  bool supported = true,
  bool bind = true,
}) async {
  final FakeClock clock = FakeClock(utcFromUnix(now));
  final _Presenter presenter = _Presenter();
  final List<_FakeTimer> timers = <_FakeTimer>[];
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(database),
      instanceRuntimeConfigOverride(),
      currentUserIdProvider.overrideWith(_User.new),
      windowAttentionProvider.overrideWith(FakeWindowAttention.new),
      gameModeStateProvider.overrideWith(_GameMode.new),
      notificationPreferencesProvider.overrideWith(_Notifications.new),
      userSettingsStatusProvider.overrideWith(
        (Ref ref) => quietTestSettings(status: ref.watch(_statusProvider)),
      ),
      playRemindersSupportedProvider.overrideWithValue(supported),
      playReminderPresenterProvider.overrideWithValue(presenter),
      playTimeClockProvider.overrideWithValue(clock.now),
      playTimeOffsetProvider.overrideWithValue(utcOffset),
      playReminderTimerFactoryProvider.overrideWithValue((
        Duration delay,
        void Function() onFire,
      ) {
        final _FakeTimer timer = _FakeTimer(delay, onFire);
        timers.add(timer);
        return timer;
      }),
    ],
  );
  addTearDown(container.dispose);
  await container.read(localSettingsStoreProvider).load();
  container.read(authStateProvider.notifier).setAuthenticated(value: true);
  final _Harness harness = _Harness(container, clock, presenter, timers);
  if (bind) {
    harness.shell = container.listen(playReminderBindingProvider, (_, _) {});
    await settle();
  }
  return harness;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FluxerDatabase database;
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    database = openTestDatabase();
  });

  // Starts in 20 minutes, so it reminds in 10.
  const int target = _t0 + 1200;
  const int fire = target - kPlayReminderLeadSeconds;
  const int graceEnd = target + 300;
  final PlayReminder reminder = testReminder(targetUnix: target);

  test('no timer off the desktop', () async {
    final _Harness phone = await _start(database, supported: false);
    phone.add(reminder);
    await settle();
    expect(phone.timers, isEmpty);
  });

  test('no timer without reminders', () async {
    final _Harness empty = await _start(database);
    expect(empty.timers, isEmpty);
    empty.add(reminder);
    expect(empty.active.single.delay, const Duration(seconds: 30));
    empty.store.removeAll(userId: 'a');
    expect(empty.active, isEmpty);
  });

  test('notifies once behind a game, with one sound', () async {
    final _Harness h = await _start(database);
    h.add(reminder);
    await h.tickAt(fire - 5);
    expect(h.take(), isEmpty);
    expect(h.active.single.delay, const Duration(seconds: 5));
    await h.tickAt(fire);
    expect(h.take(), <String>['notify m1', 'sound']);
    expect(h.reminders.single.notified, isTrue);
    await h.tickAt(fire + 30);
    await h.tickAt(target);
    expect(h.take(), isEmpty);
    // Windows may have hidden it, so Party says it again when looked at,
    // and takes the notification back.
    h.focus();
    expect(h.take(), <String>['in app m1', 'cancel']);
    expect(h.reminders, isEmpty);
    expect(h.active, isEmpty);
  });

  test('in front, it only speaks inside Party', () async {
    final _Harness h = await _start(database);
    h
      ..focus()
      ..add(reminder);
    await h.tickAt(fire);
    expect(h.take(), <String>['in app m1']);
    expect(h.reminders, isEmpty);
  });

  test('does not replace a line the player has not read', () async {
    final _Harness h = await _start(database);
    h
      ..focus()
      ..add(reminder);
    h.container
        .read(toastProvider.notifier)
        .show(const FluxerToast(message: 'While in Game mode: 2 DMs'));
    await h.tickAt(fire);
    expect(h.take(), isEmpty);
    expect(h.reminders, hasLength(1), reason: 'kept until it was said');
    // The other line goes; nobody has to touch the window.
    final ToastEntry other = h.container.read(toastProvider).single;
    h.container.read(toastProvider.notifier).dismiss(other.id);
    await Future<void>.delayed(
      fluxerToastAnimationDuration +
          kPlayReminderNoticeGap +
          const Duration(milliseconds: 200),
    );
    expect(h.take(), <String>['in app m1']);
    expect(h.reminders, isEmpty);
  });

  test('a notified reminder that is never looked at is forgotten', () async {
    final _Harness h = await _start(database);
    h.add(reminder);
    await h.tickAt(fire);
    h.take();
    await h.tickAt(graceEnd + 1);
    // Not cancelled: it is the only trace in the notification centre.
    expect(h.take(), isEmpty);
    expect(h.reminders, isEmpty);
    expect(h.active, isEmpty);
  });

  test('restart before the moment, and after it', () async {
    final _Harness first = await _start(database, bind: false);
    first.add(reminder);
    await first.store.flush();
    first.container.dispose();

    final _Harness late = await _start(database, now: fire + 60);
    expect(late.take(), <String>['notify m1', 'sound']);
    // Party itself saves the mark at once: a crash or a quick exit after the
    // notification must not repeat it.
    late.container.dispose();

    final _Harness again = await _start(database, now: fire + 120);
    expect(again.take(), isEmpty, reason: 'already notified before');
  });

  group('sleep', () {
    test('across the moment', () async {
      final _Harness h = await _start(database);
      h.add(reminder);
      await h.tickAt(target + 100);
      expect(h.take(), <String>['notify m1', 'sound']);
    });

    test('past the grace: one line at the next focus, then gone', () async {
      final _Harness h = await _start(database);
      h
        ..add(reminder)
        ..add(testReminder(targetUnix: target + 1, messageId: 'm2'));
      await h.tickAt(graceEnd + 100);
      expect(h.take(), isEmpty);
      expect(h.reminders, hasLength(2), reason: 'kept until it was said');
      expect(h.active, isEmpty, reason: 'only waits for the window');
      h.focus();
      expect(h.take(), <String>['missed m1,m2']);
      expect(h.reminders, isEmpty);
      h
        ..hide()
        ..focus();
      expect(h.take(), isEmpty);
    });

    test('a missed line waits for the reminder that still helps', () async {
      final _Harness h = await _start(database);
      h.clock.setUnix(target - 5000);
      h
        ..add(testReminder(targetUnix: target - 1000, messageId: 'old'))
        ..add(reminder);
      // The PC slept: the old one is over, the other is due.
      h.clock.setUnix(fire);
      h.focus();
      expect(h.take(), <String>['in app m1']);
      expect(h.active.single.delay.inSeconds, kPlayReminderMissedHoldSeconds);
      await h.tickAt(h.clock.unix + kPlayReminderMissedHoldSeconds);
      expect(h.take(), <String>['missed old']);
      expect(h.active, isEmpty);
    });
  });

  test('a clock set back does not notify twice', () async {
    final _Harness h = await _start(database);
    h.add(reminder);
    await h.tickAt(fire);
    h.take();
    await h.tickAt(_t0 - 3600);
    await h.tickAt(fire);
    expect(h.take(), isEmpty);
  });

  test('several at once are one notification and one line', () async {
    final _Harness h = await _start(database);
    h
      ..add(reminder)
      ..add(testReminder(targetUnix: target, messageId: 'm2'));
    await h.tickAt(fire);
    expect(h.take(), <String>['notify m1,m2', 'sound']);
    // Taken back only when neither is left.
    h.store.remove(<String>{reminder.id}, userId: 'a');
    expect(h.take(), isEmpty);
    h.store.removeAll(userId: 'a');
    expect(h.take(), <String>['cancel']);
  });

  group('quiet modes hold it until Party is looked at', () {
    Future<void> held(
      FutureOr<void> Function(_Harness h) quiet,
      FutureOr<void> Function(_Harness h) loud,
    ) async {
      final _Harness h = await _start(database);
      h.add(reminder);
      await quiet(h);
      await h.tickAt(fire);
      expect(h.take(), isEmpty);
      // The mode ending is enough; no need to wait for the timer.
      await loud(h);
      await settle();
      expect(h.take(), <String>['notify m1', 'sound']);
    }

    test('Do Not Disturb', () async {
      await held(
        (_Harness h) => h.container.read(_statusProvider.notifier).set('dnd'),
        (_Harness h) =>
            h.container.read(_statusProvider.notifier).set('online'),
      );
    });

    test('Game mode with calls only', () async {
      void gameMode(_Harness h, {required bool on}) =>
          (h.container.read(gameModeStateProvider.notifier) as _GameMode).turn(
            on: on,
          );
      await held((_Harness h) {
        h.container
            .read(partySettingProvider(kGameModeLetThrough).notifier)
            .set(GameModeLetThrough.callsOnly);
        gameMode(h, on: true);
      }, (_Harness h) => gameMode(h, on: false));
    });

    test('notifications off', () async {
      void set(_Harness h, {required bool on}) =>
          (h.container.read(notificationPreferencesProvider.notifier)
                  as _Notifications)
              .turn(on: on);
      await held(
        (_Harness h) => set(h, on: false),
        (_Harness h) => set(h, on: true),
      );
    });

    test('held, then looked at', () async {
      final _Harness h = await _start(database);
      h.add(reminder);
      h.container.read(_statusProvider.notifier).set('dnd');
      await h.tickAt(fire);
      h.focus();
      expect(h.take(), <String>['in app m1']);
    });

    test('streamer mode redacts and stays silent', () async {
      final _Harness h = await _start(database);
      h.add(reminder);
      await h.container
          .read(streamerModeProvider.notifier)
          .setManualEnabled(value: true);
      await h.tickAt(fire);
      expect(h.take(), <String>['notify m1']);
      expect(h.presenter.redacted, <bool>[true]);
    });
  });

  for (final bool throws in <bool>[true, false]) {
    test('a failed notification (throws: $throws) is not repeated, '
        'but said on focus', () async {
      final _Harness h = await _start(database);
      h.presenter
        ..succeeds = false
        ..throws = throws;
      h.add(reminder);
      await h.tickAt(fire);
      await h.tickAt(fire + 30);
      expect(h.take(), <String>['notify m1']);
      expect(h.reminders.single.notified, isFalse);
      h.focus();
      expect(h.take(), <String>['in app m1']);
    });
  }

  group('while a notification is being shown', () {
    Future<_Harness> pending() async {
      final _Harness h = await _start(database);
      h.add(reminder);
      h.presenter.hold = Completer<void>();
      await h.tickAt(fire);
      expect(h.take(), <String>['notify m1']);
      return h;
    }

    test('cancelling takes it back without a sound', () async {
      final _Harness h = await pending();
      h.store.removeAll(userId: 'a');
      h.presenter.hold!.complete();
      await settle();
      expect(h.take(), <String>['cancel']);
      expect(h.active, isEmpty);
    });

    test('another check does not start a second one', () async {
      final _Harness h = await pending();
      await h.tickAt(fire + 30);
      expect(h.take(), isEmpty);
    });

    test('switching account neither plays nor loses the mark', () async {
      final _Harness h = await pending();
      h.signIn('b');
      h.presenter.hold!.complete();
      await settle();
      expect(h.take(), isEmpty);
      expect(h.reminders, isEmpty);
      h.signIn('a');
      await settle();
      expect(h.take(), isEmpty, reason: 'not notified a second time');
      expect(h.reminders.single.notified, isTrue);
    });
  });

  test('signed out with the user id still set, nothing comes', () async {
    final _Harness h = await _start(database);
    h.add(reminder);
    await settle();
    expect(h.active, hasLength(1));
    h.setAuthenticated(value: false);
    await settle();
    expect(h.reminders, isEmpty);
    expect(h.active, isEmpty);

    h.setAuthenticated(value: true);
    await settle();
    expect(h.reminders, <PlayReminder>[reminder]);
    expect(h.active, hasLength(1));
  });

  test('signed out after the shell is gone, the running timer shows '
      'nothing', () async {
    final _Harness h = await _start(database);
    h.add(reminder);
    await settle();
    h.shell.close();
    h.setAuthenticated(value: false);
    await h.tickAt(fire);
    expect(h.take(), isEmpty);
    expect(h.active, isEmpty);
  });

  test('set again for the same time after a cancel, it reminds', () async {
    final _Harness h = await _start(database);
    h
      ..add(reminder)
      ..store.removeAll(userId: 'a')
      ..add(reminder);
    await h.tickAt(fire);
    expect(h.take(), <String>['notify m1', 'sound']);
  });
}
