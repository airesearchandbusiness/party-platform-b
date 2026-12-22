import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_chat_content.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_chat_panel.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/search/channel_search_results_panel.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_header_search_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/test_l10n.dart';
import '../compact_header/support/compact_header_fakes.dart';

Finder get _panel => find.byType(ChannelSearchResultsPanel);
Finder get _chat => find.byType(ChannelChatPanel, skipOffstage: false);

/// A DM chat with its header in a window [width] x 700.
Future<ProviderContainer> _pumpChat(
  WidgetTester tester, {
  required double width,
  double textScale = 1,
}) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  setHeaderTestViewSize(tester, Size(width, 700));
  addTearDown(tester.view.reset);
  final ProviderContainer container = ProviderContainer(
    overrides: headerTestOverrides(
      fixture: HeaderFixture.dm,
      channelList: headerTestChannelList(),
    ),
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    headerTestApp(
      container: container,
      textScale: textScale,
      child: const ChannelChatContent(channelId: 'dm-1'),
    ),
  );
  await _settle(tester);
  return container;
}

Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _search(WidgetTester tester, ProviderContainer container) async {
  container
      .read(channelHeaderSearchProvider.notifier)
      .activateSearch(channelId: 'dm-1');
  await _settle(tester);
}

bool _focusInside(Finder finder) {
  final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
  final Element target = finder.evaluate().single;
  bool inside = false;
  focused?.visitAncestorElements((Element element) {
    inside = identical(element, target);
    return !inside;
  });
  return inside;
}

void main() {
  for (final double textScale in const <double>[1, 1.5]) {
    for (final double width in const <double>[400, 600, 679]) {
      testWidgets('at $width px, text x$textScale, the results cover the '
          'chat', (WidgetTester tester) async {
        final ProviderContainer container = await _pumpChat(
          tester,
          width: width,
          textScale: textScale,
        );
        final Element chat = _chat.evaluate().single;
        await _search(tester, container);
        expect(tester.takeException(), isNull);
        final Rect panel = tester.getRect(_panel);
        expect(panel.left, 0);
        expect(panel.width, width);
        // The chat stays mounted at a usable size, out of reach.
        expect(_chat.evaluate().single, same(chat));
        expect(tester.getSize(_chat).width, width);
        for (int i = 0; i < 30; i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pump();
          expect(_focusInside(_chat), isFalse);
        }

        container.read(channelHeaderSearchProvider.notifier).closeSearch();
        await _settle(tester);
        expect(_panel, findsNothing);
        expect(_chat.evaluate().single, same(chat));
        expect(tester.takeException(), isNull);
        await endHeaderTest(tester);
      });
    }

    for (final double width in const <double>[680, 720, 1200]) {
      testWidgets('at $width px, text x$textScale, the results sit beside '
          'the chat', (WidgetTester tester) async {
        final ProviderContainer container = await _pumpChat(
          tester,
          width: width,
          textScale: textScale,
        );
        await _search(tester, container);
        final Rect panel = tester.getRect(_panel);
        expect(panel.width, kChannelSearchResultsPanelWidth);
        expect(panel.right, width);
        final Rect chat = tester.getRect(_chat);
        expect(chat.left, 0);
        expect(chat.right, panel.left);
        expect(chat.height, panel.height);
        expect(tester.takeException(), isNull);
        await endHeaderTest(tester);
      });
    }
  }

  testWidgets('resizing across the edge keeps the chat and the results', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpChat(tester, width: 1200);
    await _search(tester, container);
    final Element chat = _chat.evaluate().single;
    final Element panel = _panel.evaluate().single;
    for (final double width in const <double>[400, 1200]) {
      setHeaderTestViewSize(tester, Size(width, 700));
      await _settle(tester);
      expect(_chat.evaluate().single, same(chat));
      expect(_panel.evaluate().single, same(panel));
      expect(tester.takeException(), isNull);
    }
    await endHeaderTest(tester);
  });

  for (final bool fold in const <bool>[true, false]) {
    for (final bool byKeyboard in const <bool>[true, false]) {
      testWidgets('covering results close by '
          '${byKeyboard ? 'Escape' : 'their button'}, header search too '
          '(fold ${fold ? 'on' : 'off'})', (WidgetTester tester) async {
        final ProviderContainer container = await _pumpChat(tester, width: 640);
        container
            .read(partySettingProvider(kPartyCompactHeader).notifier)
            .set(fold);
        await _search(tester, container);
        await tester.enterText(
          find.descendant(
            of: find.byType(ChannelHeaderSearchField),
            matching: find.byType(EditableText),
          ),
          'boss',
        );
        await _settle(tester);
        final Finder close = find.descendant(
          of: _panel,
          matching: find.byWidgetPredicate(
            (Widget widget) =>
                widget is ChannelHeaderIconButton &&
                widget.label == testL10n.partyHeaderCloseSearch,
          ),
        );
        expect(close, findsOneWidget);
        if (byKeyboard) {
          Focus.of(
            tester.element(
              find.descendant(of: close, matching: find.byType(Stack)).first,
            ),
          ).requestFocus();
          await _settle(tester);
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        } else {
          FocusManager.instance.primaryFocus?.unfocus();
          await _settle(tester);
          await tester.tap(close);
        }
        await _settle(tester);
        expect(_panel, findsNothing);
        final ChannelHeaderSearchState search = container.read(
          channelHeaderSearchProvider,
        );
        expect(search.isActive, isFalse);
        expect(search.displayText, isEmpty);
        for (final EditableText field in tester.widgetList<EditableText>(
          find.descendant(
            of: find.byType(ChannelHeaderSearchField),
            matching: find.byType(EditableText),
          ),
        )) {
          expect(field.controller.text, isEmpty);
        }
        expect(tester.takeException(), isNull);
        await endHeaderTest(tester);
      });
    }
  }
}
