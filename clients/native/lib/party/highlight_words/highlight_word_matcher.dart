import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';

// Parts of a message where a highlight word does not count. Each is
// replaced by a space, so the text on either side stays separate words.
final RegExp _fencedCode = RegExp(r'```[\s\S]*?```');
final RegExp _inlineCode = RegExp(r'(`+)[\s\S]*?\1');
final RegExp _spoiler = RegExp(r'\|\|[\s\S]*?\|\|');
// <@id>, <@!id>, <@&id>, <#id>, <:name:id>, <a:name:id>, <t:...>. No "<"
// inside, so repeated "<@" does not search the rest of the text each time.
final RegExp _angleToken = RegExp(r'<(?:@[!&]?|#|a?:[^:\s<>]+:|t:)[^<>\s]+>');
final RegExp _linkEnd = RegExp(r'[)\s]');
final RegExp _unbrokenRun = RegExp(r'\S+');
final RegExp _schemeEnd = RegExp(r'://\S');
final RegExp _www = RegExp(r'www\.\S', caseSensitive: false);

/// Cuts the `(url)` of `[text](url)`: what `(?<=\])\([^)\s]*\)` matches. The
/// visible text stays matchable. That pattern takes quadratic time on
/// repeated "](", so this searches each stretch once.
String _stripLinkTargets(String content) {
  final StringBuffer kept = StringBuffer();
  int from = 0;
  int at = content.indexOf('](');
  while (at != -1) {
    final int end = content.indexOf(_linkEnd, at + 2);
    if (end == -1) {
      break;
    }
    if (content[end] == ')') {
      kept
        ..write(content.substring(from, at + 1))
        ..write(' ');
      from = end + 1;
    }
    at = content.indexOf('](', end + 1);
  }
  return from == 0
      ? content
      : (kept..write(content.substring(from))).toString();
}

/// Cuts bare URLs, from a scheme or "www." to the next space: what
/// `(?:[a-z][a-z0-9+.\-]*://|www\.)\S+` matches, ignoring case. That pattern
/// takes quadratic time on any long word, so this looks for "://" first and
/// then back for the scheme.
String _stripBareUrls(String content) {
  if (!content.contains('://') && !content.contains(_www)) {
    return content;
  }
  return content.replaceAllMapped(_unbrokenRun, (Match match) {
    final String run = match[0]!;
    final int start = _urlStart(run);
    return start == -1 ? run : '${run.substring(0, start)} ';
  });
}

/// Where the first URL in [run], a text without spaces, starts; -1 when it
/// has none.
int _urlStart(String run) {
  final int www = run.indexOf(_www);
  int searched = 0;
  for (final Match end in _schemeEnd.allMatches(run)) {
    int? start;
    for (int i = end.start - 1; i >= searched; i--) {
      final int unit = run.codeUnitAt(i);
      final int lower = unit | 0x20;
      if (lower >= 0x61 && lower <= 0x7a) {
        start = i;
      } else if (!_isSchemeSymbol(unit)) {
        break;
      }
    }
    if (start != null) {
      return www == -1 || start < www ? start : www;
    }
    searched = end.start;
  }
  return www;
}

/// A digit, "+", "." or "-".
bool _isSchemeSymbol(int unit) =>
    (unit >= 0x30 && unit <= 0x39) ||
    unit == 0x2b ||
    unit == 0x2e ||
    unit == 0x2d;

/// [content] with code blocks, inline code, spoilers, mention, channel,
/// emoji and timestamp tokens, link targets and bare URLs replaced by a
/// space each, and underscore emphasis (`_tank_`, `__tank__`) turned into
/// spaces ([highlightEdgeUnderscores]) so the word inside it counts. Quotes
/// are left alone: a word in a quote counts.
///
/// Takes time in proportion to the length of [content]: anyone can send a
/// message of thousands of characters without a space.
String stripUnmatchableSpans(String content) => _stripBareUrls(
  _stripLinkTargets(
    content
        .replaceAll(_fencedCode, ' ')
        .replaceAll(_inlineCode, ' ')
        .replaceAll(_spoiler, ' ')
        .replaceAll(_angleToken, ' '),
  ),
).replaceAll(highlightEdgeUnderscores, ' ');

/// A letter, a combining mark, a digit or an underscore: what a highlight
/// word may not touch on a side that is itself such a character.
const String _kWordClass = r'[\p{L}\p{M}\p{N}_]';
final RegExp _wordChar = RegExp('^$_kWordClass\$', unicode: true);

bool _isWordChar(int rune) => _wordChar.hasMatch(String.fromCharCode(rune));

/// The pattern for one word: inner spaces match any run of whitespace, and
/// an end that is a word character must not touch another one, so "tank"
/// does not match "tanks" or "Stank" while `[KRT]` matches `[KRT]gg`.
String _wordPattern(String word) {
  final String body = word.split(' ').map(RegExp.escape).join(r'\s+');
  final String before = _isWordChar(word.runes.first)
      ? '(?<!$_kWordClass)'
      : '';
  final String after = _isWordChar(word.runes.last) ? '(?!$_kWordClass)' : '';
  return '$before$body$after';
}

RegExp _defaultBuildRegExp(String source) =>
    RegExp(source, unicode: true, caseSensitive: false);

/// Finds the player's highlight words in message text.
///
/// Matching is whole-word and ignores case using Dart's simple Unicode case
/// folding: "É" matches "é", but German "ß" does not match "SS" and the
/// Turkish dotted and dotless i fold as in other languages. Text is not
/// normalized, so a precomposed "é" and "e" plus a combining accent are
/// different. Scripts written without spaces (Chinese, Japanese) match only
/// where the word is next to a non-letter.
@immutable
final class HighlightWordMatcher {
  const HighlightWordMatcher._(this._pattern, this.words);

  /// Compiles [words] into one pattern, longest word first. The list is
  /// sanitized first ([sanitizeStoredHighlightWords]).
  ///
  /// Never throws: if the pattern cannot be built it logs a warning and
  /// returns [empty], so one bad entry cannot break message handling.
  /// [buildRegExp] is a test seam.
  factory HighlightWordMatcher.compile(
    List<String> words, {
    @visibleForTesting RegExp Function(String source)? buildRegExp,
  }) {
    final List<String> clean = sanitizeStoredHighlightWords(words);
    if (clean.isEmpty) {
      return empty;
    }
    final List<String> longestFirst = List<String>.of(clean)
      ..sort((String a, String b) => b.length.compareTo(a.length));
    final String source = longestFirst
        .map((String word) => '(?:${_wordPattern(word)})')
        .join('|');
    try {
      return HighlightWordMatcher._(
        (buildRegExp ?? _defaultBuildRegExp)(source),
        clean,
      );
    } on FormatException catch (error) {
      talker.warning(
        '[HighlightWords] could not compile ${clean.length} words; '
        'highlighting is off: ${error.message}',
      );
      return empty;
    }
  }

  /// Matches nothing; [matches] returns false at once.
  static const HighlightWordMatcher empty = HighlightWordMatcher._(
    null,
    <String>[],
  );

  final RegExp? _pattern;

  /// The words this matcher looks for, as sanitized.
  final List<String> words;

  bool get isEmpty => _pattern == null;

  /// Whether [content] holds one of the words. [content] is used as given;
  /// call [stripUnmatchableSpans] first for message text.
  bool matches(String content) {
    final RegExp? pattern = _pattern;
    if (pattern == null || content.isEmpty) {
      return false;
    }
    return pattern.hasMatch(content);
  }
}

/// How many answers each matcher remembers.
const int _kMaxAnswers = 256;

/// The latest answers of each matcher, by message id, content length and
/// content hash: no message text is kept, and an edit asks again. Goes away
/// with its matcher.
final Expando<Map<(String, int, int), bool>> _answers =
    Expando<Map<(String, int, int), bool>>('highlightWordAnswers');

/// Whether a message by [authorId] with [content] counts as a highlight for
/// the signed-in user [currentUserId]: the list is not empty, someone else
/// wrote it, and a word appears outside code, spoilers, links and mention
/// tokens.
///
/// The triage, toast, sound and speech paths and each rebuild of the row ask
/// about the same message; with its [messageId] the text is searched once.
bool highlightWordsMatch({
  required HighlightWordMatcher matcher,
  required String content,
  required String authorId,
  required String? currentUserId,
  String? messageId,
}) {
  if (matcher.isEmpty || currentUserId == null || authorId == currentUserId) {
    return false;
  }
  bool search() => matcher.matches(stripUnmatchableSpans(content));
  if (messageId == null) {
    return search();
  }
  final Map<(String, int, int), bool> answers = _answers[matcher] ??=
      <(String, int, int), bool>{};
  final (String, int, int) key = (messageId, content.length, content.hashCode);
  final bool? known = answers[key];
  if (known != null) {
    return known;
  }
  if (answers.length >= _kMaxAnswers) {
    answers.remove(answers.keys.first);
  }
  return answers[key] = search();
}
