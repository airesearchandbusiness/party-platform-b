import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/highlight_words/highlight_word_matcher.dart';

const String _me = 'me';

bool _match(List<String> words, String content, {String author = 'other'}) =>
    highlightWordsMatch(
      matcher: HighlightWordMatcher.compile(words),
      content: content,
      authorId: author,
      currentUserId: _me,
    );

void _table(List<String> words, Map<String, bool> rows) {
  for (final MapEntry<String, bool> row in rows.entries) {
    test('$words in "${row.key}" -> ${row.value}', () {
      expect(_match(words, row.key), row.value);
    });
  }
}

void main() {
  group('case', () {
    _table(
      <String>['tank'],
      <String, bool>{'TANK': true, 'Tank pls': true, 'need a tank': true},
    );
  });

  group('whole words only', () {
    _table(
      <String>['tank'],
      <String, bool>{
        'tanks': false,
        'stank': false,
        'Stank': false,
        'tank_main': false,
        'tank2': false,
        'tank!': true,
        '(tank)': true,
        'tank,': true,
        'tank?': true,
        '"tank"': true,
        'tank-healer': true,
      },
    );
  });

  group('underscore emphasis', () {
    _table(
      <String>['tank'],
      <String, bool>{
        '_tank_': true,
        '__tank__': true,
        'need a _tank_ now': true,
        '*tank*': true,
        '_tank_main_': false,
        'my_tank': false,
      },
    );
    _table(<String>['tank_main'], <String, bool>{'_tank_main_': true});
  });

  group('Unicode', () {
    _table(<String>['café'], <String, bool>{'CAFÉ now': true, 'cafés': false});
    _table(
      <String>['Дима'],
      <String, bool>{'дима, иди сюда': true, 'ДИМА!': true, 'Димасик': false},
    );
    _table(
      <String>['cafe'],
      <String, bool>{
        // A combining accent after the word is part of the word.
        'cafe\u0301': false,
      },
    );
    // Not normalized: a precomposed é and e plus a combining accent differ.
    _table(<String>['café'], <String, bool>{'cafe\u0301': false});
    // Scripts without spaces: only when next to a non-letter.
    _table(
      <String>['名前'],
      <String, bool>{
        '名前': true,
        '「名前」': true,
        '名前 ok': true,
        '名前は': false,
        'お名前': false,
      },
    );
  });

  group('simple case folding, recorded as current behaviour', () {
    // German: ß does not fold to SS.
    _table(
      <String>['straße'],
      <String, bool>{'STRASSE': false, 'Straße': true},
    );
    // Turkish: the dotted capital İ and the dotless ı do not fold to i.
    _table(
      <String>['ninja'],
      <String, bool>{'NINJA': true, 'NİNJA': false, 'nınja': false},
    );
  });

  group('phrases and tags', () {
    _table(
      <String>['main tank'],
      <String, bool>{
        'who is main tank?': true,
        'MAIN  TANK': true,
        'main\ntank': true,
        'maintank': false,
        'main tanks': false,
      },
    );
    _table(
      <String>['[KRT]'],
      <String, bool>{
        '[KRT] on B': true,
        'gg [krt]': true,
        'x[KRT]y': true,
        'KRT': false,
      },
    );
    _table(<String>['C++'], <String, bool>{'learn C++ now': true, 'C+': false});
  });

  group('skipped parts of a message', () {
    _table(
      <String>['tank'],
      <String, bool>{
        '```\ntank\n```': false,
        '```dart\nfinal tank = 1;\n```': false,
        'use `tank` here': false,
        '``a tank``': false,
        '||tank||': false,
        'https://example.com/tank': false,
        'www.tank.gg': false,
        '[docs](https://x.y/tank)': false,
        '[tank guide](https://x.y/z)': true,
        '<@tank>': false,
        '<#tank>': false,
        '<:tank:123>': false,
        '<a:tank:123>': false,
        '<t:tank:R>': false,
        '> tank in a quote': true,
        '`code` then tank': true,
        '||spoiler|| tank': true,
      },
    );
  });

  group('highlightWordsMatch', () {
    test('my own message never counts', () {
      expect(_match(<String>['tank'], 'tank', author: _me), isFalse);
    });

    test('no signed-in user never counts', () {
      expect(
        highlightWordsMatch(
          matcher: HighlightWordMatcher.compile(const <String>['tank']),
          content: 'tank',
          authorId: 'other',
          currentUserId: null,
        ),
        isFalse,
      );
    });

    test('an empty list is the empty matcher and matches nothing', () {
      final HighlightWordMatcher matcher = HighlightWordMatcher.compile(
        const <String>[],
      );
      expect(identical(matcher, HighlightWordMatcher.empty), isTrue);
      expect(matcher.isEmpty, isTrue);
      expect(matcher.matches('anything'), isFalse);
      expect(_match(<String>[], 'tank'), isFalse);
    });

    test('a list of only junk is empty too', () {
      expect(
        HighlightWordMatcher.compile(const <String>['', 'a', 'x`']).isEmpty,
        isTrue,
      );
    });

    test('25 words, each found, in a 4000-character message', () {
      final List<String> words = <String>[
        for (int i = 0; i < 25; i++) 'word$i',
      ];
      final HighlightWordMatcher matcher = HighlightWordMatcher.compile(words);
      expect(matcher.words, words);
      for (final String word in words) {
        expect(matcher.matches('x $word y'), isTrue, reason: word);
      }
      final String long = '${'lorem ipsum ' * 333}word24';
      expect(long.length, greaterThan(4000));
      expect(
        highlightWordsMatch(
          matcher: matcher,
          content: long,
          authorId: 'other',
          currentUserId: _me,
        ),
        isTrue,
      );
      expect(matcher.matches('lorem ipsum ' * 340), isFalse);
    });

    test('longer words win when one contains another', () {
      final HighlightWordMatcher matcher = HighlightWordMatcher.compile(
        const <String>['tank', 'main tank'],
      );
      expect(matcher.matches('main tank'), isTrue);
      expect(matcher.matches('tank'), isTrue);
    });
  });

  group('compile failure', () {
    test('a pattern that cannot be built gives the empty matcher', () {
      final HighlightWordMatcher matcher = HighlightWordMatcher.compile(
        const <String>['tank'],
        buildRegExp: (String source) => throw FormatException('bad', source),
      );
      expect(matcher.isEmpty, isTrue);
      expect(matcher.matches('tank'), isFalse);
    });
  });

  group('stripUnmatchableSpans', () {
    test('replaces each span by a space and keeps the rest', () {
      expect(
        stripUnmatchableSpans('a `b` c ||d|| e <@1> f [g](h://i) j k.l/m'),
        'a   c   e   f [g]  j k.l/m',
      );
      expect(stripUnmatchableSpans('see https://x.y/z now'), 'see   now');
      expect(stripUnmatchableSpans('__a_b__ _c_'), ' a_b   c ');
    });
  });

  group('long unbroken messages', () {
    for (final String unit in <String>[
      'a',
      'ab.',
      '<@',
      '<:a',
      '<t:',
      '](',
      '1://',
      'a:/',
      'www.',
      '`',
      '|',
      '_',
      '```',
    ]) {
      test('"$unit" takes time in proportion to its length', () {
        int best(int length) {
          final String text = (unit * (length ~/ unit.length + 1)).substring(
            0,
            length,
          );
          int micros = 1 << 30;
          for (int i = 0; i < 12; i++) {
            final Stopwatch watch = Stopwatch()..start();
            stripUnmatchableSpans(text);
            watch.stop();
            if (watch.elapsedMicroseconds < micros) {
              micros = watch.elapsedMicroseconds;
            }
          }
          return micros;
        }

        best(1000);
        // Quadratic work is 16 times as long; 200 us hides timer noise.
        expect(best(16000), lessThan(200 + best(4000) * 8));
      });
    }

    // The patterns these spans were cut with before, one by one.
    final RegExp link = RegExp(r'(?<=\])\([^)\s]*\)');
    final RegExp url = RegExp(
      r'(?:[a-z][a-z0-9+.\-]*://|www\.)\S+',
      caseSensitive: false,
    );

    test('links and URLs are cut exactly as the plain patterns say', () {
      const List<String> parts = <String>[
        'a', '1', '.', '-', '://', 'www.', 'WWW.', ' ', '\n', '/', ':', //
        'http://', '](', ')', '(', ']', 'É', '\u00a0', 'x.y',
      ];
      final Random random = Random(7);
      for (int i = 0; i < 20000; i++) {
        final String text = <String>[
          for (int n = random.nextInt(9); n >= 0; n--)
            parts[random.nextInt(parts.length)],
        ].join();
        expect(
          stripUnmatchableSpans(text),
          text.replaceAll(link, ' ').replaceAll(url, ' '),
          reason: text,
        );
      }
    });

    test('a URL may follow a digit, and keep its brackets', () {
      expect(stripUnmatchableSpans('1http://x.y tank'), '1  tank');
      expect(stripUnmatchableSpans('[a](http://x/b_(c)) tank'), '[a] ) tank');
    });
  });
}
