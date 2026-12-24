import 'dart:async';

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_decision.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_game_watch.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import '../triage/support/triage_test_support.dart' show setPartySetting;
import 'support/binding_harness.dart';
import 'support/message_reminders_support.dart';

/// Holds the write to disk back.
class _SlowStore extends LocalSettingsStore {
  _SlowStore(super._database);

  Completer<void>? gate;

  /// Whether writes fail, and how many did. At most five, so that trying
  /// again for ever fails a test instead of hanging it.
  bool failWrites = false;
  int failedWrites = 0;

  @override
  void writeAccount<T>(
    AccountSettingKey<T> key,
    T value, {
    required String userId,
  }) {
    if (failWrites && failedWrites < 5) {
      failedWrites++;
      throw Exception('no');
    }
    super.writeAccount(key, value, userId: userId);
  }

  @override
  Future<void> flush() async {
    await super.flush();
    await gate?.future;
  }
}

/// When one line replaces another, two timers end at about the same moment:
/// one takes the old line away, the other shows the new one. This holds the
/// instant between them open.
class _GappedToast extends Toast {
  void leaveGap() => state = <ToastEntry>[];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FluxerDatabase database;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    useNoFallbackAccount();
    database = openTestDatabase();
  });

  Future<BindingHarness> start({
    List<MessageReminder> stored = const <MessageReminder>[],
    FakeClock? clock,
    bool isDesktop = true,
    bool hasGameDetection = true,
    bool bind = true,
    _SlowStore? slowStore,
  }) => BindingHarness.start(
    database: database,
    stored: stored,
    clock: clock,
    isDesktop: isDesktop,
    hasGameDetection: hasGameDetection,
    bind: bind,
    overrides: <Override>[
      if (slowStore != null)
        localSettingsStoreProvider.overrideWithValue(slowStore),
    ],
  );

  const List<List<String>> none = <List<String>>[];
  List<List<String>> once(List<String> ids) => <List<String>>[ids];

  group('a timed reminder', () {
    test('notifies once, at its time', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1'));
      await h.pass(30 * 60 - 1);
      expect(h.notified, none);
      await h.pass(1);
      expect(h.notified, once(<String>['1']));
      expect(h.stageOf('1'), MessageReminderStage.notified);
      await h.pass(3600);
      expect(h.notified, once(<String>['1']));
      expect(h.shown, none);
      expect(h.activeTimers, isEmpty);
    });

    test('set before a restart still comes', () async {
      final BindingHarness h = await start(
        stored: <MessageReminder>[reminderOf('1')],
      );
      await h.pass(30 * 60);
      expect(h.notified, once(<String>['1']));
    });

    test('due while Party was closed comes at the next start', () async {
      final BindingHarness h = await start(
        stored: <MessageReminder>[reminderOf('1', dueAtMs: kNow - kDay)],
      );
      expect(h.notified, once(<String>['1']));
    });

    test('comes late rather than never after sleep', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1'));
      await h.sleep(8 * kHour);
      expect(h.notified, once(<String>['1']));
    });

    test('is a line in Party once it was focused for 2 seconds', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1', dueAtMs: kNow + kMinute));
      await h.pass(59);
      await h.focus();
      await h.pass(1);
      expect(h.shown, none, reason: 'due, but Party just got the focus');
      await h.pass(1);
      expect(h.shown, once(<String>['1']));
      expect(h.stageOf('1'), MessageReminderStage.shown);
      expect(h.notified, none);
      expect(storedIn(h.container).single.stage, MessageReminderStage.shown);
      await h.pass(3600);
      expect(h.shown, hasLength(1));
    });

    test('a notified one shows on the next look, once', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1', dueAtMs: kNow));
      expect(h.notified, once(<String>['1']));
      await h.pass(600);
      await h.focus();
      await h.pass(2);
      expect(h.shown, once(<String>['1']));
      await h.hide();
      await h.focus();
      await h.pass(60);
      expect(h.shown, hasLength(1));
      expect(h.notified, hasLength(1));
    });

    test('a clicked notification brings no line as well', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1', dueAtMs: kNow));
      await h.focus();
      await h.pass(1);
      // What the click handler does.
      await h.remove('1');
      await h.pass(60);
      expect(h.shown, none);
    });

    test('several due at once share one notice', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1', dueAtMs: kNow + kMinute));
      await h.set(reminderOf('2', dueAtMs: kNow + kMinute));
      await h.set(reminderOf('3', dueAtMs: kNow + kHour));
      await h.pass(60);
      expect(h.notified, once(<String>['1', '2']));
      await h.focus();
      await h.pass(2);
      expect(h.shown, once(<String>['1', '2']));
    });
  });

  group('when I stop playing', () {
    Future<BindingHarness> inGame() async {
      final BindingHarness h = await start();
      await h.quiet(game: true);
      await h.focus();
      await h.set(afterGameOf('1'));
      await h.hide();
      await h.pass(60);
      return h;
    }

    test('comes 30 seconds after the game', () async {
      final BindingHarness h = await inGame();
      await h.pass(1200);
      expect(h.notified, none);
      expect(h.activeTimers, isEmpty, reason: 'the end is reported');
      await h.quiet();
      await h.pass(29);
      expect(h.notified, none);
      await h.pass(1);
      expect(h.notified, once(<String>['1']));
    });

    test('not for a short look at a browser', () async {
      final BindingHarness h = await inGame();
      await h.quiet();
      await h.pass(25);
      await h.quiet(game: true);
      await h.pass(1200);
      expect(h.notified, none);
      expect(h.shown, none);
    });

    test('not while the player lingers in Party', () async {
      final BindingHarness h = await start();
      await h.quiet(game: true);
      await h.focus();
      await h.set(afterGameOf('1'));
      await h.pass(60);
      // The detection times out behind Party.
      await h.quiet();
      expect(
        offerAfterGame(h.container.read(messageReminderGameWatchProvider)),
        isTrue,
      );
      await h.pass(600);
      expect(h.shown, none);
      await h.hide();
      await h.quiet(game: true);
      await h.pass(600);
      expect(h.notified, none);
      await h.quiet();
      await h.pass(30);
      expect(h.notified, once(<String>['1']));
    });

    test('is a line when the player goes straight to Party', () async {
      final BindingHarness h = await inGame();
      await h.focus();
      await h.pass(60);
      await h.quiet();
      await h.pass(30);
      expect(h.shown, once(<String>['1']));
      expect(h.notified, none);
    });

    test('turning the detection off mid-game leaves the 3 hours', () async {
      final BindingHarness h = await inGame();
      setPartySetting(h.container, kGameModeAutoFullScreen, false);
      await settle();
      expect(
        offerAfterGame(h.container.read(messageReminderGameWatchProvider)),
        isFalse,
      );
      await h.pass(3600);
      expect(h.notified, none);
      await h.pass(2 * 3600);
      expect(h.notified, once(<String>['1']));
    });

    test('the 3 hours never end in a detected game', () async {
      final BindingHarness h = await inGame();
      await h.pass(5 * 3600);
      expect(h.notified, none);
      await h.quiet();
      await h.pass(29);
      expect(h.notified, none);
      await h.pass(1);
      expect(h.notified, once(<String>['1']));
    });

    test('after 3 hours an Alt-Tab is still not the end', () async {
      final BindingHarness h = await inGame();
      await h.set(reminderOf('2', dueAtMs: kNow + kHour));
      await h.pass(4 * 3600);
      await h.quiet();
      await h.pass(10);
      await h.quiet(game: true);
      await h.pass(1200);
      expect(h.notified, none);
      expect(h.shown, none);
      await h.quiet();
      await h.pass(30);
      expect(h.notified, once(<String>['2', '1']));
    });

    test('comes after a restart without the game', () async {
      final BindingHarness h = await start(
        stored: <MessageReminder>[afterGameOf('1')],
      );
      await h.pass(29);
      expect(h.notified, none);
      await h.pass(1);
      expect(h.notified, once(<String>['1']));
    });

    test('waits for the game after a restart during it', () async {
      final BindingHarness h = await start(
        bind: false,
        stored: <MessageReminder>[afterGameOf('1')],
      );
      h.container.listen(partyOsQuietProvider, (_, _) {});
      await h.quiet(game: true);
      await h.mount();
      await h.pass(1200);
      expect(h.notified, none);
      await h.quiet();
      await h.pass(30);
      expect(h.notified, once(<String>['1']));
    });

    test('knows the game after the shell was rebuilt', () async {
      final BindingHarness h = await inGame();
      await h.unmount();
      await h.mount();
      await h.quiet();
      await h.pass(30);
      expect(h.notified, once(<String>['1']));
    });
  });

  group('quiet holds it until the next look', () {
    final Map<String, Future<void> Function(BindingHarness, {required bool on})>
    kinds = <String, Future<void> Function(BindingHarness, {required bool on})>{
      'Do Not Disturb': (BindingHarness h, {required bool on}) =>
          h.status(on ? 'dnd' : 'online'),
      'Game mode': (BindingHarness h, {required bool on}) => h.gameMode(on: on),
      'Windows quiet hours': (BindingHarness h, {required bool on}) =>
          h.quiet(osQuiet: on),
      'notifications off': (BindingHarness h, {required bool on}) =>
          h.notifications(on: !on),
      'a detected game': (BindingHarness h, {required bool on}) =>
          h.quiet(game: on),
      'streamer mode': (BindingHarness h, {required bool on}) async {
        await h.container
            .read(streamerModeProvider.notifier)
            .setManualEnabled(value: on);
        await settle();
      },
    };
    for (final MapEntry<
          String,
          Future<void> Function(BindingHarness, {required bool on})
        >
        kind
        in kinds.entries) {
      test(kind.key, () async {
        final BindingHarness h = await start();
        await kind.value(h, on: true);
        await h.set(reminderOf('1', dueAtMs: kNow));
        await h.pass(3600);
        expect(h.notified, none);
        expect(h.activeTimers, isEmpty, reason: 'only an event can help');
        await h.focus();
        await h.pass(2);
        expect(h.shown, once(<String>['1']), reason: 'still on');
      });

      test('${kind.key}, which ends', () async {
        final BindingHarness h = await start();
        await kind.value(h, on: true);
        await h.set(reminderOf('1', dueAtMs: kNow));
        expect(h.notified, none);
        await kind.value(h, on: false);
        // Only a game may be back in a moment.
        await h.pass(kind.key == 'a detected game' ? 30 : 0);
        expect(h.notified, once(<String>['1']));
      });
    }
  });

  test('a held reminder is reported as due when its time comes', () async {
    final BindingHarness h = await start();
    Set<String> due() => h.container.read(messageRemindersDueProvider);
    final MessageReminder timed = reminderOf('1');
    final MessageReminder afterGame = afterGameOf('2');
    await h.status('dnd');
    await h.quiet(game: true);
    await h.set(timed);
    await h.set(afterGame);
    await h.pass(30 * 60 - 1);
    expect(due(), isEmpty);
    await h.pass(1);
    expect(due(), <String>{timed.instanceKey});
    await h.quiet();
    await h.pass(30);
    expect(due(), <String>{timed.instanceKey, afterGame.instanceKey});
    expect(h.stageOf('1'), MessageReminderStage.waiting);
    expect(h.notified, none);
    signOut(h.container);
    await settle();
    expect(due(), isEmpty);
  });

  group('the line in Party', () {
    test('does not drop a line that is replacing another', () async {
      final BindingHarness h = await BindingHarness.start(
        database: database,
        overrides: <Override>[toastProvider.overrideWith(_GappedToast.new)],
      );
      await h.focus();
      const FluxerToast second = FluxerToast(message: 'second');
      final _GappedToast toasts =
          h.container.read(toastProvider.notifier) as _GappedToast
            ..show(const FluxerToast(message: 'first'));
      await h.set(reminderOf('1', dueAtMs: kNow));
      await h.pass(10);
      expect(h.shown, none);
      toasts.leaveGap();
      await settle();
      expect(h.shown, none, reason: 'the next line is on its way');
      toasts.show(second);
      await h.pass(10);
      expect(h.shown, none);
      expect(toastsOf(h.container), <FluxerToast>[second]);
      toasts.leaveGap();
      await settle();
      await h.pass(1);
      expect(h.shown, once(<String>['1']));
    });

    test('that fails is not tried again', () async {
      final BindingHarness h = await start();
      h.presenter.showError = Exception('no');
      await h.focus();
      await h.set(reminderOf('1', dueAtMs: kNow));
      await h.pass(60);
      await h.hide();
      await h.focus();
      await h.pass(60);
      expect(h.shown, once(<String>['1']));
      expect(h.stageOf('1'), MessageReminderStage.shown);
      expect(h.notified, none);
    });

    test('that cannot be stored is tried once, not for ever', () async {
      final _SlowStore broken = _SlowStore(() => database);
      final BindingHarness h = await start(slowStore: broken);
      await h.set(reminderOf('1', dueAtMs: kNow + kMinute));
      await h.focus();
      broken.failWrites = true;
      await h.pass(120);
      expect(broken.failedWrites, 1);
      expect(h.shown, none);
      expect(h.stageOf('1'), MessageReminderStage.waiting);
    });

    test('follows another line instead of replacing it', () async {
      final BindingHarness h = await start();
      await h.gameMode(on: true);
      await h.set(reminderOf('1', dueAtMs: kNow));
      await h.focus();
      const FluxerToast waited = FluxerToast(message: 'What waited');
      final Toast toasts = h.container.read(toastProvider.notifier)
        ..show(waited);
      await h.pass(10);
      expect(h.shown, none);
      expect(toastsOf(h.container), <FluxerToast>[waited]);
      expect(h.stageOf('1'), MessageReminderStage.waiting);
      toasts.hide(waited);
      await Future<void>.delayed(
        fluxerToastAnimationDuration + const Duration(milliseconds: 50),
      );
      await settle();
      await h.pass(2);
      expect(h.shown, once(<String>['1']));
    });

    test('waits for a line that came while it was stored', () async {
      final _SlowStore slow = _SlowStore(() => database);
      final BindingHarness h = await start(slowStore: slow);
      await h.focus();
      await h.pass(5);
      slow.gate = Completer<void>();
      await h.set(reminderOf('1', dueAtMs: kNow));
      const FluxerToast other = FluxerToast(message: 'other');
      final Toast toasts = h.container.read(toastProvider.notifier)
        ..show(other);
      slow.gate!.complete();
      slow.gate = null;
      await settle();
      expect(h.shown, none);
      toasts.hide(other);
      await Future<void>.delayed(
        fluxerToastAnimationDuration + const Duration(milliseconds: 50),
      );
      await settle();
      await h.pass(2);
      expect(h.shown, once(<String>['1']), reason: 'though stored as shown');
      await h.pass(60);
      expect(h.shown, hasLength(1));
    });

    test('a crash before it appears cannot show it twice', () async {
      final _SlowStore slow = _SlowStore(() => database);
      final BindingHarness h = await start(slowStore: slow);
      await h.focus();
      await h.pass(5);
      slow.gate = Completer<void>();
      await h.set(reminderOf('1', dueAtMs: kNow));
      expect(h.shown, none);

      final BindingHarness next = await start(clock: h.clock);
      expect(next.stageOf('1'), MessageReminderStage.shown);
      await next.focus();
      await next.pass(60);
      expect(next.shown, none);
      expect(next.notified, none);
    });

    test('goes with the account and with the shell', () async {
      final BindingHarness h = await start();
      await h.focus();
      await h.pass(5);
      await h.set(reminderOf('1', dueAtMs: kNow));
      expect(toastsOf(h.container), hasLength(1));
      signIn(h.container, kOther);
      await settle();
      await Future<void>.delayed(fluxerToastAnimationDuration * 2);
      expect(toastsOf(h.container), isEmpty);

      signIn(h.container, kMe);
      await settle();
      await h.set(reminderOf('2', dueAtMs: kNow));
      await h.pass(2);
      expect(toastsOf(h.container), hasLength(1));
      await h.unmount();
      await Future<void>.delayed(fluxerToastAnimationDuration * 2);
      expect(toastsOf(h.container), isEmpty);
    });
  });

  group('a notification that fails', () {
    for (final bool throws in <bool>[true, false]) {
      test(throws ? 'with an error' : 'with a no', () async {
        final BindingHarness h = await start();
        h.presenter
          ..notifyResult = false
          ..notifyError = throws ? Exception('no') : null;
        await h.set(reminderOf('1', dueAtMs: kNow));
        await h.hide();
        await h.pass(3600);
        expect(h.notified, hasLength(1), reason: 'not tried again');
        expect(h.stageOf('1'), MessageReminderStage.waiting);
        await h.focus();
        await h.pass(2);
        expect(h.shown, once(<String>['1']));
      });
    }
  });

  group('a deleted message', () {
    test('takes its reminder and its notification along', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1', dueAtMs: kNow));
      await h.deleted(<String>['1']);
      expect(stateOf(h.container).reminders, isEmpty);
      expect(h.presenter.cancelled, <int>[messageReminderNotificationId('1')]);
      expect(toastsOf(h.container), isEmpty);
    });

    test('also from before a restart', () async {
      final BindingHarness h = await start(
        stored: <MessageReminder>[
          reminderOf('1', stage: MessageReminderStage.notified),
        ],
      );
      await h.deleted(<String>['1']);
      expect(h.presenter.cancelled, <int>[messageReminderNotificationId('1')]);
    });

    test('in bulk; a shared notification goes with the last', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1', dueAtMs: kNow + kSecond));
      await h.set(reminderOf('2', dueAtMs: kNow + kSecond));
      await h.set(reminderOf('3', dueAtMs: kNow + kSecond));
      await h.pass(1);
      expect(h.notified, once(<String>['1', '2', '3']));
      await h.deleted(<String>['1', '2', '8']);
      expect(idsOf(stateOf(h.container).reminders), <String>['3']);
      expect(
        h.presenter.cancelled,
        isNot(contains(kMessageRemindersCombinedNotificationId)),
      );
      await h.deleted(<String>['3']);
      expect(
        h.presenter.cancelled,
        contains(kMessageRemindersCombinedNotificationId),
      );
    });

    test('with the same id in another channel does not count', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1'));
      await h.deleted(<String>['1'], channelId: '501');
      await h.deleted(<String>['1', '2'], channelId: '501');
      expect(idsOf(stateOf(h.container).reminders), <String>['1']);
    });
  });

  group('what changes while it waits', () {
    final Map<String, Future<void> Function(BindingHarness)> changes =
        <String, Future<void> Function(BindingHarness)>{
          'the reminder is removed': (BindingHarness h) => h.remove('1'),
          'another account signs in': (BindingHarness h) async =>
              signIn(h.container, kOther),
          'the player signs out': (BindingHarness h) async =>
              signOut(h.container),
          'the shell goes': (BindingHarness h) => h.unmount(),
        };
    for (final MapEntry<String, Future<void> Function(BindingHarness)> change
        in changes.entries) {
      test('${change.key} during the lookup before a notification', () async {
        final BindingHarness h = await start();
        h.presenter.placeGate = Completer<void>();
        await h.set(reminderOf('1', dueAtMs: kNow));
        await change.value(h);
        h.presenter.placeGate!.complete();
        await settle();
        expect(h.notified, none);
      });

      test('${change.key} while the notification is shown', () async {
        final BindingHarness h = await start();
        h.presenter.notifyGate = Completer<void>();
        await h.set(reminderOf('1', dueAtMs: kNow));
        expect(h.notified, hasLength(1));
        await change.value(h);
        h.presenter.notifyGate!.complete();
        await settle();
        for (final MessageReminder left in storedIn(h.container)) {
          expect(left.stage, MessageReminderStage.waiting);
        }
        expect(storedIn(h.container, userId: kOther), isEmpty);
        if (change.key == 'the reminder is removed') {
          expect(h.presenter.cancelled, <int>[
            messageReminderNotificationId('1'),
          ]);
        }
      });

      test('${change.key} while the line is stored', () async {
        final _SlowStore slow = _SlowStore(() => database);
        final BindingHarness h = await start(slowStore: slow);
        await h.focus();
        await h.pass(5);
        slow.gate = Completer<void>();
        await h.set(reminderOf('1', dueAtMs: kNow));
        await change.value(h);
        slow.gate!.complete();
        await settle();
        expect(h.shown, none);
        expect(toastsOf(h.container), isEmpty);
      });

      test('${change.key} during the lookup before the line', () async {
        final BindingHarness h = await start();
        await h.focus();
        await h.pass(5);
        h.presenter.placeGate = Completer<void>();
        await h.set(reminderOf('1', dueAtMs: kNow));
        await change.value(h);
        h.presenter.placeGate!.complete();
        await settle();
        expect(h.shown, none);
        expect(toastsOf(h.container), isEmpty);
      });
    }

    test('a game that starts during the lookup holds it', () async {
      final BindingHarness h = await start();
      h.presenter.placeGate = Completer<void>();
      await h.set(reminderOf('1', dueAtMs: kNow));
      await h.quiet(game: true);
      h.presenter.placeGate!.complete();
      await settle();
      expect(h.notified, none);
      await h.quiet();
      await h.pass(30);
      expect(h.notified, once(<String>['1']));
    });
  });

  group('costs nothing', () {
    test('without reminders, and after they are gone', () async {
      final BindingHarness h = await start();
      expect(h.activeTimers, isEmpty);
      await h.set(reminderOf('1'));
      expect(h.activeTimers, hasLength(1));
      await h.remove('1');
      expect(h.activeTimers, isEmpty);
    });

    test('without a shell', () async {
      final BindingHarness h = await start();
      await h.set(reminderOf('1'));
      await h.unmount();
      expect(h.activeTimers, isEmpty);
      await h.quiet(game: true);
      await h.focus();
      expect(h.activeTimers, isEmpty);
    });

    test('on a phone', () async {
      final BindingHarness h = await start(
        isDesktop: false,
        stored: <MessageReminder>[reminderOf('1', dueAtMs: kNow)],
      );
      expect(h.activeTimers, isEmpty);
      expect(h.notified, none);
      expect(h.container.read(messageRemindersProvider.exists), isFalse);
    });
  });

  test('macOS and Linux have times, but no "When I stop playing"', () async {
    final BindingHarness h = await start(hasGameDetection: false);
    expect(
      offerAfterGame(h.container.read(messageReminderGameWatchProvider)),
      isFalse,
    );
    await h.set(reminderOf('1', dueAtMs: kNow + kMinute));
    await h.pass(60);
    expect(h.notified, once(<String>['1']));
  });
}
