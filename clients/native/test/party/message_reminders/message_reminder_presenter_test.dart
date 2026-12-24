import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    hide Message;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_opener.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../desktop_toasts/support/fake_windows_notifications.dart';
import 'support/message_reminders_support.dart';
import 'support/seed.dart';

final FakeWindowsNotifications _plugin = FakeWindowsNotifications();

const String _generic = 'You asked to be reminded of a message';

void main() {
  late FluxerDatabase database;
  late ProviderContainer container;
  late List<String> fetched;
  late int listsOpened;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterLocalNotificationsPlatform.instance = _plugin;
  });

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    useNoFallbackAccount();
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    _plugin.reset();
    fetched = <String>[];
    listsOpened = 0;
    database = openTestDatabase();
    container = newContainer(
      clock: FakeClock(),
      database: database,
      overrides: [
        messageReminderFetchProvider.overrideWithValue(({
          required String channelId,
          required String messageId,
        }) async {
          fetched.add(messageId);
          return Message(
            id: messageId,
            channelId: channelId,
            authorId: '42',
            authorName: 'Mira',
            content: 'secret',
            timestamp: DateTime.utc(2026),
          );
        }),
        messageReminderNavigateProvider.overrideWithValue(
          (_) => Future<void>.value(),
        ),
        messageReminderOpenListProvider.overrideWithValue(() {
          listsOpened++;
          return true;
        }),
      ],
    );
  });
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  MessageReminderPresenter presenter() =>
      container.read(messageReminderPresenterProvider);

  Future<FakeShown> notify(List<MessageReminder> due) async {
    expect(
      await presenter().notify(
        due,
        accountId: kMe,
        place: due.length == 1
            ? await presenter().lookUpPlace(due.single)
            : null,
      ),
      isTrue,
    );
    return _plugin.shown.single;
  }

  Map<String, String> payloadOf(FakeShown shown) =>
      (jsonDecode(shown.payload!) as Map<String, Object?>)
          .cast<String, String>();

  MessageReminder dm() => reminderOf('1', channelId: '600', guildId: null);

  test('one silent notification that leads to the message', () async {
    await seedChannel(database);
    final FakeShown shown = await notify(<MessageReminder>[reminderOf('1')]);
    expect(shown.id, messageReminderNotificationId('1'));
    expect(shown.title, 'Reminder');
    expect(shown.body, '$_generic in #raid-plans (Night Raiders)');
    expect(shown.details!.audio!.isSilent, isTrue);
    expect(payloadOf(shown), <String, String>{
      'party_route': 'message_reminder',
      'target_user_id': kMe,
      'channel_id': '500',
      'message_id': '1',
      'guild_id': '700',
    });
    expect(
      resolvePushNotificationPath(payloadOf(shown)),
      '/channels/700/500/1',
    );
    await presenter().cancel(<int>{shown.id});
    expect(_plugin.cancelled, <int>[shown.id]);
  });

  test('a direct message leads to the chat', () async {
    await seedDm(database, name: 'Mira');
    final FakeShown shown = await notify(<MessageReminder>[dm()]);
    expect(shown.body, '$_generic in your chat with Mira');
    expect(payloadOf(shown), isNot(contains('guild_id')));
    expect(
      resolvePushNotificationPath(payloadOf(shown)),
      '/channels/@me/600/1',
    );
  });

  test('names no place it does not know', () async {
    expect((await notify(<MessageReminder>[reminderOf('1')])).body, _generic);
    _plugin.reset();
    expect((await notify(<MessageReminder>[dm()])).body, _generic);
    _plugin.reset();
    await seedDm(database);
    expect((await notify(<MessageReminder>[dm()])).body, _generic);
  });

  test('streamer mode names nobody, also when it came on late', () async {
    await seedChannel(database);
    final MessageReminder reminder = reminderOf('1');
    final MessageReminderPlace? place = await presenter().lookUpPlace(reminder);
    expect(place, isNotNull);
    await container
        .read(streamerModeProvider.notifier)
        .setManualEnabled(value: true);
    presenter().showInApp(
      <MessageReminder>[reminder],
      accountId: kMe,
      place: place,
    );
    expect(toastsOf(container).single.message, _generic);
    await presenter().notify(
      <MessageReminder>[reminder],
      accountId: kMe,
      place: place,
    );
    expect(_plugin.shown.single.body, _generic);
    expect(await presenter().lookUpPlace(reminder), isNull);
  });

  test('several name only the account', () async {
    final FakeShown shown = await notify(<MessageReminder>[
      for (final String id in <String>['1', '2', '3']) reminderOf(id),
    ]);
    expect(shown.id, kMessageRemindersCombinedNotificationId);
    expect(shown.body, '3 message reminders are due');
    expect(payloadOf(shown), <String, String>{
      'party_route': 'message_reminder',
      'target_user_id': kMe,
    });
  });

  test('a notification that cannot be shown says so', () async {
    _plugin.failShows = true;
    bool shown = false;
    try {
      shown = await presenter().notify(
        <MessageReminder>[reminderOf('1')],
        accountId: kMe,
        place: null,
      );
    } on Object {
      // Also an answer the binding understands.
    }
    expect(shown, isFalse);
  });

  test('the line in Party opens the message', () {
    presenter().showInApp(
      <MessageReminder>[reminderOf('1')],
      accountId: kMe,
      place: const MessageReminderChatPlace('Mira'),
    );
    final FluxerToast toast = toastsOf(container).single;
    expect(toast.message, '$_generic in your chat with Mira');
    expect(toast.duration, const Duration(seconds: 10));
    expect(toast.action!.label, testL10n.partyMessageReminderShowMessage);
    toast.action!.onPressed();
    expect(fetched, <String>['1']);
    expect(_plugin.shown, isEmpty);
  });

  test('the line for several opens the list', () {
    presenter().showInApp(
      <MessageReminder>[reminderOf('1'), reminderOf('2')],
      accountId: kMe,
      place: null,
    );
    final FluxerToast toast = toastsOf(container).single;
    expect(toast.message, '2 message reminders are due');
    expect(toast.action!.label, testL10n.partyMessageReminderShowList);
    toast.action!.onPressed();
    expect(listsOpened, 1);
  });

  test('its button does nothing for another account', () {
    for (final List<MessageReminder> due in <List<MessageReminder>>[
      <MessageReminder>[reminderOf('1')],
      <MessageReminder>[reminderOf('1'), reminderOf('2')],
    ]) {
      signIn(container, kMe);
      final FluxerToast toast = presenter().showInApp(
        due,
        accountId: kMe,
        place: null,
      );
      signIn(container, kOther);
      toast.action!.onPressed();
      signOut(container);
      toast.action!.onPressed();
    }
    expect(fetched, isEmpty);
    expect(listsOpened, 0);
  });
}
