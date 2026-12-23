import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_times.dart';

void main() {
  MessageReminderChoice morning(DateTime now) =>
      messageReminderChoice(MessageReminderChoiceKind.morning, now);

  test('the choices, in order', () {
    final DateTime now = DateTime(2026, 7, 15, 21, 10);
    expect(<MessageReminderChoiceKind>[
      for (final MessageReminderChoice choice in messageReminderChoices(
        now,
        offerAfterGame: true,
      ))
        choice.kind,
    ], MessageReminderChoiceKind.values);
    final List<MessageReminderChoice> without = messageReminderChoices(
      now,
      offerAfterGame: false,
    );
    expect(
      <DateTime>[
        for (final MessageReminderChoice choice in without) choice.dueAt,
      ],
      <DateTime>[
        DateTime(2026, 7, 15, 21, 40),
        DateTime(2026, 7, 15, 23, 10),
        DateTime(2026, 7, 16, 10),
      ],
    );
    expect(
      without.every(
        (MessageReminderChoice c) => c.trigger == MessageReminderTrigger.time,
      ),
      isTrue,
    );
  });

  test('"When I stop playing" falls back after 3 hours', () {
    final MessageReminderChoice choice = messageReminderChoice(
      MessageReminderChoiceKind.afterGame,
      DateTime(2026, 7, 15, 21, 10),
    );
    expect(choice.trigger, MessageReminderTrigger.afterGame);
    expect(choice.dueAt, DateTime(2026, 7, 16, 0, 10));
  });

  test('before 04:00 the morning is still today', () {
    expect(
      morning(DateTime(2026, 7, 16, 3, 59)).dueAt,
      DateTime(2026, 7, 16, 10),
    );
    expect(morning(DateTime(2026, 7, 16, 3, 59)).isToday, isTrue);
    expect(morning(DateTime(2026, 7, 16, 4)).dueAt, DateTime(2026, 7, 17, 10));
    expect(morning(DateTime(2026, 7, 16, 4)).isToday, isFalse);
    expect(
      morning(DateTime(2026, 7, 16, 23, 59)).dueAt,
      DateTime(2026, 7, 17, 10),
    );
  });

  // The day and hour are asserted, so these hold in any time zone, but only
  // a machine in a zone with daylight saving time runs them on a 23- or
  // 25-hour day.
  test('it is 10:00 on the next calendar day', () {
    for (final (DateTime now, int month, int day) in <(DateTime, int, int)>[
      (DateTime(2026, 7, 31, 20), 8, 1),
      (DateTime(2026, 12, 31, 20), 1, 1),
      (DateTime(2028, 2, 28, 20), 2, 29),
      (DateTime(2027, 2, 28, 20), 3, 1),
      (DateTime(2026, 3, 28, 20), 3, 29),
      (DateTime(2026, 10, 24, 20), 10, 25),
      (DateTime(2026, 3, 7, 20), 3, 8),
      (DateTime(2026, 10, 31, 20), 11, 1),
    ]) {
      final DateTime due = morning(now).dueAt;
      expect(
        (due.month, due.day, due.hour, due.minute),
        (month, day, 10, 0),
        reason: '$now',
      );
    }
  });
}
