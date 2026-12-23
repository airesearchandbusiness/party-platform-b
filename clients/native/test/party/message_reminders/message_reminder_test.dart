import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';

import 'support/message_reminders_support.dart';

void main() {
  Map<String, Object?> wrap(List<Object?> items) => <String, Object?>{
    'v': 1,
    'items': items,
  };

  test('reads back what it wrote, by due time', () {
    final MessageReminder later = reminderOf('2', dueAtMs: kNow + kHour);
    final MessageReminder sooner = afterGameOf(
      '1',
      dueAtMs: kNow + kMinute,
    ).copyWith(stage: MessageReminderStage.notified);
    final MessageReminder dm = reminderOf('3', guildId: null, dueAtMs: kNow);
    expect(
      decodeMessageReminders(
        encodeMessageReminders(<MessageReminder>[later, sooner, dm]),
      ),
      <MessageReminder>[dm, sooner, later],
    );
    expect(dm.toJson(), isNot(contains('guildId')));
  });

  test('stores ids and times only', () {
    expect(reminderOf('1').toJson().keys.toSet(), <String>{
      'channelId',
      'messageId',
      'guildId',
      'trigger',
      'dueAtMs',
      'createdAtMs',
      'stage',
    });
    expect('${reminderOf('123456')}', isNot(contains('123456')));
  });

  test('drops only the items that do not fit', () {
    Map<String, Object?> item(Map<String, Object?> change) => <String, Object?>{
      ...reminderOf('9').toJson(),
      ...change,
    };
    final List<Object?> bad = <Object?>[
      null,
      7,
      'text',
      <Object?>[],
      item(<String, Object?>{'messageId': ''}),
      item(<String, Object?>{'messageId': 'm1'}),
      item(<String, Object?>{'messageId': 5}),
      item(<String, Object?>{'messageId': '1' * 21}),
      item(<String, Object?>{'channelId': null}),
      item(<String, Object?>{'guildId': '../x'}),
      item(<String, Object?>{'trigger': 'monthly'}),
      item(<String, Object?>{'stage': 'gone'}),
      item(<String, Object?>{'dueAtMs': '5'}),
      item(<String, Object?>{'dueAtMs': -1}),
      item(<String, Object?>{'dueAtMs': 9000000000000000}),
      item(<String, Object?>{'createdAtMs': null}),
    ];
    for (final Object? one in bad) {
      expect(
        idsOf(
          decodeMessageReminders(
            wrap(<Object?>[one, reminderOf('1').toJson()]),
          ),
        ),
        <String>['1'],
        reason: '$one',
      );
    }
  });

  test('keeps the first of two for one message', () {
    final List<MessageReminder> read = decodeMessageReminders(
      wrap(<Object?>[
        reminderOf('1').toJson(),
        reminderOf('1', dueAtMs: kNow).toJson(),
      ]),
    );
    expect(read, <MessageReminder>[reminderOf('1')]);
  });

  test('anything else reads as empty', () {
    for (final Map<String, Object?> json in <Map<String, Object?>>[
      <String, Object?>{},
      <String, Object?>{'v': 1},
      <String, Object?>{'v': 1, 'items': 'x'},
      <String, Object?>{
        'v': 2,
        'items': <Object?>[reminderOf('1').toJson()],
      },
    ]) {
      expect(decodeMessageReminders(json), isEmpty, reason: '$json');
    }
  });

  test('never reads more than the limit', () {
    expect(
      decodeMessageReminders(
        wrap(<Object?>[for (int i = 0; i < 40; i++) reminderOf('$i').toJson()]),
      ),
      hasLength(kMessageRemindersMax),
    );
  });

  test('forgets a shown one after 7 days, and no other', () {
    final List<MessageReminder> all = <MessageReminder>[
      for (final MessageReminderStage stage in MessageReminderStage.values)
        reminderOf('${stage.index}', dueAtMs: kNow, stage: stage),
    ];
    expect(
      pruneMessageReminders(all, nowMs: kNow + 7 * kDay - 1),
      hasLength(3),
    );
    expect(idsOf(pruneMessageReminders(all, nowMs: kNow + 7 * kDay)), <String>[
      '0',
      '1',
    ]);
  });
}
