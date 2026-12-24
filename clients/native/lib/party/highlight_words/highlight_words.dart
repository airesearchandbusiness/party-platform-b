import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Words that make a message from someone else count as an @mention on this
/// device: a role name, a clan tag, an in-game name.
///
/// Device-local and never synced. The default is empty, and an empty list
/// changes nothing anywhere. Read it through `highlightWordsProvider`, which
/// sanitizes what is stored; write it with [normalizeHighlightWordInput].
const PartyStringListSetting kHighlightWords = PartyStringListSetting(
  'party_highlight_words',
  defaultValue: <String>[],
);

/// At most this many words. Enough for names, tags and roles; few enough to
/// review at a glance.
const int kHighlightWordsMax = 25;

/// Shortest word, in characters. One letter would match almost everything.
const int kHighlightWordMinLength = 2;

/// Longest word, in characters.
const int kHighlightWordMaxLength = 32;

/// Why [normalizeHighlightWordInput] turned a word down.
enum HighlightWordRejection {
  /// Nothing left after trimming.
  empty,

  /// Shorter than [kHighlightWordMinLength].
  tooShort,

  /// Longer than [kHighlightWordMaxLength].
  tooLong,

  /// Already in the list, ignoring case.
  duplicate,

  /// The list already has [kHighlightWordsMax] words.
  listFull,

  /// Holds a backtick, `||`, `<` or `://`. The matcher strips code,
  /// spoilers, mention tokens and links before it looks, so such a word
  /// could never match.
  unmatchable,
}

/// The outcome of [normalizeHighlightWordInput]: the cleaned word, or why it
/// was turned down.
@immutable
final class HighlightWordEdit {
  const HighlightWordEdit.accepted(String this.word) : rejection = null;

  const HighlightWordEdit.rejected(HighlightWordRejection this.rejection)
    : word = null;

  /// The word to store, when accepted.
  final String? word;

  /// Why the word was turned down, when rejected.
  final HighlightWordRejection? rejection;

  bool get isAccepted => word != null;

  @override
  bool operator ==(Object other) =>
      other is HighlightWordEdit &&
      other.word == word &&
      other.rejection == rejection;

  @override
  int get hashCode => Object.hash(word, rejection);

  @override
  String toString() => isAccepted
      ? 'HighlightWordEdit.accepted($word)'
      : 'HighlightWordEdit.rejected(${rejection!.name})';
}

final RegExp _innerWhitespace = RegExp(r'\s+');

/// Underscores that do not sit between two letters or digits: markdown
/// emphasis such as `_tank_` or `__tank__`. The matcher replaces them with a
/// space in message text, so `snake_case` stays one word while `_tank_`
/// reads as "tank". Words are cleaned the same way, so a stored word never
/// keeps an underscore that message text would lose.
final RegExp highlightEdgeUnderscores = RegExp(
  r'(?<![\p{L}\p{M}\p{N}])_+|_+(?![\p{L}\p{M}\p{N}])',
  unicode: true,
);

/// Cleans [raw] for adding to [existing]: trims it, collapses inner
/// whitespace to one space, strips one leading `@` and any underscores at
/// the edge of a word ([highlightEdgeUnderscores]), and checks length,
/// characters, duplicates (ignoring case) and the list size.
///
/// Length is counted in Unicode code points, so "名前" is two characters.
HighlightWordEdit normalizeHighlightWordInput(
  String raw,
  List<String> existing,
) {
  String word = raw.trim().replaceAll(_innerWhitespace, ' ');
  if (word.startsWith('@')) {
    word = word.substring(1).trim();
  }
  if (word.contains('_')) {
    word = word
        .replaceAll(highlightEdgeUnderscores, ' ')
        .trim()
        .replaceAll(_innerWhitespace, ' ');
  }
  if (word.isEmpty) {
    return const HighlightWordEdit.rejected(HighlightWordRejection.empty);
  }
  final int length = word.runes.length;
  if (length < kHighlightWordMinLength) {
    return const HighlightWordEdit.rejected(HighlightWordRejection.tooShort);
  }
  if (length > kHighlightWordMaxLength) {
    return const HighlightWordEdit.rejected(HighlightWordRejection.tooLong);
  }
  if (word.contains('`') ||
      word.contains('||') ||
      word.contains('<') ||
      word.contains('://')) {
    return const HighlightWordEdit.rejected(HighlightWordRejection.unmatchable);
  }
  final String folded = word.toLowerCase();
  if (existing.any((String other) => other.toLowerCase() == folded)) {
    return const HighlightWordEdit.rejected(HighlightWordRejection.duplicate);
  }
  if (existing.length >= kHighlightWordsMax) {
    return const HighlightWordEdit.rejected(HighlightWordRejection.listFull);
  }
  return HighlightWordEdit.accepted(word);
}

/// The stored list as it may be used: each entry cleaned as
/// [normalizeHighlightWordInput] would, invalid entries and duplicates
/// dropped, at most [kHighlightWordsMax] kept, in the stored order.
///
/// Guards against a hand-edited or corrupted settings row: the setting
/// accepts any list of strings, so it could hold hundreds of entries or
/// empty strings.
List<String> sanitizeStoredHighlightWords(List<String> stored) {
  final List<String> kept = <String>[];
  for (final String raw in stored) {
    if (kept.length >= kHighlightWordsMax) {
      break;
    }
    final HighlightWordEdit edit = normalizeHighlightWordInput(raw, kept);
    if (edit.word case final String word) {
      kept.add(word);
    }
  }
  return List<String>.unmodifiable(kept);
}
