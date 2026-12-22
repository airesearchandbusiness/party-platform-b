import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/play_times/play_time_choices.dart';
import 'package:fluxer_app/party/play_times/play_time_labels.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers/test_l10n.dart';
import 'support/play_times_support.dart';

Map<QuickPlayTimeKind, int> _quick(DateTime now, UtcOffsetAt zone) =>
    <QuickPlayTimeKind, int>{
      for (final QuickPlayTime choice in quickPlayTimes(now, zone))
        choice.kind: choice.unixSeconds,
    };

void main() {
  setUpAll(initializeDateFormatting);

  group('parseClockText', () {
    final Map<String, PlayClock> valid = <String, PlayClock>{
      '21:00': (hour: 21, minute: 0),
      '21.05': (hour: 21, minute: 5),
      '2130': (hour: 21, minute: 30),
      '0930': (hour: 9, minute: 30),
      '9:30': (hour: 9, minute: 30),
      '21': (hour: 21, minute: 0),
      '0': (hour: 0, minute: 0),
      '9pm': (hour: 21, minute: 0),
      '930pm': (hour: 21, minute: 30),
      '1230am': (hour: 0, minute: 30),
      ' 9:30 PM ': (hour: 21, minute: 30),
      // The narrow space some locales put before PM.
      '9:30\u202fPM': (hour: 21, minute: 30),
      '9 a.m.': (hour: 9, minute: 0),
      '12pm': (hour: 12, minute: 0),
      '12am': (hour: 0, minute: 0),
    };
    for (final MapEntry<String, PlayClock>(
          key: String text,
          value: PlayClock clock,
        )
        in valid.entries) {
      test(
        '"$text"',
        () => expect(parseClockText(text, use12Hour: false).clock, clock),
      );
    }
    <String, ClockTextProblem>{
      '': ClockTextProblem.empty,
      '  ': ClockTextProblem.empty,
      '9': ClockTextProblem.ambiguous,
      '12': ClockTextProblem.ambiguous,
      '930': ClockTextProblem.ambiguous,
      '24:00': ClockTextProblem.invalid,
      '21:60': ClockTextProblem.invalid,
      '13pm': ClockTextProblem.invalid,
      '0am': ClockTextProblem.invalid,
      'nine': ClockTextProblem.invalid,
      '21:000': ClockTextProblem.invalid,
    }.forEach((String text, ClockTextProblem problem) {
      test(
        '"$text" is ${problem.name}',
        () => expect(parseClockText(text, use12Hour: false), (
          clock: null,
          problem: problem,
        )),
      );
    });

    group('with the 12-hour clock', () {
      for (final String text in <String>[
        '9:30',
        '09:30',
        '0930',
        '1:00',
        '12:30',
        '9',
      ]) {
        test('"$text" is ambiguous', () {
          expect(parseClockText(text, use12Hour: true), (
            clock: null,
            problem: ClockTextProblem.ambiguous,
          ));
        });
      }
      <String, PlayClock>{
        '9:30 PM': (hour: 21, minute: 30),
        '9:30am': (hour: 9, minute: 30),
        '21:30': (hour: 21, minute: 30),
        '13:00': (hour: 13, minute: 0),
        '0:30': (hour: 0, minute: 30),
      }.forEach((String text, PlayClock clock) {
        test(
          '"$text"',
          () => expect(parseClockText(text, use12Hour: true).clock, clock),
        );
      });
    });

    test('reads back what the picker fills in, in both formats', () {
      for (int hour = 0; hour < 24; hour++) {
        for (final bool use12Hour in <bool>[true, false]) {
          final PlayClock clock = (hour: hour, minute: 5);
          expect(
            parseClockText(
              playClockInput(clock, use12Hour: use12Hour),
              use12Hour: use12Hour,
            ).clock,
            clock,
          );
        }
      }
    });
  });

  group('quick choices', () {
    test('round up to five minutes and offer the evening', () {
      final Map<QuickPlayTimeKind, int> quick = _quick(
        DateTime.utc(2026, 7, 15, 12, 1),
        berlinOffset,
      );
      expect(quick, <QuickPlayTimeKind, int>{
        QuickPlayTimeKind.inThirtyMinutes: unixOf(2026, 7, 15, 12, 35),
        QuickPlayTimeKind.inOneHour: unixOf(2026, 7, 15, 13, 5),
        QuickPlayTimeKind.tonight: unixOf(2026, 7, 15, 18),
        QuickPlayTimeKind.tomorrow: unixOf(2026, 7, 16, 18),
      });
    });

    test('tonight moves on late in the evening, then goes away', () {
      expect(
        _quick(
          DateTime.utc(2026, 7, 15, 17, 45),
          berlinOffset,
        )[QuickPlayTimeKind.tonight],
        unixOf(2026, 7, 15, 18),
      );
      expect(
        _quick(
          DateTime.utc(2026, 7, 15, 17, 46),
          berlinOffset,
        )[QuickPlayTimeKind.tonight],
        unixOf(2026, 7, 15, 19),
      );
      expect(
        _quick(DateTime.utc(2026, 7, 15, 20, 50), berlinOffset).keys,
        isNot(contains(QuickPlayTimeKind.tonight)),
      );
    });
  });

  test('days are calendar days across a clock change', () {
    final List<CivilTime> days = playDayOptions(
      DateTime.utc(2026, 10, 24, 21, 30), // 23:30, before a 25 hour day.
      berlinOffset,
    );
    expect(days, hasLength(kPlayDayCount));
    expect(days[0], const CivilTime(2026, 10, 24));
    expect(days[1], const CivilTime(2026, 10, 25));
    expect(days[2], const CivilTime(2026, 10, 26));
    expect(days.last, const CivilTime(2026, 11, 6));
  });

  group('validatePlayTime', () {
    PlayTimeCheck check(CivilTime day, PlayClock? clock, DateTime now) =>
        validatePlayTime(
          day: day,
          clock: clock,
          now: now,
          offsetAt: berlinOffset,
        );
    final DateTime now = DateTime.utc(2026, 7, 15, 12);

    test('ok, past and no time', () {
      const CivilTime today = CivilTime(2026, 7, 15);
      expect(check(today, (hour: 14, minute: 1), now), (
        status: PlayTimeStatus.ok,
        unixSeconds: unixOf(2026, 7, 15, 12, 1),
      ));
      expect(
        check(today, (hour: 14, minute: 0), now).status,
        PlayTimeStatus.past,
      );
      expect(check(today, null, now), (
        status: PlayTimeStatus.invalidTime,
        unixSeconds: null,
      ));
    });

    test('a skipped time', () {
      expect(
        check(const CivilTime(2026, 3, 29), (
          hour: 2,
          minute: 30,
        ), DateTime.utc(2026, 3, 28)),
        (
          status: PlayTimeStatus.shifted,
          unixSeconds: unixOf(2026, 3, 29, 1, 30),
        ),
      );
    });
  });

  group('labels', () {
    final DateTime now = DateTime.utc(2026, 7, 15, 12);
    PlayTimeLabels labels({bool use12Hour = false}) => PlayTimeLabels(
      l10n: testL10n,
      use12Hour: use12Hour,
      offsetAt: berlinOffset,
    );

    test('use the zone and the clock format', () {
      final int unix = unixOf(2026, 7, 15, 19);
      expect(labels().clock(unix), '21:00');
      expect(
        labels(use12Hour: true).clock(unix),
        matches(RegExp(r'^9:00\sPM$')),
      );
      expect(labels().full(unix), contains('Wednesday'));
      expect(labels().full(unix), contains('21:00'));
      expect(labels().clockExample, '21:30');
      expect(labels(use12Hour: true).clockExample, '9:30 PM');
    });

    test('short names the day by how near it is', () {
      String short(DateTime utc) =>
          labels().short(unixSecondsOf(utc), now: now);
      expect(short(DateTime.utc(2026, 7, 15, 19)), 'Today, 21:00');
      expect(short(DateTime.utc(2026, 7, 15, 22)), 'Tomorrow, 00:00');
      expect(short(DateTime.utc(2026, 7, 17, 19)), 'Friday, 21:00');
      expect(short(DateTime.utc(2026, 7, 22, 19)), 'Wed, Jul 22, 21:00');
    });

    test('due text follows the time left', () {
      final FluxerLocalizations l10n = testL10n;
      String due(int left) =>
          playReminderDueText(l10n, targetUnix: 10000, nowUnix: 10000 - left);
      expect(due(600), 'Starts in 10 min');
      expect(due(541), 'Starts in 10 min');
      expect(due(31), 'Starts in 1 min');
      expect(due(30), 'Starting now');
      expect(due(-59), 'Starting now');
      expect(due(-60), 'Started 1 min ago');
      expect(due(-300), 'Started 5 min ago');
    });
  });
}
