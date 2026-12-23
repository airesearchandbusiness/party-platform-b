import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';

/// "When I stop playing" is due after this long even if Party saw no game
/// end, so it cannot be lost.
const Duration kAfterGameFallback = Duration(hours: 3);

/// The hour of the "tomorrow" choice.
const int kMessageReminderMorningHour = 10;

/// Before this hour the player has not slept yet, so the next morning is
/// still today.
const int kMessageReminderNightEndsHour = 4;

/// The four choices, in menu order.
enum MessageReminderChoiceKind { afterGame, minutes30, hours2, morning }

/// One choice of the menu.
@immutable
final class MessageReminderChoice {
  const MessageReminderChoice({
    required this.kind,
    required this.dueAt,
    this.isToday = false,
  });

  final MessageReminderChoiceKind kind;

  /// The due time, local. For [MessageReminderChoiceKind.afterGame] the
  /// fallback.
  final DateTime dueAt;

  /// For [MessageReminderChoiceKind.morning]: it is today's.
  final bool isToday;

  MessageReminderTrigger get trigger =>
      kind == MessageReminderChoiceKind.afterGame
      ? MessageReminderTrigger.afterGame
      : MessageReminderTrigger.time;

  @override
  bool operator ==(Object other) =>
      other is MessageReminderChoice &&
      other.kind == kind &&
      other.dueAt == dueAt &&
      other.isToday == isToday;

  @override
  int get hashCode => Object.hash(kind, dueAt, isToday);

  @override
  String toString() => 'MessageReminderChoice(${kind.name}, $dueAt)';
}

/// The due time of [kind] when chosen at [nowLocal].
MessageReminderChoice messageReminderChoice(
  MessageReminderChoiceKind kind,
  DateTime nowLocal,
) {
  switch (kind) {
    case MessageReminderChoiceKind.afterGame:
      return MessageReminderChoice(
        kind: kind,
        dueAt: nowLocal.add(kAfterGameFallback),
      );
    case MessageReminderChoiceKind.minutes30:
      return MessageReminderChoice(
        kind: kind,
        dueAt: nowLocal.add(const Duration(minutes: 30)),
      );
    case MessageReminderChoiceKind.hours2:
      return MessageReminderChoice(
        kind: kind,
        dueAt: nowLocal.add(const Duration(hours: 2)),
      );
    case MessageReminderChoiceKind.morning:
      final bool isToday = nowLocal.hour < kMessageReminderNightEndsHour;
      return MessageReminderChoice(
        kind: kind,
        // Calendar fields, not 24 hours: a day can be 23 or 25 hours long.
        dueAt: DateTime(
          nowLocal.year,
          nowLocal.month,
          nowLocal.day + (isToday ? 0 : 1),
          kMessageReminderMorningHour,
        ),
        isToday: isToday,
      );
  }
}

/// What the menu offers at [nowLocal].
List<MessageReminderChoice> messageReminderChoices(
  DateTime nowLocal, {
  required bool offerAfterGame,
}) => <MessageReminderChoice>[
  for (final MessageReminderChoiceKind kind in MessageReminderChoiceKind.values)
    if (offerAfterGame || kind != MessageReminderChoiceKind.afterGame)
      messageReminderChoice(kind, nowLocal),
];
