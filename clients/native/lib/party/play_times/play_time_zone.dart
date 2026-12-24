// Civil (wall clock) time and instants, without the platform's own time zone
// handling: every conversion goes through a UTC offset function, so the same
// code runs in tests with any zone.

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The offset from UTC that applies at the instant [utc].
typedef UtcOffsetAt = Duration Function(DateTime utc);

/// The device's own zone.
Duration systemUtcOffsetAt(DateTime utc) => DateTime.fromMillisecondsSinceEpoch(
  utc.millisecondsSinceEpoch,
).timeZoneOffset;

/// The current time; the only clock the play times package reads.
final Provider<DateTime Function()> playTimeClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) => clock.now,
      name: 'playTimeClock',
    );

/// The zone the play times package calculates in; tests replace it.
final Provider<UtcOffsetAt> playTimeOffsetProvider = Provider<UtcOffsetAt>(
  (Ref ref) => systemUtcOffsetAt,
  name: 'playTimeOffset',
);

/// [time] as whole Unix seconds.
int unixSecondsOf(DateTime time) =>
    (time.millisecondsSinceEpoch / Duration.millisecondsPerSecond).floor();

/// The UTC instant [unixSeconds] after the epoch.
DateTime utcFromUnix(int unixSeconds) => DateTime.fromMillisecondsSinceEpoch(
  unixSeconds * Duration.millisecondsPerSecond,
  isUtc: true,
);

/// A date and a wall clock time, in no particular zone.
@immutable
class CivilTime {
  const CivilTime(
    this.year,
    this.month,
    this.day, [
    this.hour = 0,
    this.minute = 0,
  ]);

  /// The wall clock time at the instant [utc].
  factory CivilTime.at(DateTime utc, UtcOffsetAt offsetAt) =>
      CivilTime._fromFields(utc.toUtc().add(offsetAt(utc.toUtc())));

  factory CivilTime._fromFields(DateTime fields) => CivilTime(
    fields.year,
    fields.month,
    fields.day,
    fields.hour,
    fields.minute,
  );

  final int year;
  final int month;
  final int day;
  final int hour;
  final int minute;

  /// These fields read as if they were UTC. Used for calendar arithmetic and
  /// for formatters, which print a [DateTime]'s own fields.
  DateTime get asUtcFields => DateTime.utc(year, month, day, hour, minute);

  /// Monday is 1 and Sunday 7, as in [DateTime.weekday].
  int get weekday => asUtcFields.weekday;

  /// The same date [days] later (or earlier), at [hour]:[minute].
  CivilTime onDay(int days, {int hour = 0, int minute = 0}) =>
      CivilTime._fromFields(
        DateTime.utc(year, month, day + days, hour, minute),
      );

  /// Whole calendar days from this date to [other]'s date.
  int daysUntil(CivilTime other) => DateTime.utc(
    other.year,
    other.month,
    other.day,
  ).difference(DateTime.utc(year, month, day)).inDays;

  @override
  bool operator ==(Object other) =>
      other is CivilTime &&
      other.year == year &&
      other.month == month &&
      other.day == day &&
      other.hour == hour &&
      other.minute == minute;

  @override
  int get hashCode => Object.hash(year, month, day, hour, minute);

  @override
  String toString() => 'CivilTime($year-$month-$day $hour:$minute)';
}

/// The instant a wall clock time stands for. `shifted` is true when the
/// clocks skip that time and the next real one was used instead.
typedef ResolvedPlayTime = ({int unixSeconds, bool shifted});

/// The instant at which the clocks of the zone show [civil].
///
/// When the clocks go back, the time happens twice and the earlier one is
/// meant. When they go forward over it, the result moves on by the gap and
/// is marked as shifted.
ResolvedPlayTime resolveCivil(CivilTime civil, UtcOffsetAt offsetAt) {
  final DateTime naive = civil.asUtcFields;
  final Duration before = offsetAt(naive.subtract(const Duration(days: 1)));
  final Duration after = offsetAt(naive.add(const Duration(days: 1)));
  DateTime? earliest;
  for (final Duration offset in <Duration>{before, after}) {
    final DateTime candidate = naive.subtract(offset);
    if (offsetAt(candidate) == offset &&
        (earliest == null || candidate.isBefore(earliest))) {
      earliest = candidate;
    }
  }
  if (earliest != null) {
    return (unixSeconds: unixSecondsOf(earliest), shifted: false);
  }
  // The offset from before the change carries the skipped time past the gap.
  return (unixSeconds: unixSecondsOf(naive.subtract(before)), shifted: true);
}

/// [unixSeconds] as a [DateTime] whose fields show the zone's wall clock, for
/// formatters that print the fields. Not an instant: never compare it.
DateTime playTimeWallClock(int unixSeconds, UtcOffsetAt offsetAt) {
  final DateTime utc = utcFromUnix(unixSeconds);
  return utc.add(offsetAt(utc));
}
