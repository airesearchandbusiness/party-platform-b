import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';

HighlightWordEdit _ok(String word) => HighlightWordEdit.accepted(word);
HighlightWordEdit _no(HighlightWordRejection reason) =>
    HighlightWordEdit.rejected(reason);

void main() {
  test('the setting is device-local, Party-prefixed and empty by default', () {
    expect(kHighlightWords.name, 'party_highlight_words');
    expect(kHighlightWords.defaultValue, isEmpty);
    expect(kHighlightWordsMax, 25);
    expect(kHighlightWordMinLength, 2);
    expect(kHighlightWordMaxLength, 32);
  });

  group('normalizeHighlightWordInput', () {
    final List<String> some = <String>['tank', '[KRT]'];
    final Map<String, (List<String>, HighlightWordEdit)> table =
        <String, (List<String>, HighlightWordEdit)>{
          'tank': (<String>[], _ok('tank')),
          '  healer  ': (<String>[], _ok('healer')),
          'main   \t tank': (<String>[], _ok('main tank')),
          '@Dima': (<String>[], _ok('Dima')),
          '@@Dima': (<String>[], _ok('@Dima')),
          '@ Dima': (<String>[], _ok('Dima')),
          'Señor': (<String>[], _ok('Señor')),
          'Дима': (<String>[], _ok('Дима')),
          '名前': (<String>[], _ok('名前')),
          'MiXeD': (<String>[], _ok('MiXeD')),
          // Underscores at a word edge are emphasis in message text, so the
          // word drops them; inner ones stay.
          '_tank_': (<String>[], _ok('tank')),
          '__main tank__': (<String>[], _ok('main tank')),
          'tank_main': (<String>[], _ok('tank_main')),
          '_x_': (<String>[], _no(HighlightWordRejection.tooShort)),
          '__': (<String>[], _no(HighlightWordRejection.empty)),
          '': (<String>[], _no(HighlightWordRejection.empty)),
          '   ': (<String>[], _no(HighlightWordRejection.empty)),
          '@': (<String>[], _no(HighlightWordRejection.empty)),
          'a': (<String>[], _no(HighlightWordRejection.tooShort)),
          '名': (<String>[], _no(HighlightWordRejection.tooShort)),
          'x' * 32: (<String>[], _ok('x' * 32)),
          'x' * 33: (<String>[], _no(HighlightWordRejection.tooLong)),
          'TANK': (some, _no(HighlightWordRejection.duplicate)),
          '@Tank': (some, _no(HighlightWordRejection.duplicate)),
          '[krt]': (some, _no(HighlightWordRejection.duplicate)),
          'tanks`': (<String>[], _no(HighlightWordRejection.unmatchable)),
          'a||b': (<String>[], _no(HighlightWordRejection.unmatchable)),
          '<@123>': (<String>[], _no(HighlightWordRejection.unmatchable)),
          'https://x': (<String>[], _no(HighlightWordRejection.unmatchable)),
          'healer': (
            <String>[for (int i = 0; i < 25; i++) 'w$i'],
            _no(HighlightWordRejection.listFull),
          ),
          'w3': (
            <String>[for (int i = 0; i < 25; i++) 'w$i'],
            _no(HighlightWordRejection.duplicate),
          ),
        };
    for (final MapEntry<String, (List<String>, HighlightWordEdit)> row
        in table.entries) {
      test('"${row.key}" with ${row.value.$1.length} words', () {
        expect(
          normalizeHighlightWordInput(row.key, row.value.$1),
          row.value.$2,
        );
      });
    }

    test('mixed case keeps what the player typed', () {
      final HighlightWordEdit edit = normalizeHighlightWordInput(
        'KrT',
        <String>[],
      );
      expect(edit.isAccepted, isTrue);
      expect(edit.word, 'KrT');
      expect(edit.rejection, isNull);
    });
  });

  group('sanitizeStoredHighlightWords', () {
    test('drops junk and duplicates and keeps the first 25', () {
      final List<String> stored = <String>[
        '',
        '   ',
        'a',
        'tank',
        'TANK',
        '@healer',
        'code`',
        'x' * 40,
        for (int i = 0; i < 500; i++) 'word$i',
      ];
      final List<String> clean = sanitizeStoredHighlightWords(stored);
      expect(clean, hasLength(25));
      expect(clean.take(3), <String>['tank', 'healer', 'word0']);
      expect(clean.last, 'word22');
      expect(() => clean.add('more'), throwsUnsupportedError);
    });

    test('a clean list comes back unchanged', () {
      expect(sanitizeStoredHighlightWords(<String>['tank', '[KRT]']), <String>[
        'tank',
        '[KRT]',
      ]);
      expect(sanitizeStoredHighlightWords(<String>[]), isEmpty);
    });
  });
}
