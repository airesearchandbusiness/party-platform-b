import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/material_ui.dart' show StringCharacters;
import 'package:fluxer_app/party/spoken_roster/roster_name.dart';

void main() {
  const Map<String, (String, String?)> cases = <String, (String, String?)>{
    'a plain name': ('Ada', 'Ada'),
    'accents': ('Zoë Müller', 'Zoë Müller'),
    'a combining accent': ('Zoe\u0308', 'Zoe\u0308'),
    'Chinese and Japanese': ('小明ひろ', '小明ひろ'),
    'Arabic inside bidi overrides': ('\u202Eأحمد\u202C\u200F', 'أحمد'),
    'zero-width characters': ('A\u200Bd\u2060a\uFEFF', 'Ada'),
    'inner apostrophe, hyphen and dot': ("O'Neil-Jr.x", "O'Neil-Jr.x"),
    'a custom emoji': ('Ada <:pog:12345> <a:dance:678>', 'Ada'),
    'user, role and channel mentions': ('Ada <@123> <@!4> <@&5> <#6>', 'Ada'),
    'emoji and a flag': ('🎮 Ada 🇩🇪', 'Ada'),
    'a skin tone and a joiner': ('Sam👋🏽👩‍🚀', 'Sam'),
    'a keycap keeps its digit': ('Ada 1\uFE0F\u20E3', 'Ada 1'),
    'a skin tone alone': ('Sam\u{1F3FD}', 'Sam'),
    'digits are kept': ('Player 42', 'Player 42'),
    'markdown': ('**Ada** ~~the~~ `cat`', 'Ada the cat'),
    'underscores': ('dark_knight', 'dark knight'),
    'speech markup': ('<speak>Ada</speak>', 'speak Ada speak'),
    'a link': ('Ada https://evil.example/x?y=1', 'Ada'),
    'line breaks separate words': ('Ada\n\tthe\r\ngreat', 'Ada the great'),
    'control characters': ('A\u0000d\u0007a\u009B', 'Ada'),
    'a long run of one letter': ('aaaaaaaa', 'aa'),
    'a run in mixed case': ('AaAaAaAa', 'AA'),
    'three of a letter stay': ('Aaah', 'Aaah'),
    'long digits': ('Bot 1234567890', 'Bot 1234'),
    'emoji only': ('🎮🔥✨', null),
    'punctuation only': ('*** ... ---', null),
    'empty': ('', null),
    'a lone surrogate': ('Ada\uD83D', 'Ada'),
  };
  cases.forEach((String description, (String, String?) c) {
    test(description, () => expect(speakableRosterName(c.$1), c.$2));
  });

  test('stacked combining marks are cut to two', () {
    expect(speakableRosterName('Z${'\u0301' * 40}o'), 'Z\u0301\u0301o');
  });

  test('a name of 5000 characters stays short', () {
    final String name = speakableRosterName('ab' * 2500)!;
    expect(name.characters.length, kRosterNameMaxLength);
  });

  test('a long name ends at a word when enough is left', () {
    expect(
      speakableRosterName('The Quick Brown Foxes Jumped Over Us'),
      'The Quick Brown Foxes Jumped',
    );
    // The break after 5 characters would lose nearly everything.
    expect(
      speakableRosterName('Abcde fghijklmnopqrstuvwxyzabcdefghij'),
      'Abcde fghijklmnopqrstuvwxyzabcde',
    );
    // A word that ends exactly at the limit is kept whole.
    expect(
      speakableRosterName('Abcdefghijklmnopq rstuvwxyzabcde x'),
      'Abcdefghijklmnopq rstuvwxyzabcde',
    );
  });

  test('the look at the raw name never splits a surrogate pair', () {
    // The pair straddles unit 128; half of it would be a broken character.
    final String raw = '${'ab ' * 42}a𝒳yz';
    expect(raw.codeUnitAt(127) & 0xFC00, 0xD800);
    final String name = speakableRosterName(raw)!;
    expect(name.runes.where((int r) => r >= 0xD800 && r < 0xE000), isEmpty);
  });
}
