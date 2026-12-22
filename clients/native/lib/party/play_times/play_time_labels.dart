// Every text this package shows for a time. The clock format and the current
// time always come from the caller.

import 'package:fluxer_app/features/chat/utils/messages/markdown_timestamp_format.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/play_times/play_time_choices.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/shared/utils/relative_time.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';
import 'package:intl/intl.dart';

/// Formats times for one language, clock format and zone.
class PlayTimeLabels {
  const PlayTimeLabels({
    required this.l10n,
    required this.use12Hour,
    required this.offsetAt,
  });

  final FluxerLocalizations l10n;
  final bool use12Hour;
  final UtcOffsetAt offsetAt;

  /// "21:00" or "9:00 PM".
  String clock(int unixSeconds) => formatUserTime(
    playTimeWallClock(unixSeconds, offsetAt),
    l10n.localeName,
    use12Hour: use12Hour,
  );

  /// The full date and time, as the message will show it.
  String full(int unixSeconds) => formatMarkdownTimestamp(
    playTimeWallClock(unixSeconds, offsetAt),
    'F',
    l10n,
    use12Hour: use12Hour,
  );

  /// The full date and time and how far away it is.
  String preview(int unixSeconds, {required DateTime now}) =>
      l10n.partyPlayTimePreview(
        full(unixSeconds),
        relativeTimestamp(utcFromUnix(unixSeconds), l10n, now: now),
      );

  /// "Today", "Tomorrow" or the full date.
  String day(CivilTime day, {required DateTime now}) {
    final int days = CivilTime.at(now, offsetAt).daysUntil(day);
    return switch (days) {
      0 => l10n.partyPlayTimeToday,
      1 => l10n.partyPlayTimeTomorrow,
      _ => formatUserFullDate(day.asUtcFields, l10n.localeName),
    };
  }

  /// "Tomorrow, 21:00", "Friday, 21:00" or "Fri, Jan 9, 21:00": short enough
  /// for one line beside a button.
  String short(int unixSeconds, {required DateTime now}) {
    final CivilTime then = CivilTime.at(utcFromUnix(unixSeconds), offsetAt);
    final int days = CivilTime.at(now, offsetAt).daysUntil(then);
    final String name = switch (days) {
      0 => l10n.partyPlayTimeToday,
      1 => l10n.partyPlayTimeTomorrow,
      // Within the week the name alone says which day.
      >= 2 && < 7 => DateFormat.EEEE(l10n.localeName).format(then.asUtcFields),
      _ => DateFormat.MMMEd(l10n.localeName).format(then.asUtcFields),
    };
    return l10n.partyPlayTimeDayAndClock(name, clock(unixSeconds));
  }

  /// An evening time in the player's own format, as an example to type.
  String get clockExample =>
      playClockInput((hour: 21, minute: 30), use12Hour: use12Hour);

  /// "Tonight, 20:00" on a quick choice.
  String quickChoice(QuickPlayTime choice) => switch (choice.kind) {
    QuickPlayTimeKind.inThirtyMinutes => l10n.partyPlayTimeInMinutes(30),
    QuickPlayTimeKind.inOneHour => l10n.partyPlayTimeInHours(1),
    QuickPlayTimeKind.tonight => l10n.partyPlayTimeDayAndClock(
      l10n.partyPlayTimeTonight,
      clock(choice.unixSeconds),
    ),
    QuickPlayTimeKind.tomorrow => l10n.partyPlayTimeDayAndClock(
      l10n.partyPlayTimeTomorrow,
      clock(choice.unixSeconds),
    ),
  };
}

/// [clock] in 12 or 24 hour format, in the plain characters that
/// `parseClockText` reads back (a locale's own digits or day halves would
/// not be).
String playClockInput(PlayClock clock, {required bool use12Hour}) {
  final String minute = clock.minute.toString().padLeft(2, '0');
  if (!use12Hour) {
    return '${clock.hour.toString().padLeft(2, '0')}:$minute';
  }
  final int hour = clock.hour % 12 == 0 ? 12 : clock.hour % 12;
  return '$hour:$minute ${clock.hour < 12 ? 'AM' : 'PM'}';
}

/// "Starts in 7 min", "Starting now" or "Started 3 min ago".
String playReminderDueText(
  FluxerLocalizations l10n, {
  required int targetUnix,
  required int nowUnix,
}) {
  final int left = targetUnix - nowUnix;
  if (left > 30) {
    return l10n.partyReminderStartsIn((left / 60).ceil());
  }
  if (left > -60) {
    return l10n.partyReminderStartingNow;
  }
  return l10n.partyReminderStartedAgo(-left ~/ 60);
}
