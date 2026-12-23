import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';

import 'support/message_reminders_support.dart';

final Provider<bool Function(Map<String, String>)> _tap =
    Provider<bool Function(Map<String, String>)>(
      (Ref ref) =>
          (Map<String, String> payload) =>
              handlePartyNotificationTap(ref, payload),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ProviderContainer container;
  late bool canOpen;
  late int listsOpened;

  setUp(() {
    useNoFallbackAccount();
    canOpen = true;
    listsOpened = 0;
    container = newContainer(
      clock: FakeClock(),
      overrides: [
        messageReminderOpenListProvider.overrideWithValue(() {
          if (canOpen) {
            listsOpened++;
          }
          return canOpen;
        }),
      ],
    );
    for (final String account in <String>[kMe, kOther]) {
      store(container, <MessageReminder>[
        reminderOf('1', stage: MessageReminderStage.notified),
        reminderOf('2', stage: MessageReminderStage.notified),
        reminderOf('3'),
      ], userId: account);
    }
  });

  bool tap(Map<String, String> payload) => container.read(_tap)(payload);
  Map<String, String> one(String messageId, {String account = kMe}) =>
      messageReminderPayload(<MessageReminder>[
        reminderOf(messageId),
      ], accountId: account);
  Map<String, String> several({String account = kMe}) => messageReminderPayload(
    <MessageReminder>[reminderOf('1'), reminderOf('2')],
    accountId: account,
  );

  test('one: drops the reminder and leaves the opening to the app', () {
    expect(tap(one('1')), isFalse);
    expect(idsOf(stateOf(container).reminders), <String>['2', '3']);
    expect(idsOf(storedIn(container)), <String>['2', '3']);
    expect(listsOpened, 0);
  });

  test('one of another account: drops it there', () {
    expect(tap(one('1', account: kOther)), isFalse);
    expect(idsOf(storedIn(container, userId: kOther)), <String>['2', '3']);
    expect(stateOf(container).reminders, hasLength(3));
  });

  test('one, before anyone is signed in', () {
    signOut(container);
    expect(tap(one('1')), isFalse);
    signIn(container, kMe);
    expect(idsOf(stateOf(container).reminders), <String>['2', '3']);
  });

  test('something else in the payload changes nothing', () {
    for (final Map<String, String> payload in <Map<String, String>>[
      one('x1'),
      one('1' * 21),
      one('1', account: ''),
      one('1', account: '../x'),
    ]) {
      expect(tap(payload), isFalse, reason: '$payload');
    }
    expect(storedIn(container), hasLength(3));
    expect(storedIn(container, userId: kOther), hasLength(3));
  });

  test('several: opens the list and marks them as shown', () {
    expect(tap(several()), isTrue);
    expect(listsOpened, 1);
    expect(
      <MessageReminderStage>[
        for (final String id in <String>['1', '2', '3'])
          stateOf(container).find(id)!.stage,
      ],
      <MessageReminderStage>[
        MessageReminderStage.shown,
        MessageReminderStage.shown,
        MessageReminderStage.waiting,
      ],
    );
  });

  test('several, with nothing to open the list on: the line follows', () {
    canOpen = false;
    expect(tap(several()), isTrue);
    expect(stateOf(container).find('1')!.stage, MessageReminderStage.notified);
  });

  test('several of another account: nothing', () {
    expect(tap(several(account: kOther)), isTrue);
    signOut(container);
    expect(tap(several()), isTrue);
    expect(listsOpened, 0);
  });

  test('other routes are as before', () {
    expect(tap(<String, String>{'channel_id': '5'}), isFalse);
    expect(tap(<String, String>{'party_route': 'something'}), isFalse);
  });
}
