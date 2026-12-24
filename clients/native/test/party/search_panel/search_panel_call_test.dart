// The search in the open voice channel's call page, where the results cover
// the page together with its header.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies -- family providers are overridden at the test root on purpose
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/data/message_search_repository.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/channel_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_autocomplete.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/search/channel_search_result_message_card.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/search/channel_search_results_panel.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_details_providers.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_header_search_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/voice/presentation/voice_channel_page_view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:riverpod/src/framework.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_l10n.dart';
import '../narrow_voice/support/narrow_voice_fakes.dart';

class _FakeSearch implements MessageSearchRepository {
  _FakeSearch({required this.hits});

  final int hits;
  final List<String> queries = <String>[];

  @override
  Future<MessageSearchPage> searchMessages(MessageSearchQuery query) async {
    queries.add(query.rawQuery);
    return MessageSearchPage(
      results: <MessageSearchResultEntry>[
        for (int i = 0; i < hits; i++)
          MessageSearchResultEntry(
            message: Message(
              id: '100000000000000000$i',
              channelId: kNarrowTestChannelId,
              authorId: '1000000000000000009',
              authorName: 'Author',
              content: 'hit $i',
              timestamp: DateTime.utc(2024),
            ),
          ),
      ],
      total: hits,
      page: 1,
      hitsPerPage: kMessageSearchPageSize,
      indexing: false,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Finder get _panel => find.byType(ChannelSearchResultsPanel);

/// What the player can really click or type in, not what lies under it.
Finder get _field => find.byType(EditableText).hitTestable();
Finder get _close => find
    .byWidgetPredicate(
      (Widget widget) =>
          widget is ChannelHeaderIconButton &&
          widget.label == testL10n.partyHeaderCloseSearch,
    )
    .hitTestable();
Finder _control(IconData icon) => find
    .byWidgetPredicate(
      (Widget widget) => widget is VoiceHudControlButton && widget.icon == icon,
    )
    .hitTestable();
Finder get _headerSearchButton => find
    .byWidgetPredicate(
      (Widget widget) =>
          widget is ChannelHeaderIconButton &&
          widget.label == testL10n.uiSearch,
    )
    .hitTestable();

String _text(WidgetTester tester) =>
    tester.widget<EditableText>(_field).controller.text;

Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<ProviderContainer> _pumpCall(
  WidgetTester tester, {
  Size size = const Size(500, 600),
  double textScale = 1,
  _FakeSearch? search,
  bool fold = true,
  bool fullScreen = false,
  bool touch = false,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final ProviderContainer container = await pumpNarrowVoicePage(
    tester,
    size: size,
    textScale: textScale,
    fullScreen: fullScreen,
    touch: touch,
    wrapPage: (Widget _) => const ChannelLayout(
      guildId: kNarrowTestGuildId,
      channelId: kNarrowTestChannelId,
    ),
    extraOverrides: <Override>[
      activeChannelIdProvider.overrideWithValue(kNarrowTestChannelId),
      activeGuildIdProvider.overrideWithValue(kNarrowTestGuildId),
      guildStreamByIdProvider(kNarrowTestGuildId).overrideWith(
        (Ref ref) => Stream<Guild?>.value(
          const Guild(id: kNarrowTestGuildId, name: 'Test Guild'),
        ),
      ),
      shouldShowMatureContentGateProvider(
        kNarrowTestChannelId,
      ).overrideWith((Ref ref) => Future<bool>.value(false)),
      messageSearchRepositoryProvider.overrideWithValue(
        search ?? _FakeSearch(hits: 0),
      ),
    ],
  );
  if (!fold) {
    container
        .read(partySettingProvider(kPartyCompactHeader).notifier)
        .set(false);
  }
  await _settle(tester);
  expect(find.byType(VoiceParticipantGrid), findsOneWidget);
  return container;
}

/// What the search shortcut does.
Future<void> _shortcut(WidgetTester tester, ProviderContainer container) async {
  container
      .read(channelHeaderSearchProvider.notifier)
      .activateSearch(
        channelId: kNarrowTestChannelId,
        guildId: kNarrowTestGuildId,
      );
  await _settle(tester);
}

/// Types [text] in the field that has the keyboard and presses Enter.
Future<void> _type(WidgetTester tester, String text) async {
  expect(_field, findsOneWidget);
  expect(tester.widget<EditableText>(_field).focusNode.hasFocus, isTrue);
  await tester.enterText(_field, text);
  await tester.sendKeyEvent(LogicalKeyboardKey.enter);
  // The query is parsed against the database, in real time.
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  await _settle(tester);
}

Future<void> _escapeUntilClosed(WidgetTester tester) async {
  // Suggestions, then the text, then the search.
  for (int i = 0; i < 3 && _panel.evaluate().isNotEmpty; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _settle(tester);
  }
}

void _expectClosed(WidgetTester tester, ProviderContainer container) {
  expect(_panel, findsNothing);
  final ChannelHeaderSearchState search = container.read(
    channelHeaderSearchProvider,
  );
  expect(search.isActive, isFalse);
  expect(search.displayText, isEmpty);
  // No emptied or stale field stays open in the call header.
  for (final Element field in find.byType(EditableText).evaluate()) {
    expect((field.widget as EditableText).controller.text, isEmpty);
  }
  expect(tester.takeException(), isNull);
}

void main() {
  for (final (Size size, double textScale) in const <(Size, double)>[
    (Size(500, 600), 1),
    (Size(500, 600), 1.5),
    (Size(400, 420), 1),
    (Size(400, 420), 1.5),
    (Size(400, 260), 1.5),
    (Size(650, 600), 1),
  ]) {
    for (final bool fold in const <bool>[true, false]) {
      final String at =
          '${size.width.toInt()}x${size.height.toInt()}, text x$textScale, '
          'fold ${fold ? 'on' : 'off'}';

      testWidgets('$at: the shortcut opens a field to type in', (
        WidgetTester tester,
      ) async {
        final _FakeSearch search = _FakeSearch(hits: 2);
        final ProviderContainer container = await _pumpCall(
          tester,
          size: size,
          textScale: textScale,
          search: search,
          fold: fold,
        );
        final Element grid = find
            .byType(VoiceParticipantGrid)
            .evaluate()
            .single;
        await _shortcut(tester, container);
        expect(_close, findsOneWidget);
        await _type(tester, 'loot');
        expect(search.queries, <String>['loot']);
        expect(find.byType(ChannelSearchResultMessageCard), findsWidgets);
        // Nothing lies over the results.
        expect(find.byType(ChannelHeaderSearchAutocomplete), findsNothing);
        expect(tester.takeException(), isNull);

        await tester.tap(_close, kind: PointerDeviceKind.mouse);
        await _settle(tester);
        _expectClosed(tester, container);
        expect(find.byType(VoiceParticipantGrid).evaluate().single, same(grid));
        await endNarrowVoicePage(tester);
      });

      testWidgets('$at: an empty query and no results both close', (
        WidgetTester tester,
      ) async {
        final ProviderContainer container = await _pumpCall(
          tester,
          size: size,
          textScale: textScale,
          fold: fold,
        );
        await _shortcut(tester, container);
        await _escapeUntilClosed(tester);
        _expectClosed(tester, container);

        await _shortcut(tester, container);
        await _type(tester, 'nothing');
        expect(
          find.text(testL10n.channelDetailsSearchNoResultsTitle),
          findsOneWidget,
        );
        await _escapeUntilClosed(tester);
        _expectClosed(tester, container);

        await _shortcut(tester, container);
        await _type(tester, 'nothing');
        await tester.tap(_close);
        await _settle(tester);
        _expectClosed(tester, container);
        await endNarrowVoicePage(tester);
      });
    }
  }

  testWidgets('a search from the header button carries on over the page', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester);
    await tester.tap(_headerSearchButton);
    await _settle(tester);
    expect(_panel, findsNothing);
    await _type(tester, 'boss');
    expect(_panel, findsOneWidget);
    expect(_text(tester), 'boss');
    expect(tester.widget<EditableText>(_field).focusNode.hasFocus, isTrue);
    expect(find.byType(ChannelHeaderSearchAutocomplete), findsNothing);
    // Typing goes on after the text instead of replacing it.
    expect(
      tester.widget<EditableText>(_field).controller.selection,
      const TextSelection.collapsed(offset: 4),
    );

    await tester.tap(_close);
    await _settle(tester);
    _expectClosed(tester, container);
    // The header is folded again, with the keyboard on its Search button.
    expect(_headerSearchButton, findsOneWidget);
    expect(
      Focus.of(
        tester.element(
          find
              .descendant(
                of: _headerSearchButton,
                matching: find.byWidgetPredicate(
                  (Widget w) => w is Icon || w is PhosphorIcon,
                ),
              )
              .first,
        ),
      ).hasFocus,
      isTrue,
    );
    await endNarrowVoicePage(tester);
  });

  testWidgets('Tab reaches Close search, and Enter closes', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester);
    await _shortcut(tester, container);
    await _type(tester, 'nothing');
    bool onClose = false;
    for (int i = 0; i < 6 && !onClose; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      bool inside = false;
      FocusManager.instance.primaryFocus?.context?.visitAncestorElements((
        Element element,
      ) {
        inside = element == _close.evaluate().single;
        return !inside;
      });
      onClose = inside;
    }
    expect(onClose, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    _expectClosed(tester, container);
    await endNarrowVoicePage(tester);
  });

  testWidgets('Escape closes from anywhere in the results', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester);
    await _shortcut(tester, container);
    await _type(tester, 'nothing');
    // A click on the results lets go of the field.
    FocusManager.instance.primaryFocus?.unfocus();
    await _settle(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _settle(tester);
    _expectClosed(tester, container);
    await endNarrowVoicePage(tester);
  });

  testWidgets('one click closes an untouched search, suggestions and all', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester);
    await _shortcut(tester, container);
    expect(find.byType(ChannelHeaderSearchAutocomplete), findsOneWidget);
    await tester.tap(_close, kind: PointerDeviceKind.mouse);
    await _settle(tester);
    _expectClosed(tester, container);
    await endNarrowVoicePage(tester);
  });

  testWidgets('mute, deafen and disconnect stay in reach', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester);
    await _shortcut(tester, container);
    for (final IconData icon in const <IconData>[
      PhosphorIconsFill.microphone,
      PhosphorIconsFill.speakerHigh,
      PhosphorIconsFill.phoneX,
    ]) {
      expect(_control(icon), findsOneWidget);
    }
    await _escapeUntilClosed(tester);
    await endNarrowVoicePage(tester);
  });

  testWidgets('resizing across 680 px keeps the call and the search', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(
      tester,
      size: const Size(660, 600),
    );
    final Element page = find.byType(VoiceChannelPageView).evaluate().single;
    final Element grid = find.byType(VoiceParticipantGrid).evaluate().single;
    await _shortcut(tester, container);
    final Element panel = _panel.evaluate().single;
    await _type(tester, 'loot');
    for (final double width in const <double>[1100, 660, 1100]) {
      setNarrowTestViewSize(tester, Size(width, 600));
      await _settle(tester);
      expect(find.byType(VoiceChannelPageView).evaluate().single, same(page));
      expect(find.byType(VoiceParticipantGrid).evaluate().single, same(grid));
      expect(_panel.evaluate().single, same(panel));
      // The text and the keyboard move along, beside the call into the
      // header, which upstream fades out while the mouse rests.
      final EditableText field = tester.widget<EditableText>(
        width < 680
            ? _field
            : find.descendant(
                of: find.byType(ChannelHeader),
                matching: find.byType(EditableText),
              ),
      );
      expect(field.controller.text, 'loot');
      expect(field.focusNode.hasFocus, isTrue);
      expect(tester.takeException(), isNull);
    }
    // Beside the call the results are upstream's, without a close button.
    expect(tester.getSize(_panel).width, kChannelSearchResultsPanelWidth);
    expect(_close, findsNothing);
    expect(find.byType(ChannelHeaderSearchField), findsOneWidget);
    await endNarrowVoicePage(tester);
  });

  testWidgets('closing while the search is still running is safe', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester);
    await _shortcut(tester, container);
    await tester.enterText(_field, 'loot');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    container.read(channelHeaderSearchProvider.notifier).closeSearch();
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await _settle(tester);
    _expectClosed(tester, container);
    await endNarrowVoicePage(tester);
  });

  testWidgets('over a full-screen stream', (WidgetTester tester) async {
    final ProviderContainer container = await _pumpCall(
      tester,
      fullScreen: true,
    );
    await _shortcut(tester, container);
    await _type(tester, 'nothing');
    await _escapeUntilClosed(tester);
    _expectClosed(tester, container);
    // The stage has the keyboard again, so Escape can leave full screen.
    bool inPage = false;
    FocusManager.instance.primaryFocus?.context?.visitAncestorElements((
      Element element,
    ) {
      inPage = inPage || element.widget is VoiceChannelPageView;
      return !inPage;
    });
    expect(inPage, isTrue);
    await endNarrowVoicePage(tester);
  });

  testWidgets('with touch input nothing lies over the field', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpCall(tester, touch: true);
    await _shortcut(tester, container);
    await _type(tester, 'nothing');
    await tester.tap(_close);
    await _settle(tester);
    _expectClosed(tester, container);
    await endNarrowVoicePage(tester);
  });
}
