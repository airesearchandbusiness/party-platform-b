import 'package:flutter/widgets.dart' show StringCharacters;
import 'package:fluxer_app/features/chat/utils/messages/message_content_stripper.dart';

/// The longest name that is read aloud, in characters as a person counts
/// them (grapheme clusters).
const int kRosterNameMaxLength = 32;

/// How much of a raw name is looked at, in UTF-16 units.
const int _kMaxRawUnits = 128;

/// A word break before this many characters is not used to shorten a name:
/// too little of the name would be left.
const int _kMinWordBreak = 16;

/// Tokens that mean something in a message and nothing when spoken.
final List<RegExp> _tokens = <RegExp>[
  MessageContentPatterns.customEmoji,
  MessageContentPatterns.userMention,
  MessageContentPatterns.roleMention,
  MessageContentPatterns.channelMention,
  MessageContentPatterns.url,
];

/// Everything invisible or pictographic. Tab, the line breaks and NEL are
/// left for the whitespace step, so that they still separate words. Never
/// `\p{Emoji}` here: it matches the ASCII digits.
final RegExp _unspoken = RegExp(
  r'[\u0000-\u0008\u000E-\u001F\u007F-\u0084\u0086-\u009F' // C0 and C1
  r'\p{Cf}\p{Cs}\p{Co}' // zero-width, bidi marks, lone surrogates, private
  r'\u{180B}-\u{180F}\u{FE00}-\u{FE0F}\u{E0100}-\u{E01EF}' // variation
  r'\u{20E3}' // the box around a keycap digit
  r'\u{1F1E6}-\u{1F1FF}\u{1F3FB}-\u{1F3FF}' // flags and skin tones
  r'\p{Extended_Pictographic}\p{So}]',
  unicode: true,
);

/// More than two combining marks on one character ("Zalgo" text).
final RegExp _stackedMarks = RegExp(r'(\p{M}{2})\p{M}+', unicode: true);

/// Markup and code punctuation that a voice would spell out.
final RegExp _markup = RegExp(r'[*_~`|#<>\[\](){}\\/=+]');

final RegExp _repeated = RegExp(
  r'(.)\1{3,}',
  unicode: true,
  caseSensitive: false,
  dotAll: true,
);
final RegExp _longNumber = RegExp(r'(\p{Nd}{4})\p{Nd}+', unicode: true);
final RegExp _whitespace = RegExp(r'[\s\u0085]+');
final RegExp _sayable = RegExp(r'[\p{L}\p{N}]', unicode: true);

/// [raw], a name someone else chose, as a voice should say it: no markup,
/// links, emoji or invisible characters, no endless repeats, and short.
/// Null when nothing sayable is left.
String? speakableRosterName(String raw) {
  String name = _firstUnits(raw);
  for (final RegExp token in _tokens) {
    name = name.replaceAll(token, '');
  }
  name = name
      .replaceAll(_unspoken, '')
      .replaceAllMapped(_stackedMarks, (Match m) => m.group(1)!)
      .replaceAll(_markup, ' ')
      .replaceAllMapped(_repeated, (Match m) => '${m.group(1)}${m.group(1)}')
      .replaceAllMapped(_longNumber, (Match m) => m.group(1)!)
      .replaceAll(_whitespace, ' ')
      .trim();
  name = _shortened(name);
  return _sayable.hasMatch(name) ? name : null;
}

String _firstUnits(String raw) {
  if (raw.length <= _kMaxRawUnits) {
    return raw;
  }
  final bool splitsPair =
      (raw.codeUnitAt(_kMaxRawUnits - 1) & 0xFC00) == 0xD800 &&
      (raw.codeUnitAt(_kMaxRawUnits) & 0xFC00) == 0xDC00;
  return raw.substring(0, splitsPair ? _kMaxRawUnits - 1 : _kMaxRawUnits);
}

String _shortened(String name) {
  final List<String> characters = name.characters.toList(growable: false);
  if (characters.length <= kRosterNameMaxLength) {
    return name;
  }
  // A space right after the limit counts: the word before it is whole.
  final int wordBreak = characters.lastIndexOf(' ', kRosterNameMaxLength);
  final int end = wordBreak >= _kMinWordBreak
      ? wordBreak
      : kRosterNameMaxLength;
  return characters.take(end).join().trimRight();
}
