import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';

import 'support/play_times_support.dart';

void main() {
  group('resolveCivil', () {
    void check(
      String name,
      CivilTime civil,
      UtcOffsetAt zone,
      DateTime utc, {
      bool shifted = false,
    }) => test(name, () {
      expect(resolveCivil(civil, zone), (
        unixSeconds: unixSecondsOf(utc),
        shifted: shifted,
      ));
    });

    check(
      'UTC',
      const CivilTime(2026, 12, 31, 23, 59),
      utcOffset,
      DateTime.utc(2026, 12, 31, 23, 59),
    );
    check(
      'Kolkata, half an hour off',
      const CivilTime(2026, 1, 1),
      kolkataOffset,
      DateTime.utc(2025, 12, 31, 18, 30),
    );
    check(
      'Berlin in winter',
      const CivilTime(2026, 1, 15, 21),
      berlinOffset,
      DateTime.utc(2026, 1, 15, 20),
    );
    check(
      'Berlin in summer',
      const CivilTime(2026, 7, 15, 21),
      berlinOffset,
      DateTime.utc(2026, 7, 15, 19),
    );
    check(
      'Berlin skips 02:30 in March and uses 03:30',
      const CivilTime(2026, 3, 29, 2, 30),
      berlinOffset,
      DateTime.utc(2026, 3, 29, 1, 30),
      shifted: true,
    );
    check(
      'Berlin just before the skipped hour',
      const CivilTime(2026, 3, 29, 1, 59),
      berlinOffset,
      DateTime.utc(2026, 3, 29, 0, 59),
    );
    check(
      'Berlin just after the skipped hour',
      const CivilTime(2026, 3, 29, 3),
      berlinOffset,
      DateTime.utc(2026, 3, 29, 1),
    );
    check(
      'Berlin has 02:30 twice in October and means the first',
      const CivilTime(2026, 10, 25, 2, 30),
      berlinOffset,
      DateTime.utc(2026, 10, 25, 0, 30),
    );
    check(
      'New York skips 02:30 in March',
      const CivilTime(2026, 3, 8, 2, 30),
      newYorkOffset,
      DateTime.utc(2026, 3, 8, 7, 30),
      shifted: true,
    );
    check(
      'New York has 01:30 twice in November and means the first',
      const CivilTime(2026, 11, 1, 1, 30),
      newYorkOffset,
      DateTime.utc(2026, 11, 1, 5, 30),
    );
    check(
      'New York evening on the day of a change',
      const CivilTime(2026, 3, 8, 20),
      newYorkOffset,
      DateTime.utc(2026, 3, 9),
    );
  });

  group('CivilTime', () {
    test('onDay crosses months, years and leap days', () {
      expect(
        const CivilTime(2026, 1, 31, 8).onDay(1),
        const CivilTime(2026, 2, 1),
      );
      expect(
        const CivilTime(2026, 12, 31).onDay(1, hour: 9),
        const CivilTime(2027, 1, 1, 9),
      );
      expect(
        const CivilTime(2028, 2, 28).onDay(1),
        const CivilTime(2028, 2, 29),
      );
      expect(
        const CivilTime(2026, 2, 28).onDay(1),
        const CivilTime(2026, 3, 1),
      );
    });

    test('daysUntil counts calendar days, not 24 hours', () {
      expect(
        const CivilTime(
          2026,
          3,
          28,
          23,
          59,
        ).daysUntil(const CivilTime(2026, 3, 29, 0, 1)),
        1,
      );
      expect(
        const CivilTime(2026, 3, 30).daysUntil(const CivilTime(2026, 3, 28)),
        -2,
      );
    });

    test('at and playTimeWallClock show the zone, not UTC', () {
      final DateTime utc = DateTime.utc(2026, 6, 30, 22, 30);
      expect(
        CivilTime.at(utc, berlinOffset),
        const CivilTime(2026, 7, 1, 0, 30),
      );
      expect(
        playTimeWallClock(unixSecondsOf(utc), berlinOffset),
        DateTime.utc(2026, 7, 1, 0, 30),
      );
    });
  });
}
