// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies -- family providers are overridden at the test root on purpose
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/data/message_search_repository.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_chat_content.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_chat_panel.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/search/channel_search_results_panel.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_details_providers.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_header_search_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/providers/viewed_channel_history_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/search_panel/search_panel_layout.dart';
import 'package:riverpod/src/framework.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_l10n.dart';

import '../compact_header/support/compact_header_fakes.dart';
import '../support/recording_fluxer_sfx.dart';

/// Finds nothing.
class _NoHits implements MessageSearchRepository {
  @override
  Future<MessageSearchPage> searchMessages(MessageSearchQuery query) async =>
      const MessageSearchPage(
        results: <MessageSearchResultEntry>[],
        total: 0,
        page: 1,
        hitsPerPage: kMessageSearchPageSize,
        indexing: false,
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoHistory extends ViewedChannelHistoryNotifier {
  @override
  ViewedChannelHistoryState build() => const ViewedChannelHistoryState();
}

class _DefaultKeybinds extends KeybindPreferences {
  @override
  KeybindPreferencesState build() => const KeybindPreferencesState();
}

class _NoGlobalShortcuts extends GlobalShortcuts {
  @override
  GlobalShortcutsState build() => const GlobalShortcutsState();

  @override
  void attach(GlobalShortcutListener listener) {}

  @override
  void detach(GlobalShortcutListener listener) {}
}

/// Records the shortcuts that ran, and runs none.
class _RecordingRegistry extends KeybindHandlerRegistry {
  final List<KeybindAction> invoked = <KeybindAction>[];

  @override
  Future<bool> invoke(KeybindAction action) async {
    invoked.add(action);
    return true;
  }
}

Finder get _panel => find.byType(ChannelSearchResultsPanel);
Finder get _chat => find.byType(ChannelChatPanel, skipOffstage: false);

/// A DM chat with its header in a window [width] x 700.
Future<ProviderContainer> _pumpChat(
  WidgetTester tester, {
  required double width,
  double textScale = 1,
  List<Override> extraOverrides = const <Override>[],
  Widget child = const ChannelChatContent(channelId: 'dm-1'),
}) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  setHeaderTestViewSize(tester, Size(width, 700));
  addTearDown(tester.view.reset);
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      ...headerTestOverrides(
        fixture: HeaderFixture.dm,
        channelList: headerTestChannelList(),
      ),
      ...extraOverrides,
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    headerTestApp(container: container, textScale: textScale, child: child),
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

  for (final double width in const <double>[640, 1200]) {
    final bool covers = partySearchPanelCoversChat(width);
    testWidgets('a jump to a message in the open channel '
        '${covers ? 'closes covering results' : 'keeps results beside it'}', (
      WidgetTester tester,
    ) async {
      final ProviderContainer container = await _pumpChat(tester, width: width);
      await _search(tester, container);
      expect(_panel, findsOneWidget);
      final ChannelJumpTargetLedger ledger = container.read(
        channelJumpTargetLedgerProvider.notifier,
      )..markConsumed(channelId: 'dm-1', messageId: 'old');
      await _settle(tester);
      expect(_panel, findsOneWidget);

      ledger.request(channelId: 'dm-1', messageId: 'm-1');
      await _settle(tester);
      expect(_panel, covers ? findsNothing : findsOneWidget);
      expect(container.read(channelHeaderSearchProvider).isActive, !covers);
      expect(tester.takeException(), isNull);
      await endHeaderTest(tester);
    });
  }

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

  for (final bool fold in const <bool>[true, false]) {
    for (final bool onHeader in const <bool>[true, false]) {
      testWidgets('Escape closes covering results after a click on a blank '
          'spot of the ${onHeader ? 'header' : 'results'} '
          '(fold ${fold ? 'on' : 'off'})', (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        // The message box makes a voice recorder.
        const MethodChannel recorder = MethodChannel(
          'com.llfbandit.record/messages',
        );
        final TestDefaultBinaryMessenger messenger =
            tester.binding.defaultBinaryMessenger..setMockMethodCallHandler(
              recorder,
              (MethodCall _) async => null,
            );
        addTearDown(() => messenger.setMockMethodCallHandler(recorder, null));
        final _RecordingRegistry shortcuts = _RecordingRegistry();
        final ProviderContainer container = await _pumpChat(
          tester,
          width: 640,
          extraOverrides: <Override>[
            blockedUserIdsProvider.overrideWithValue(const <String>{}),
            messageSearchRepositoryProvider.overrideWithValue(_NoHits()),
            keybindPreferencesProvider.overrideWith(_DefaultKeybinds.new),
            viewedChannelHistoryProvider.overrideWith(_NoHistory.new),
            globalShortcutsProvider.overrideWith(_NoGlobalShortcuts.new),
            keybindHandlerRegistryProvider.overrideWithValue(shortcuts),
            activeSelfVoiceStateProvider.overrideWithValue(null),
            fluxerSfxProvider.overrideWithValue(RecordingFluxerSfx()),
            // The fakes fix what dm-1 has unread; Escape marks the active
            // channel as read.
            activeChannelIdProvider.overrideWithValue('unread-1'),
            activeGuildIdProvider.overrideWithValue(null),
            channelUnreadProvider('unread-1').overrideWith(
              (Ref ref) => Stream<UnreadState>.value(
                const UnreadState(hasUnreadMessages: true),
              ),
            ),
          ],
          child: const KeybindScope(
            child: ChannelChatContent(channelId: 'dm-1'),
          ),
        );
        // As the channel list does: without a listener nothing is loaded.
        container.listen(channelUnreadProvider('unread-1'), (_, _) {});
        container
            .read(partySettingProvider(kPartyCompactHeader).notifier)
            .set(fold);
        await _settle(tester);
        final Finder field = find.descendant(
          of: find.byType(ChannelHeaderSearchField),
          matching: find.byType(EditableText),
        );
        if (field.evaluate().isEmpty) {
          await tester.tap(
            find.byWidgetPredicate(
              (Widget widget) =>
                  widget is ChannelHeaderIconButton &&
                  widget.label == testL10n.uiSearch,
            ),
          );
        } else {
          await tester.tap(field, kind: PointerDeviceKind.mouse);
        }
        await _settle(tester);
        await tester.enterText(field, 'boss');
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        // The query is parsed against the database, in real time.
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await _settle(tester);
        expect(_panel, findsOneWidget);
        expect(tester.widget<EditableText>(field).focusNode.hasFocus, isTrue);

        await tester.tapAt(
          onHeader
              ? tester.getTopLeft(_panel) + const Offset(3, -3)
              : tester.getBottomLeft(_panel) + const Offset(3, -3),
          kind: PointerDeviceKind.mouse,
        );
        await _settle(tester);
        expect(_panel, findsOneWidget);
        expect(tester.widget<EditableText>(field).focusNode.hasFocus, isFalse);
        shortcuts.invoked.clear();

        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _settle(tester);
        expect(_panel, findsNothing);
        // It does not mark the covered channel as read on top.
        expect(shortcuts.invoked, isEmpty);
        final ChannelHeaderSearchState search = container.read(
          channelHeaderSearchProvider,
        );
        expect(search.isActive, isFalse);
        expect(search.displayText, isEmpty);
        for (final Element element in field.evaluate()) {
          expect((element.widget as EditableText).controller.text, isEmpty);
        }
        expect(tester.takeException(), isNull);
        await endHeaderTest(tester);
      });
    }
  }
}
