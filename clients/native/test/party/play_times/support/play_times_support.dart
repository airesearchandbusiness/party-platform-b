import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';

Duration utcOffset(DateTime utc) => Duration.zero;

Duration kolkataOffset(DateTime utc) => const Duration(hours: 5, minutes: 30);

DateTime _lastSunday(int year, int month, int hourUtc) {
  final DateTime last = DateTime.utc(year, month + 1, 0, hourUtc);
  return last.subtract(Duration(days: last.weekday % 7));
}

/// Central European time: summer time between the last Sundays of March and
/// October, at 01:00 UTC.
Duration berlinOffset(DateTime utc) {
  final DateTime start = _lastSunday(utc.year, 3, 1);
  final DateTime end = _lastSunday(utc.year, 10, 1);
  return Duration(hours: !utc.isBefore(start) && utc.isBefore(end) ? 2 : 1);
}

DateTime _sunday(int year, int month, int nth, int hourUtc) {
  final DateTime first = DateTime.utc(year, month, 1, hourUtc);
  return DateTime.utc(
    year,
    month,
    1 + (7 - first.weekday) % 7 + 7 * (nth - 1),
    hourUtc,
  );
}

/// US eastern time: daylight time from the second Sunday of March, 07:00
/// UTC, to the first Sunday of November, 06:00 UTC.
Duration newYorkOffset(DateTime utc) {
  final DateTime start = _sunday(utc.year, 3, 2, 7);
  final DateTime end = _sunday(utc.year, 11, 1, 6);
  return Duration(hours: !utc.isBefore(start) && utc.isBefore(end) ? -4 : -5);
}

int unixOf(int year, int month, int day, [int hour = 0, int minute = 0]) =>
    unixSecondsOf(DateTime.utc(year, month, day, hour, minute));

/// A clock the test moves by hand.
class FakeClock {
  FakeClock(this.time);

  DateTime time;

  DateTime now() => time;

  int get unix => unixSecondsOf(time);

  void advance(Duration by) => time = time.add(by);

  void setUnix(int unix) => time = utcFromUnix(unix);
}

PlayReminder testReminder({
  required int targetUnix,
  int? fireAtUnix,
  String channelId = 'c1',
  String messageId = 'm1',
  String? guildId = 'g1',
  String channelLabel = '#raids',
  bool notified = false,
}) => PlayReminder(
  channelId: channelId,
  messageId: messageId,
  guildId: guildId,
  channelLabel: channelLabel,
  targetUnix: targetUnix,
  fireAtUnix: fireAtUnix ?? targetUnix - kPlayReminderLeadSeconds,
  notified: notified,
);
