import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/party/highlight_words/highlight_word_matcher.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_dart/export.dart';

/// The player's highlight words as they are used: the stored list after
/// [sanitizeStoredHighlightWords].
final Provider<List<String>> highlightWordsProvider = Provider<List<String>>(
  (Ref ref) => sanitizeStoredHighlightWords(
    ref.watch(partySettingProvider(kHighlightWords)),
  ),
  name: 'highlightWordsProvider',
);

/// The compiled matcher for the player's highlight words. Compiled once per
/// change of the list; [HighlightWordMatcher.empty] while the list is empty.
final Provider<HighlightWordMatcher> highlightWordMatcherProvider =
    Provider<HighlightWordMatcher>(
      (Ref ref) =>
          HighlightWordMatcher.compile(ref.watch(highlightWordsProvider)),
      name: 'highlightWordMatcherProvider',
    );

/// Whether the gateway [message] counts as a highlight for the signed-in
/// user [uid]. Used by the triage, sound, desktop toast and speech paths, so
/// they cannot disagree with each other or with the row highlight
/// ([partyHighlightMatchesMessage]).
bool partyHighlightMatchesSdk(
  Ref ref,
  MessageResponseSchema message,
  String uid,
) => highlightWordsMatch(
  matcher: ref.read(highlightWordMatcherProvider),
  content: message.content,
  authorId: message.author.id,
  currentUserId: uid,
  messageId: message.id,
);

/// Whether the stored [message] counts as a highlight for [currentUserId],
/// with [matcher] from [highlightWordMatcherProvider]. Used by the message
/// row and mention jumping; same rule as [partyHighlightMatchesSdk].
bool partyHighlightMatchesMessage(
  HighlightWordMatcher matcher,
  Message message,
  String? currentUserId,
) => highlightWordsMatch(
  matcher: matcher,
  content: message.content,
  authorId: message.authorId,
  currentUserId: currentUserId,
  messageId: message.id,
);
