import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/play_times/play_time_mask.dart';
import 'package:fluxer_app/party/play_times/play_time_phrase.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'support/play_times_support.dart';

/// Wednesday, 15 July 2026, 14:00:20 in Berlin.
final DateTime _wednesday = DateTime.utc(2026, 7, 15, 12, 0, 20);

PlayTimePhrase? _find(
  String text, {
  int? caret,
  DateTime? now,
  String locale = 'en',
}) => findPlayTimePhrase(
  text: text,
  caret: caret ?? text.length,
  nowUtc: now ?? _wednesday,
  offsetAt: berlinOffset,
  weekdayNames: playTimeWeekdayNames(locale),
);

/// A wall clock time in Berlin as Unix seconds.
int _berlin(int day, int hour, [int minute = 0, int month = 7]) => resolveCivil(
  CivilTime(2026, month, day, hour, minute),
  berlinOffset,
).unixSeconds;

void main() {
  setUpAll(initializeDateFormatting);

  group('recognised', () {
    final Map<String, int> cases = <String, int>{
      'tonight at 9': _berlin(15, 21),
      'tonight 9': _berlin(15, 21),
      'Tonight at 9pm': _berlin(15, 21),
      'tonight 21:30': _berlin(15, 21, 30),
      'tonight 9:30': _berlin(15, 21, 30),
      'tonight at 23:59': _berlin(15, 23, 59),
      'tonight at 1am': _berlin(16, 1),
      'tonight 1:30': _berlin(16, 1, 30),
      'today 20:30': _berlin(15, 20, 30),
      'today at 21': _berlin(15, 21),
      'today 8 pm': _berlin(15, 20),
      'tomorrow 8pm': _berlin(16, 20),
      'tomorrow at 9:15 a.m.': _berlin(16, 9, 15),
      'tmrw 20:00': _berlin(16, 20),
      'fri 20:30': _berlin(17, 20, 30),
      'Friday at 9pm': _berlin(17, 21),
      'sun 8.30pm': _berlin(19, 20, 30),
      'wed 13:00': _berlin(22, 13),
      'wed 20:00': _berlin(15, 20),
      '8pm tomorrow': _berlin(16, 20),
      '20:30 fri': _berlin(17, 20, 30),
      'at 9 tonight': _berlin(15, 21),
      '9pm tonight': _berlin(15, 21),
      '12am tomorrow': _berlin(16, 0),
      '12pm tomorrow': _berlin(16, 12),
      // Rounded up to the whole minute, so it is never early.
      'in 30 min': _berlin(15, 14, 31),
      'in 90m': _berlin(15, 15, 31),
      'in 2 hours': _berlin(15, 16, 1),
      'in 2h30m': _berlin(15, 16, 31),
      'in 1h 5 min': _berlin(15, 15, 6),
      'in 48h': _berlin(17, 14, 1),
    };
    for (final MapEntry<String, int>(key: String text, value: int unix)
        in cases.entries) {
      test('"$text"', () {
        final PlayTimePhrase? phrase = _find(text);
        expect(phrase?.time.unixSeconds, unix);
        expect(phrase?.source, text);
      });
    }
  });

  group('left alone', () {
    for (final String text in <String>[
      // No day, or nothing that settles morning or evening.
      '9pm',
      'at 21:00',
      'tomorrow 8',
      'tomorrow at 8',
      'friday 9',
      'tonight 12',
      'tonight 21',
      // Not an evening, not a time.
      'tonight at 10am',
      'tonight at 13pm',
      'today 24:00',
      'today 20:61',
      'tomorrow 0pm',
      // Over.
      'today 13:00',
      'today at 9am',
      // Too soon, too far.
      'in 4 min',
      'in 49h',
      'in 3 days',
      // Part of something else.
      'sun 20.30',
      'today 20:30-22:00',
      'today 20:30:15',
      'todays 20:30',
      'fri 20:30x',
      'login 30 min',
      r'$9 tonight',
      'v1.9 tonight',
      '1-9 tonight',
      'nothing here',
      '',
    ]) {
      test('"$text"', () => expect(_find(text), isNull));
    }
  });

  test('a phrase still being typed further is not a phrase yet', () {
    // "|" is the caret.
    expect(_find('tonight at 9:30', caret: 12), isNull);
    expect(_find('tonight at 9 pm', caret: 12), isNull);
    expect(_find('fri 20:30 ok', caret: 9)?.source, 'fri 20:30');
  });

  group('a weekday that is today', () {
    final DateTime evening = DateTime.utc(2026, 7, 17, 18); // Friday, 20:00.
    test('still ahead means today', () {
      expect(
        _find('friday 21:00', now: evening)?.time.unixSeconds,
        _berlin(17, 21),
      );
    });
    test('already over means next week', () {
      expect(
        _find('friday 19:00', now: evening)?.time.unixSeconds,
        _berlin(24, 19),
      );
    });
  });

  group('after midnight', () {
    final DateTime night = DateTime.utc(2026, 7, 15, 22, 30); // Thu, 00:30.
    test('"tonight at 1am" is the hour that comes', () {
      expect(
        _find('tonight at 1am', now: night)?.time.unixSeconds,
        _berlin(16, 1),
      );
    });
    test('"tonight at 9" is this evening', () {
      expect(
        _find('tonight at 9', now: night)?.time.unixSeconds,
        _berlin(16, 21),
      );
    });
  });

  test('at 23:59 "in 5 min" and "tomorrow" cross the day', () {
    final DateTime late = DateTime.utc(2026, 7, 15, 21, 59);
    expect(_find('in 5 min', now: late)?.time.unixSeconds, _berlin(16, 0, 4));
    expect(
      _find('tomorrow 20:00', now: late)?.time.unixSeconds,
      _berlin(16, 20),
    );
    expect(_find('tonight at 9', now: late), isNull);
  });

  test('a time the clocks skip is marked as shifted', () {
    final PlayTimePhrase? phrase = _find(
      'tomorrow 02:30',
      now: DateTime.utc(2026, 3, 28, 12),
    );
    expect(phrase?.time, (
      unixSeconds: unixOf(2026, 3, 29, 1, 30),
      shifted: true,
    ));
  });

  test('the weekday names of the app language work, and English ones too', () {
    expect(
      _find('Freitag 20:30', locale: 'de')?.time.unixSeconds,
      _berlin(17, 20, 30),
    );
    expect(
      _find('Fr. 20:30', locale: 'de')?.time.unixSeconds,
      _berlin(17, 20, 30),
    );
    expect(
      _find('fri 20:30', locale: 'de')?.time.unixSeconds,
      _berlin(17, 20, 30),
    );
    expect(
      _find('vendredi 20:30', locale: 'fr')?.time.unixSeconds,
      _berlin(17, 20, 30),
    );
    expect(_find('Freitag 20:30'), isNull);
    expect(playTimeWeekdayNames('xx'), isEmpty);
  });

  test('offsets are exact after emoji and private use characters', () {
    const String before = 'raid \u{1F3AE}\u{E000}\u{E001} ';
    final PlayTimePhrase phrase = _find('${before}tonight at 9 ok?')!;
    expect(phrase.start, before.length);
    expect(phrase.end, before.length + 'tonight at 9'.length);
  });

  test('the last phrase before the caret on its line wins', () {
    expect(_find('fri 20:30 or sat 21:00?')?.source, 'sat 21:00');
    expect(_find('fri 20:30 or sat 21:00?', caret: 12)?.source, 'fri 20:30');
    expect(_find('fri 20:30\nwho is in'), isNull);
    expect(_find('fri 20:30 ${'x' * 300}'), isNull);
  });

  group('not plain text', () {
    for (final String text in <String>[
      '`tonight at 9`',
      '``tonight at 9``',
      '```\ntonight at 9',
      '```\ncode\n```\n```tonight at 9',
      '||tonight at 9||',
      r'\tonight at 9',
      '<https://x.y/tonight at 9>',
      '[x](tonight at 9)',
      'https://x.y/20:30 fri',
    ]) {
      test(text.replaceAll('\n', r'\n'), () => expect(_find(text), isNull));
    }

    test('after a closed fence or an unmatched marker it is text again', () {
      expect(_find('```\ncode\n```\ntonight at 9')?.source, 'tonight at 9');
      expect(_find('a ` b tonight at 9')?.source, 'tonight at 9');
      expect(_find('a || b tonight at 9')?.source, 'tonight at 9');
    });
  });

  test('masking keeps the length and the line breaks', () {
    const String text = 'a `b` ||c\nd|| \\* <e> https://x.y ```\nf';
    final String masked = maskPlayTimeText(text, maskTokens: true);
    expect(masked.length, text.length);
    expect('\n'.allMatches(masked).length, 2);
    expect(masked.trim(), 'a');
  });

  test('a very long message stays fast, however hostile', () {
    for (final String unit in <String>['` ', '`` ', '|| ', '<', '](', '9:']) {
      final String text = '${unit * (10000 ~/ unit.length)} fri 20:30';
      final Stopwatch watch = Stopwatch()..start();
      _find(text);
      expect(watch.elapsedMilliseconds, lessThan(500), reason: unit);
    }
  });
}
