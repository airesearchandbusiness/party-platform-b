import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';

// Parts of a message where a highlight word does not count. Each is
// replaced by a space, so the text on either side stays separate words.
final RegExp _fencedCode = RegExp(r'```[\s\S]*?```');
final RegExp _inlineCode = RegExp(r'(`+)[\s\S]*?\1');
final RegExp _spoiler = RegExp(r'\|\|[\s\S]*?\|\|');
// <@id>, <@!id>, <@&id>, <#id>, <:name:id>, <a:name:id>, <t:...>.
final RegExp _angleToken = RegExp(r'<(?:@[!&]?|#|a?:[^:\s>]+:|t:)[^>\s]+>');
// The (url) of [text](url); the visible text stays matchable.
final RegExp _linkTarget = RegExp(r'(?<=\])\([^)\s]*\)');
final RegExp _bareUrl = RegExp(
  r'(?:[a-z][a-z0-9+.\-]*://|www\.)\S+',
  caseSensitive: false,
);

/// [content] with code blocks, inline code, spoilers, mention, channel,
/// emoji and timestamp tokens, link targets and bare URLs replaced by a
/// space each, and underscore emphasis (`_tank_`, `__tank__`) turned into
/// spaces ([highlightEdgeUnderscores]) so the word inside it counts. Quotes
/// are left alone: a word in a quote counts.
String stripUnmatchableSpans(String content) => content
    .replaceAll(_fencedCode, ' ')
    .replaceAll(_inlineCode, ' ')
    .replaceAll(_spoiler, ' ')
    .replaceAll(_angleToken, ' ')
    .replaceAll(_linkTarget, ' ')
    .replaceAll(_bareUrl, ' ')
    .replaceAll(highlightEdgeUnderscores, ' ');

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

/// Whether a message by [authorId] with [content] counts as a highlight for
/// the signed-in user [currentUserId]: the list is not empty, someone else
/// wrote it, and a word appears outside code, spoilers, links and mention
/// tokens.
bool highlightWordsMatch({
  required HighlightWordMatcher matcher,
  required String content,
  required String authorId,
  required String? currentUserId,
}) {
  if (matcher.isEmpty || currentUserId == null || authorId == currentUserId) {
    return false;
  }
  return matcher.matches(stripUnmatchableSpans(content));
}
