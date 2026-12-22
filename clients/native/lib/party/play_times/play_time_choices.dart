// What the "When?" picker offers, and how it reads a typed clock time. Pure.

import 'package:fluxer_app/party/play_times/play_time_zone.dart';

/// Days offered: today, tomorrow and the twelve after.
const int kPlayDayCount = 14;

/// "Tonight" is offered at the first of these hours that is far enough away.
const List<int> _kTonightHours = <int>[20, 21, 22, 23];
const int _kTomorrowHour = 20;
const int _kTonightMinimumLeadSeconds = 15 * 60;
const int _kQuickRoundingSeconds = 5 * 60;

enum QuickPlayTimeKind { inThirtyMinutes, inOneHour, tonight, tomorrow }

typedef QuickPlayTime = ({QuickPlayTimeKind kind, int unixSeconds});

/// The one-press choices, soonest kinds first.
List<QuickPlayTime> quickPlayTimes(DateTime now, UtcOffsetAt offsetAt) {
  final int nowUnix = unixSecondsOf(now);
  final CivilTime today = CivilTime.at(now, offsetAt);
  int inMinutes(int minutes) =>
      ((nowUnix + minutes * 60) / _kQuickRoundingSeconds).ceil() *
      _kQuickRoundingSeconds;
  int? tonight;
  for (final int hour in _kTonightHours) {
    final int at = resolveCivil(
      today.onDay(0, hour: hour),
      offsetAt,
    ).unixSeconds;
    if (at - nowUnix >= _kTonightMinimumLeadSeconds) {
      tonight = at;
      break;
    }
  }
  return <QuickPlayTime>[
    (kind: QuickPlayTimeKind.inThirtyMinutes, unixSeconds: inMinutes(30)),
    (kind: QuickPlayTimeKind.inOneHour, unixSeconds: inMinutes(60)),
    if (tonight != null)
      (kind: QuickPlayTimeKind.tonight, unixSeconds: tonight),
    (
      kind: QuickPlayTimeKind.tomorrow,
      unixSeconds: resolveCivil(
        today.onDay(1, hour: _kTomorrowHour),
        offsetAt,
      ).unixSeconds,
    ),
  ];
}

/// The days the picker offers, as midnight of each day. Built from the
/// calendar, never by adding 24 hours.
List<CivilTime> playDayOptions(DateTime now, UtcOffsetAt offsetAt) {
  final CivilTime today = CivilTime.at(now, offsetAt);
  return <CivilTime>[for (int i = 0; i < kPlayDayCount; i++) today.onDay(i)];
}

enum PlayTimeStatus {
  /// Can be inserted.
  ok,

  /// Can be inserted; the clocks skip the typed time, so a later one is used.
  shifted,

  /// Already over.
  past,

  /// No clock time to work with.
  invalidTime,
}

typedef PlayTimeCheck = ({PlayTimeStatus status, int? unixSeconds});

/// Checks [clock] on [day] against [now].
PlayTimeCheck validatePlayTime({
  required CivilTime day,
  required PlayClock? clock,
  required DateTime now,
  required UtcOffsetAt offsetAt,
}) {
  if (clock == null) {
    return (status: PlayTimeStatus.invalidTime, unixSeconds: null);
  }
  final ResolvedPlayTime time = resolveCivil(
    day.onDay(0, hour: clock.hour, minute: clock.minute),
    offsetAt,
  );
  return (
    status: time.unixSeconds <= unixSecondsOf(now)
        ? PlayTimeStatus.past
        : time.shifted
        ? PlayTimeStatus.shifted
        : PlayTimeStatus.ok,
    unixSeconds: time.unixSeconds,
  );
}

typedef PlayClock = ({int hour, int minute});

enum ClockTextProblem {
  /// Nothing typed yet.
  empty,

  /// Not a clock time.
  invalid,

  /// A 1 to 12 that does not say which: morning or evening?
  ambiguous,
}

typedef ClockText = ({PlayClock? clock, ClockTextProblem? problem});

final RegExp _clockText = RegExp(
  r'^([0-9]{1,2})(?:[:.]?([0-9]{2}))?\s*(?:([ap])\.?m\.?)?$',
  caseSensitive: false,
);

/// Reads a typed clock time: "21:00", "21.00", "2100", "21", "9pm",
/// "9:30 PM".
///
/// Without am or pm, "9:30" is half past nine in the morning only to a
/// player who uses the 24-hour clock. With [use12Hour] it is ambiguous, as a
/// bare "9" is to everybody.
ClockText parseClockText(String input, {required bool use12Hour}) {
  final String text = input.trim();
  if (text.isEmpty) {
    return (clock: null, problem: ClockTextProblem.empty);
  }
  const ClockText invalid = (clock: null, problem: ClockTextProblem.invalid);
  final RegExpMatch? match = _clockText.firstMatch(text);
  if (match == null) {
    return invalid;
  }
  final int hour = int.parse(match.group(1)!);
  final int minute = int.parse(match.group(2) ?? '0');
  final String? half = match.group(3)?.toLowerCase();
  if (minute > 59) {
    return invalid;
  }
  if (half != null) {
    return hour < 1 || hour > 12
        ? invalid
        : (
            clock: (hour: hour % 12 + (half == 'p' ? 12 : 0), minute: minute),
            problem: null,
          );
  }
  if (hour > 23) {
    return invalid;
  }
  final bool openHalf =
      hour >= 1 && hour <= 12 && (use12Hour || match.group(2) == null);
  // "930" has no separator and no leading zero: half past nine, but when?
  final bool threeDigits = RegExp(r'^[0-9]{3}$').hasMatch(text);
  if (openHalf || threeDigits) {
    return (clock: null, problem: ClockTextProblem.ambiguous);
  }
  return (clock: (hour: hour, minute: minute), problem: null);
}
