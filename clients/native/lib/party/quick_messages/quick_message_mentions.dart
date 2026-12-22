import 'package:fluxer_markdown/fluxer_markdown.dart'
    show isInvisibleContentCodePoint;

/// One or more `@` directly before "everyone" or "here", or a role mention.
/// The server's parser matches `@everyone` and `@here` anywhere in the text,
/// also inside a word.
final RegExp _massMention = RegExp(
  r'@+(?=everyone|here)|<@&\d+>',
  caseSensitive: false,
);

final RegExp _spaces = RegExp(r'\s+');

/// Form feed: not drawn, and removed by the server before it reads mentions.
const int _kFormFeed = 0x0c;

/// Returns [text] without anything that would ping everyone, everyone
/// online, or a role.
///
/// A key press in the middle of a match must never ping a whole community.
/// The `@` is taken away rather than broken up with a zero-width character,
/// because the server strips some of those and would restore the ping. For
/// the same reason invisible characters inside a ping do not hide it from
/// this check. Mentions of one person (`<@id>`) stay.
///
/// Accepted side effect: an address such as `me@here.com` loses its `@`,
/// because the server would read `@here` in it as a ping.
///
/// Text without a mass mention comes back unchanged. Running it twice gives
/// the same result as running it once.
String neutralizeMassMentions(String text) {
  String current = text;
  while (true) {
    final String next = _removeOnce(current);
    if (next == current) {
      break;
    }
    // Repeat: taking one ping out can join the parts of another.
    current = next;
  }
  return current == text ? text : current.replaceAll(_spaces, ' ').trim();
}

/// Whether [neutralizeMassMentions] would take a ping out of [text].
bool hasMassMention(String text) => neutralizeMassMentions(text) != text;

String _removeOnce(String text) {
  // The visible text, and for each of its code units where it came from.
  final StringBuffer visible = StringBuffer();
  final List<int> source = <int>[];
  int offset = 0;
  for (final int rune in text.runes) {
    final int width = rune > 0xffff ? 2 : 1;
    if (rune != _kFormFeed && !isInvisibleContentCodePoint(rune)) {
      visible.writeCharCode(rune);
      for (int i = 0; i < width; i++) {
        source.add(offset + i);
      }
    }
    offset += width;
  }
  final StringBuffer out = StringBuffer();
  int copied = 0;
  for (final RegExpMatch match in _massMention.allMatches(visible.toString())) {
    out.write(text.substring(copied, source[match.start]));
    copied = source[match.end - 1] + 1;
  }
  if (copied == 0) {
    return text;
  }
  out.write(text.substring(copied));
  return out.toString();
}
