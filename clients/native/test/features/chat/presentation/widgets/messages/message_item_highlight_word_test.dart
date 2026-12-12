// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/highlight_words/highlight_word_matcher.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_provider.dart';
import 'package:fluxer_app/party/theme/party_readability_scope.dart';
import 'package:fluxer_app/party/theme/party_state_cues.dart';
import 'package:fluxer_dart/export.dart' show RenderSpoilers;

import '../../../../../helpers/instance_runtime_config_override.dart';
import '../../../../../helpers/message_item_test_overrides.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

const String _kMe = 'me-123';
const String _kOther = '123456789012345678';

late FluxerDatabase _database;

MessageRenderSettings _settings() => const MessageRenderSettings(
  activeGuildId: 'g1',
  renderEmbeds: false,
  renderReactions: false,
  inlineAttachmentMedia: false,
  renderSpoilers: RenderSpoilers.onClick,
  revealSpoilers: false,
  chatPreferences: ChatPreferencesState(),
  messageGroupSpacing: 16,
);

MessageItem _item({
  String content = 'need a tank on B',
  String author = _kOther,
  bool hide = false,
}) => MessageItem(
  message: Message(
    id: '1',
    channelId: 'c1',
    authorId: author,
    authorName: 'Alice',
    content: content,
    timestamp: DateTime(2026, 1, 1, 12),
  ),
  currentUserId: _kMe,
  hideMentionHighlight: hide,
  renderSettings: _settings(),
);

Widget _app(Widget child, {List<String> words = const <String>['tank']}) {
  final FluxerColorTheme colors = buildDarkColorTheme();
  return ProviderScope(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(_database),
      instanceRuntimeConfigOverride(),
      ...messageItemTestProviderOverrides(),
      use12HourTimeFormatProvider.overrideWithValue(false),
      highlightWordMatcherProvider.overrideWithValue(
        HighlightWordMatcher.compile(words),
      ),
    ],
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colors,
        textTheme: FluxerTextTheme.fromColors(colors),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: PartyReadabilityScope(child: child)),
    ),
  );
}

/// The row decoration's start bar, or null for a row without one.
BorderSide? _startBar(WidgetTester tester) {
  for (final DecoratedBox box in tester.widgetList<DecoratedBox>(
    find.descendant(
      of: find.byType(MessageItem),
      matching: find.byType(DecoratedBox),
    ),
  )) {
    final Decoration decoration = box.decoration;
    if (decoration is BoxDecoration && decoration.border is BorderDirectional) {
      return (decoration.border! as BorderDirectional).start;
    }
  }
  return null;
}

void main() {
  setUp(() => _database = openTestDatabase());

  messageItemTestWidgets(
    'a highlight word from someone else gets the mention start bar',
    (WidgetTester tester) async {
      await tester.pumpWidget(_app(_item()));
      await tester.pump();
      expect(_startBar(tester)?.width, kPartyMentionBarWidth);
    },
  );

  messageItemTestWidgets('an empty list adds no bar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(_item(), words: const <String>[]));
    await tester.pump();
    expect(_startBar(tester), isNull);
  });

  messageItemTestWidgets('my own message with the word gets no bar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(_item(author: _kMe)));
    await tester.pump();
    expect(_startBar(tester), isNull);
  });

  messageItemTestWidgets('a longer word is not a match', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(_item(content: 'two tanks on B')));
    await tester.pump();
    expect(_startBar(tester), isNull);
  });

  messageItemTestWidgets('hideMentionHighlight still wins', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(_item(hide: true)));
    await tester.pump();
    expect(_startBar(tester), isNull);
  });
}
