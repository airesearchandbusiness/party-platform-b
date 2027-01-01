import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/party/highlight_words/highlight_word_matcher.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

Message _message(String content, {String author = 'other', String id = '1'}) =>
    Message(
      id: id,
      channelId: 'c1',
      authorId: author,
      authorName: author,
      content: content,
      timestamp: DateTime.utc(2026),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FluxerDatabase db;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    db = FluxerDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  Future<ProviderContainer> start() async {
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
    return container;
  }

  test('the default list is empty and gives the empty matcher', () async {
    final ProviderContainer c = await start();
    expect(c.read(highlightWordsProvider), isEmpty);
    expect(
      identical(
        c.read(highlightWordMatcherProvider),
        HighlightWordMatcher.empty,
      ),
      isTrue,
    );
  });

  test('writing a list recompiles; reset empties it', () async {
    final ProviderContainer c = await start();
    final List<HighlightWordMatcher> seen = <HighlightWordMatcher>[];
    c.listen<HighlightWordMatcher>(
      highlightWordMatcherProvider,
      (HighlightWordMatcher? _, HighlightWordMatcher next) => seen.add(next),
      fireImmediately: true,
    );

    c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
      'tank',
    ]);
    final HighlightWordMatcher tank = c.read(highlightWordMatcherProvider);
    expect(tank.matches('need a tank'), isTrue);
    expect(partyHighlightMatchesMessage(tank, _message('tank?'), 'me'), isTrue);
    expect(
      partyHighlightMatchesMessage(tank, _message('tank?', author: 'me'), 'me'),
      isFalse,
    );

    c.read(partySettingProvider(kHighlightWords).notifier).reset();
    expect(c.read(highlightWordsProvider), isEmpty);
    expect(c.read(highlightWordMatcherProvider).isEmpty, isTrue);
    expect(seen, hasLength(3));
  });

  test('a corrupted stored list is sanitized before use', () async {
    final ProviderContainer c = await start();
    c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
      '',
      'tank',
      'TANK',
      for (int i = 0; i < 100; i++) 'w$i',
    ]);
    final List<String> words = c.read(highlightWordsProvider);
    expect(words, hasLength(kHighlightWordsMax));
    expect(words.first, 'tank');
    expect(c.read(highlightWordMatcherProvider).words, words);
  });

  test('one message is searched once, however many places ask', () {
    int searches = 0;
    HighlightWordMatcher compile(String word) => HighlightWordMatcher.compile(
      <String>[word],
      buildRegExp: (String source) => _CountingRegExp(source, () => searches++),
    );
    final HighlightWordMatcher tank = compile('tank');
    bool ask(HighlightWordMatcher matcher, String id, String content) =>
        partyHighlightMatchesMessage(matcher, _message(content, id: id), 'me');

    for (int i = 0; i < 3; i++) {
      expect(ask(tank, '1', 'need a tank'), isTrue);
    }
    expect(searches, 1);

    // An edit, another message and another word list are searched anew.
    expect(ask(tank, '1', 'need a healer'), isFalse);
    expect(ask(tank, '2', 'need a tank'), isTrue);
    expect(ask(compile('healer'), '1', 'need a tank'), isFalse);
    expect(searches, 4);

    // Old answers are dropped, so a long session does not collect them.
    for (int i = 0; i < 1000; i++) {
      ask(tank, 'm$i', 'x');
    }
    searches = 0;
    ask(tank, 'm999', 'x');
    expect(searches, 0);
    ask(tank, '1', 'need a tank');
    expect(searches, 1);
  });
}

// The pattern is the only place a search can be counted from outside.
// ignore: deprecated_implement
class _CountingRegExp implements RegExp {
  _CountingRegExp(String source, this._onSearch)
    : _inner = RegExp(source, unicode: true, caseSensitive: false);

  final RegExp _inner;
  final void Function() _onSearch;

  @override
  bool hasMatch(String input) {
    _onSearch();
    return _inner.hasMatch(input);
  }

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
