import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_command.dart'
    show kRoleMentionWirePattern;
import 'package:fluxer_app/party/quick_messages/quick_message_mentions.dart';

/// What the server drops from a message before it looks for mentions
/// (normalizeString in platform/packages/schema SchemaPrimitives.ts), and
/// more: everything that is not drawn.
final RegExp _notDrawn = RegExp(
  '[\u000c\u00ad\u034f\u061c\u180e\u200b-\u200f\u202a-\u202e'
  '\u2060-\u2069\ufe00-\ufe0f\ufeff]',
);

void _expectSafe(String input) {
  final String output = neutralizeMassMentions(input);
  final String seen = output.replaceAll(_notDrawn, '').toLowerCase();
  final String why = '${Uri.encodeComponent(input)} -> $output';
  expect(seen, isNot(contains('@everyone')), reason: why);
  expect(seen, isNot(contains('@here')), reason: why);
  expect(
    RegExp(kRoleMentionWirePattern.pattern).hasMatch(seen),
    isFalse,
    reason: why,
  );
  expect(neutralizeMassMentions(output), output, reason: 'stable: $why');
}

void main() {
  const Map<String, String> cases = <String, String>{
    '@everyone go': 'everyone go',
    'go @here': 'go here',
    '@EveryOne': 'EveryOne',
    '@@everyone': 'everyone',
    r'\@everyone': r'\everyone',
    '**@here**': '**here**',
    '@\u200beveryone': '\u200beveryone',
    '\u200b@\u202e\u000chere': '\u200b\u202e here',
    '<@&42>': '',
    'tank <@&42> now': 'tank now',
    '<@<@&1>&2>': '',
    '<@\u200b&42>': '',
    '@<@&1>everyone': 'everyone',
    // Accepted: the server would read "@here" in it.
    'me@here.com': 'mehere.com',
  };
  cases.forEach((String input, String output) {
    test('${Uri.encodeComponent(input)} becomes "$output"', () {
      expect(neutralizeMassMentions(input), output);
      expect(hasMassMention(input), isTrue);
      _expectSafe(input);
    });
  });

  for (final String text in <String>[
    'hello  there',
    '<@7> and <@!8>',
    'mail me@example.com',
    'everyone is here',
    'family \u{1F468}\u200d\u{1F469}',
    '<#12> <:pog:34>',
    '',
  ]) {
    test('"$text" is left exactly as it is', () {
      expect(neutralizeMassMentions(text), text);
      expect(hasMassMention(text), isFalse);
    });
  }

  test('no combination of the parts leaves a ping', () {
    const List<String> parts = <String>[
      '@',
      'everyone',
      'HERE',
      '<@&1>',
      '<@',
      '&2>',
      '\u200b',
      ' ',
      r'\',
    ];
    for (final String a in parts) {
      for (final String b in parts) {
        for (final String c in parts) {
          for (final String d in parts) {
            _expectSafe('$a$b$c$d');
            _expectSafe('$a$b${c}x$d$a');
          }
        }
      }
    }
  });
}
