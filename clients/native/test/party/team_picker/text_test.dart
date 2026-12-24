import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/team_picker/team_picker_message.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_text.dart';
import 'package:fluxer_app/shared/markdown/emoji_context_tsv.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';
import 'package:fluxer_markdown_native/fluxer_markdown_native.dart';

import '../../helpers/test_l10n.dart';
import 'support/team_picker_test_support.dart';

String _clean(String raw, [int max = 32]) =>
    cleanPickerText(raw, maxCharacters: max);

/// Parses the way the chat does, with emoji shortcodes on.
List<MdNode> _parse(String text) => parseFluxerMarkdownBinary(
  text,
  emojiContextTsv: buildFluxerEmojiContextTsv(text),
);

/// The visible text of [nodes]; fails on anything but plain text and emoji
/// the player typed as emoji.
String _plain(List<MdNode> nodes) {
  final StringBuffer out = StringBuffer();
  for (final MdNode node in nodes) {
    switch (node) {
      case MdText(:final String content):
        out.write(content);
      case MdSequence(:final List<MdNode> children):
        out.write(_plain(children));
      case MdEmoji(kind: MdStandardEmoji(:final String raw))
          when !raw.startsWith(':'):
        out.write(raw);
      case _:
        fail('unexpected ${node.runtimeType}');
    }
  }
  return out.toString();
}

TeamPickerRoll _roll(TeamPickerResult result, TeamPickerMode mode) =>
    TeamPickerRoll(
      result: result,
      mode: mode,
      rollNumber: 2,
      at: DateTime(2026),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(EmojiRegistry.preload);

  group('cleanPickerText', () {
    const String zwjFamily = '\u{1F468}\u200D\u{1F469}\u200D\u{1F467}';
    final Map<String, (String, String)> cases = <String, (String, String)>{
      'line breaks and tabs': (
        'a\nb\r\nc\td\u2028e\u2029f\u0085g',
        'a b c d e f g',
      ),
      'control characters': ('a\u0000b\u001Bc\u0090d', 'abcd'),
      'direction overrides': ('\u202Eevil\u202C\u2066x\u2069\u200F', 'evilx'),
      'zero-width space and BOM': ('a\u200Bb\uFEFFc', 'abc'),
      'spaces': ('  a \u00A0  b  ', 'a b'),
      'joined emoji': (zwjFamily, zwjFamily),
      'variation selector': ('\u2764\uFE0F', '\u2764\uFE0F'),
      'lone surrogates': ('a\uD83Db\uDE00', 'a\uFFFDb\uFFFD'),
      'nothing visible': ('\u200D\uFE0F \u202E\n', ''),
      'only spaces and fillers': (' \u00A0\u3164\u2800\u2060 ', ''),
      'empty': ('', ''),
    };
    for (final MapEntry(key: String name, :(String, String) value)
        in cases.entries) {
      test(name, () => expect(_clean(value.$1), value.$2));
    }

    test('cuts whole characters and ends in an ellipsis', () {
      expect(_clean('abcdef', 6), 'abcdef');
      expect(_clean('abcdefg', 6), 'abcde…');
      expect(_clean('$zwjFamily$zwjFamily$zwjFamily', 2), '$zwjFamily…');
      expect(_clean('abcd efg', 6), 'abcd…');
    });

    test('is stable when run again', () {
      for (final (String raw, _) in cases.values) {
        expect(_clean(_clean(raw)), _clean(raw));
      }
    });
  });

  group('escapePickerMarkdown', () {
    for (final String character in r'[]()\*_~`@#-|:<>'.split('')) {
      test('escapes $character', () {
        expect(escapePickerMarkdown('a${character}b'), 'a\\${character}b');
      });
    }

    test('leaves everything else alone', () {
      const String text = 'Ann.a! 1+1=2 "x" {y} /me \$5 é 日本 \u{1F600}';
      expect(escapePickerMarkdown(text), text);
    });
  });

  test('people with one name are numbered in id order', () {
    final List<TeamPickerPerson> out = disambiguateNames(<TeamPickerPerson>[
      const TeamPickerPerson.guest(number: 1, name: 'alex'),
      pickerPerson('200', 'Alex'),
      pickerPerson('30', 'ALEX'),
      pickerPerson('40', 'Alex (2)'),
      pickerPerson('50', 'Bob'),
    ]);
    expect(out.map((TeamPickerPerson p) => p.name), <String>[
      'alex (4)',
      'Alex (3)',
      'ALEX',
      'Alex (2)',
      'Bob',
    ]);
    expect(disambiguateNames(out), out);
  });

  group('parseListInput', () {
    test('one entry per line, commas kept', () {
      expect(parseListInput('Ascent, B\r\nBind\n\n Haven ').items, <String>[
        'Ascent, B',
        'Bind',
        'Haven',
      ]);
    });

    test('commas on a single line; repeats dropped ignoring case', () {
      expect(parseListInput('\nAscent, bind,, Bind ,Haven\n').items, <String>[
        'Ascent',
        'bind',
        'Haven',
      ]);
    });

    test('roles may repeat, and one is enough', () {
      expect(
        parseListInput('DPS, dps, Tank', minItems: 1, keepRepeats: true).items,
        <String>['DPS', 'dps', 'Tank'],
      );
      expect(parseListInput('Tank', minItems: 1).rejection, isNull);
    });

    test('rejections', () {
      expect(parseListInput('').rejection, ListInputRejection.tooFew);
      expect(parseListInput('a, A').rejection, ListInputRejection.tooFew);
      expect(
        parseListInput(
          <int>[for (int i = 0; i < 51; i++) i].join(','),
        ).rejection,
        ListInputRejection.tooMany,
      );
      expect(
        parseListInput(
          <int>[for (int i = 0; i < 50; i++) i].join(','),
        ).rejection,
        isNull,
      );
      expect(
        parseListInput('a,${'b' * 4000}').rejection,
        ListInputRejection.tooLong,
      );
    });

    test('a long entry is cut', () {
      expect(
        parseListInput('a,${'b' * 100}').items.last.length,
        kTeamPickerMaxItemCharacters,
      );
    });
  });

  group('a posted message is plain text to the real parser', () {
    const List<String> names = <String>[
      '@everyone',
      '@here',
      '<@1>',
      '<@!1>',
      '<@&1>',
      '<#1>',
      '<id:customize>',
      '</play:123>',
      '<t:1700000000:R>',
      r'trailing\',
      r'\*x\*',
      '```sh',
      '`code`',
      '||x||',
      '**b** __u__ ~~s~~',
      '*i* _j_ snake_case_name',
      '[a](https://evil.example)',
      'https://evil.example/x',
      'http://evil.example',
      '<https://evil.example>',
      'www.evil.example',
      'a@evil.example',
      'mailto:a@evil.example',
      '+1 555 123 4567',
      'fluxer.gg/abc',
      ':smile:',
      '<:kek:123>',
      '<a:kek:123>',
      '# heading',
      '-# small',
      '- item',
      '1. item',
      '> quote',
      '>>> quote',
      '> [!NOTE]',
      '| a | b |',
      '---',
      'Anna',
      '\u{1F468}\u200D\u{1F469}\u200D\u{1F467}',
      '\u202Eevil\nline',
    ];

    void expectPlain(TeamPickerRoll roll) {
      final String shown = describeTeamPickerRoll(testL10n, roll);
      expect(
        _plain(_parse(buildTeamPickerMessage(testL10n, roll))),
        shown,
        reason: shown,
      );
    }

    test('each name alone, in every mode', () {
      for (final String raw in names) {
        final String name = _clean(raw);
        final TeamPickerPerson person = pickerPerson('1', name);
        final TeamPickerPerson other = pickerPerson('2', 'Bob');
        expectPlain(
          _roll(
            TeamsResult(<List<TeamPickerPerson>>[
              <TeamPickerPerson>[person, other],
              <TeamPickerPerson>[pickerPerson('3', 'Cleo')],
            ]),
            TeamPickerMode.teams,
          ),
        );
        expectPlain(
          _roll(
            OrderResult(<TeamPickerOrderEntry>[
              (person: other, role: name),
              (person: person, role: null),
            ]),
            TeamPickerMode.order,
          ),
        );
        expectPlain(
          _roll(PersonResult(person, outOf: 6), TeamPickerMode.onePerson),
        );
        expectPlain(_roll(ListResult(name, outOf: 6), TeamPickerMode.fromList));
      }
    });

    test('all names together, so one cannot close what another opened', () {
      expectPlain(
        _roll(
          TeamsResult(<List<TeamPickerPerson>>[
            <TeamPickerPerson>[
              for (final (int i, String raw) in names.indexed)
                pickerPerson('$i', _clean(raw)),
            ],
            <TeamPickerPerson>[
              for (final (int i, String raw) in names.indexed)
                pickerPerson('${i + 100}', _clean(raw)),
            ],
          ]),
          TeamPickerMode.teams,
        ),
      );
    });

    test('known quirk: an underscore after ï shows its backslash', () {
      // The last UTF-8 byte of ï is 0xAF, and the parser then leaves the
      // escape in place. Nothing is formatted, so it is only cosmetic.
      expect(_plain(_parse(escapePickerMarkdown('naï_ve'))), r'naï\_ve');
      expect(_plain(_parse(escapePickerMarkdown('nai_ve'))), 'nai_ve');
    });
  });
}
