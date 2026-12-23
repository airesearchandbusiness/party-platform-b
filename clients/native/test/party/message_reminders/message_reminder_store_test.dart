import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import 'support/message_reminders_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeClock clock;
  late FluxerDatabase database;
  late ProviderContainer container;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    useNoFallbackAccount();
    clock = FakeClock();
    database = openTestDatabase();
    container = newContainer(clock: clock, database: database);
  });

  void fill() {
    for (int i = 0; i < kMessageRemindersMax; i++) {
      notifierOf(container).set(reminderOf('$i'), accountId: kMe);
    }
  }

  test('keeps each account its own', () {
    notifierOf(container).set(reminderOf('1'), accountId: kMe);
    signIn(container, kOther);
    expect(stateOf(container).accountId, kOther);
    expect(stateOf(container).reminders, isEmpty);
    notifierOf(container).set(reminderOf('2'), accountId: kOther);
    signIn(container, kMe);
    expect(idsOf(stateOf(container).reminders), <String>['1']);
    expect(idsOf(storedIn(container, userId: kOther)), <String>['2']);
  });

  test('is empty when signed out, though the user id is still set', () {
    notifierOf(container).set(reminderOf('1'), accountId: kMe);
    signOut(container);
    expect(container.read(currentUserIdProvider), kMe);
    expect(stateOf(container).isSignedIn, isFalse);
    expect(stateOf(container).reminders, isEmpty);
    expect(idsOf(storedIn(container)), <String>['1'], reason: 'stays stored');
  });

  test('changes for an account that is gone do nothing', () {
    final MessageReminder reminder = reminderOf('1');
    notifierOf(container)
      ..set(reminder, accountId: kMe)
      ..remove(<String>{'1'}, accountId: kMe);
    signOut(container);
    notifierOf(container).restore('1', previous: reminder, accountId: kMe);
    expect(storedIn(container), isEmpty);

    signIn(container, kOther);
    notifierOf(container).restore('1', previous: reminder, accountId: kMe);
    expect(
      notifierOf(container).set(reminder, accountId: kMe),
      isA<MessageReminderAccountChanged>(),
    );
    expect(storedIn(container), isEmpty);
    expect(storedIn(container, userId: kOther), isEmpty);
  });

  test('a message has one; Undo brings the earlier one back', () {
    final MessageReminder first = reminderOf('1');
    final MessageReminder second = reminderOf(
      '1',
      dueAtMs: kNow + kHour,
      createdAtMs: kNow + 1,
    );
    notifierOf(container).set(first, accountId: kMe);
    final SetMessageReminderResult result = notifierOf(
      container,
    ).set(second, accountId: kMe);
    expect((result as MessageReminderWasSet).previous, first);
    expect(stateOf(container).reminders, <MessageReminder>[second]);
    notifierOf(container).restore('1', previous: first, accountId: kMe);
    expect(stateOf(container).reminders, <MessageReminder>[first]);
    notifierOf(container).restore('1', previous: null, accountId: kMe);
    expect(stateOf(container).reminders, isEmpty);
  });

  test('a full list takes no more, but still replaces', () {
    fill();
    expect(
      notifierOf(container).set(reminderOf('99'), accountId: kMe),
      isA<MessageRemindersFull>(),
    );
    expect(
      notifierOf(
        container,
      ).set(reminderOf('3', dueAtMs: kNow + 1), accountId: kMe),
      isA<MessageReminderWasSet>(),
    );
    expect(stateOf(container).reminders, hasLength(kMessageRemindersMax));
    expect(stateOf(container).reminders.first.messageId, '3');
  });

  test('Undo of a removal does not go over the limit', () {
    fill();
    final MessageReminder gone = stateOf(container).find('3')!;
    notifierOf(container)
      ..remove(<String>{'3'}, accountId: kMe)
      ..set(reminderOf('99'), accountId: kMe)
      ..restore('3', previous: gone, accountId: kMe);
    expect(stateOf(container).reminders, hasLength(kMessageRemindersMax));
    expect(stateOf(container).find('3'), isNull);
  });

  test('a stage only moves forward', () {
    notifierOf(container)
      ..set(reminderOf('1'), accountId: kMe)
      ..advanceStage(
        <String>{'1', '2'},
        MessageReminderStage.shown,
        accountId: kMe,
      )
      ..advanceStage(
        <String>{'1'},
        MessageReminderStage.notified,
        accountId: kMe,
      );
    expect(
      stateOf(container).reminders.single.stage,
      MessageReminderStage.shown,
    );
  });

  test('removes only in the named channel', () {
    notifierOf(container)
      ..set(reminderOf('1'), accountId: kMe)
      ..remove(<String>{'1'}, accountId: kMe, channelId: '501');
    expect(stateOf(container).reminders, hasLength(1));
    notifierOf(
      container,
    ).remove(<String>{'1'}, accountId: kMe, channelId: '500');
    expect(stateOf(container).reminders, isEmpty);
  });

  test('a change that changes nothing tells nobody', () {
    notifierOf(container).set(reminderOf('1'), accountId: kMe);
    int changes = 0;
    container.listen(messageRemindersProvider, (_, _) => changes++);
    notifierOf(container)
      ..set(reminderOf('1'), accountId: kMe)
      ..remove(<String>{'7'}, accountId: kMe)
      ..advanceStage(
        <String>{'1'},
        MessageReminderStage.waiting,
        accountId: kMe,
      );
    expect(changes, 0);
  });

  test('a newer format is left alone until the player adds one', () {
    final Map<String, Object?> newer = <String, Object?>{'v': 2, 'x': 1};
    container
        .read(localSettingsStoreProvider)
        .writeAccount(kPartyMessageRemindersKey, newer, userId: kMe);
    Object? row() => container
        .read(localSettingsStoreProvider)
        .readAccount(kPartyMessageRemindersKey, userId: kMe);
    notifierOf(container)
      ..remove(<String>{'1'}, accountId: kMe)
      ..removeStored('1', accountId: kMe);
    expect(stateOf(container).reminders, isEmpty);
    expect(row(), newer);
    notifierOf(container).set(reminderOf('1'), accountId: kMe);
    expect(idsOf(storedIn(container)), <String>['1']);
  });

  test('removes one from an account that is not signed in', () {
    store(container, <MessageReminder>[
      reminderOf('1'),
      reminderOf('2'),
    ], userId: kOther);
    notifierOf(container).removeStored('1', accountId: kOther);
    expect(idsOf(storedIn(container, userId: kOther)), <String>['2']);
    expect(stateOf(container).accountId, kMe);
  });

  test('survives a restart, as reminders of an earlier run', () async {
    await container.read(localSettingsStoreProvider).load();
    final MessageReminder old = reminderOf(
      '3',
      dueAtMs: kNow - 7 * kDay,
      stage: MessageReminderStage.shown,
    );
    store(container, <MessageReminder>[old]);
    notifierOf(container).set(reminderOf('1'), accountId: kMe);
    expect(stateOf(container).loadedIds, isEmpty);
    await notifierOf(container).flush();

    final ProviderContainer next = newContainer(
      clock: clock,
      database: database,
      account: null,
    );
    await next.read(localSettingsStoreProvider).load();
    signIn(next, kMe);
    expect(stateOf(next).reminders, <MessageReminder>[reminderOf('1')]);
    expect(stateOf(next).loadedIds, <String>{reminderOf('1').instanceKey});
  });
}
