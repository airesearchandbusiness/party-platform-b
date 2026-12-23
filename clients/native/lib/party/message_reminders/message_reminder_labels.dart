import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart' show DateUtils;
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_times.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

/// The words for reminder times, in the player's language and clock.
@immutable
final class MessageReminderLabels {
  const MessageReminderLabels({required this.l10n, required this.use12Hour});

  /// Follows the player's clock setting.
  factory MessageReminderLabels.watch(
    WidgetRef ref,
    FluxerLocalizations l10n,
  ) => MessageReminderLabels(
    l10n: l10n,
    use12Hour: ref.watch(use12HourTimeFormatProvider),
  );

  final FluxerLocalizations l10n;
  final bool use12Hour;

  String clock(DateTime local) =>
      formatUserTime(local, l10n.localeName, use12Hour: use12Hour);

  /// The menu item for [choice].
  String choice(MessageReminderChoice choice) => switch (choice.kind) {
    MessageReminderChoiceKind.afterGame => l10n.partyMessageReminderAfterGame,
    MessageReminderChoiceKind.minutes30 => l10n.partyMessageReminderInMinutes(
      30,
    ),
    MessageReminderChoiceKind.hours2 => l10n.partyMessageReminderInHours(2),
    MessageReminderChoiceKind.morning =>
      choice.isToday
          ? l10n.partyMessageReminderToday(clock(choice.dueAt))
          : l10n.partyMessageReminderTomorrow(clock(choice.dueAt)),
  };

  /// The clock time beside a choice that does not name it.
  String? choiceHint(MessageReminderChoice choice) => switch (choice.kind) {
    MessageReminderChoiceKind.minutes30 ||
    MessageReminderChoiceKind.hours2 => clock(choice.dueAt),
    MessageReminderChoiceKind.afterGame ||
    MessageReminderChoiceKind.morning => null,
  };

  /// What the player is told after choosing.
  String confirmation(MessageReminderChoice choice) => switch (choice.kind) {
    MessageReminderChoiceKind.afterGame =>
      l10n.partyMessageReminderSetAfterGame,
    MessageReminderChoiceKind.minutes30 || MessageReminderChoiceKind.hours2 =>
      l10n.partyMessageReminderSetAt(clock(choice.dueAt)),
    MessageReminderChoiceKind.morning =>
      choice.isToday
          ? l10n.partyMessageReminderSetToday(clock(choice.dueAt))
          : l10n.partyMessageReminderSetTomorrow(clock(choice.dueAt)),
  };

  /// When [reminder] comes: "Due", "Today at 21:40" or "When you stop
  /// playing, or after 23:10".
  String status(
    MessageReminder reminder, {
    required bool isDue,
    required DateTime now,
  }) {
    if (isDue) {
      return l10n.partyMessageReminderDue;
    }
    final DateTime due = DateTime.fromMillisecondsSinceEpoch(reminder.dueAtMs);
    if (reminder.trigger == MessageReminderTrigger.afterGame) {
      return l10n.partyMessageReminderAfterGameOrAt(clock(due));
    }
    final DateTime local = now.toLocal();
    if (DateUtils.isSameDay(due, local)) {
      return l10n.partyMessageReminderToday(clock(due));
    }
    if (DateUtils.isSameDay(
      due,
      DateTime(local.year, local.month, local.day + 1),
    )) {
      return l10n.partyMessageReminderTomorrow(clock(due));
    }
    // Only after the clock or time zone changed.
    return formatUserMediumDateTime(due, l10n.localeName, use12Hour: use12Hour);
  }
}
