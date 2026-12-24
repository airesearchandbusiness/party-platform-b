import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_left_section.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_toolbar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_pins_content.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_pins_open_request_provider.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/notifications/presentation/inbox_popout.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_fold.dart';
import 'package:fluxer_app/party/compact_header/compact_header_scope.dart';

import '../../helpers/test_l10n.dart';
import 'support/compact_header_fakes.dart';

const List<double> _widths = <double>[400, 480, 560, 720];
const List<double> _scales = <double>[1, 1.5];

Finder get _more => find.byKey(kPartyHeaderMoreButtonKey);

/// A semantics label that is [label], or [label] followed by its tooltip.
RegExp _semanticsLabel(String label) =>
    RegExp('^${RegExp.escape(label)}(\n|\$)');

Finder get _menuItems => find.byType(FluxerMenuItem);

bool _inFoldedSlot(Element element) {
  bool folded = false;
  element.visitAncestorElements((Element ancestor) {
    final Widget widget = ancestor.widget;
    if (widget is PartyHeaderSlotScope) {
      folded = widget.folded;
      return false;
    }
    return true;
  });
  return folded;
}

/// The header buttons on screen, without the More and Close buttons.
List<ChannelHeaderIconButton> _inlineButtons(WidgetTester tester) =>
    <ChannelHeaderIconButton>[
      for (final Element e in find.byType(ChannelHeaderIconButton).evaluate())
        if (!_inFoldedSlot(e) &&
            find
                .ancestor(
                  of: find.byElementPredicate((x) => x == e),
                  matching: _more,
                )
                .evaluate()
                .isEmpty &&
            e.widget.key != kPartyHeaderCloseSearchKey)
          e.widget as ChannelHeaderIconButton,
    ];

/// Every action the header offers without the menu: icon labels, plus
/// Search for an inline search field.
List<String> _inlineActions(WidgetTester tester) => <String>[
  for (final ChannelHeaderIconButton b in _inlineButtons(tester)) b.label,
  if (find.byType(ChannelHeaderSearchField).evaluate().isNotEmpty)
    testL10n.uiSearch,
];

Future<List<String>> _menuLabels(WidgetTester tester) async {
  if (_more.evaluate().isEmpty) {
    return const <String>[];
  }
  await tester.tap(_more);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
  final List<String> labels = <String>[
    for (final FluxerMenuItem item in tester.widgetList<FluxerMenuItem>(
      _menuItems,
    ))
      item.label,
  ];
  await tester.sendKeyEvent(LogicalKeyboardKey.escape);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
  return labels;
}

Future<void> _openMenu(WidgetTester tester) async {
  await tester.tap(_more);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
  expect(_menuItems, findsWidgets);
}

Future<void> _activate(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(FluxerMenuItem, label));
  await tester.pump();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

PartyHeaderBar _bar(WidgetTester tester) => PartyHeaderBarScope.peekOf(
  tester.element(find.byType(ChannelHeaderToolbar)),
)!;

/// Every action of `fixture`, sorted, from the inline labels of a 1200 px
/// header. Each test that needs it computes it itself (then caches it), so
/// every test runs alone and in any order.
final Map<HeaderFixture, List<String>> _wideActionsCache =
    <HeaderFixture, List<String>>{};

Future<List<String>> _wideActions(
  WidgetTester tester,
  HeaderFixture fixture,
) async {
  final List<String>? cached = _wideActionsCache[fixture];
  if (cached != null) {
    return cached;
  }
  await pumpChannelHeader(tester, fixture: fixture, width: 1200);
  expect(tester.takeException(), isNull);
  expect(_more, findsNothing);
  final List<String> actions = _inlineActions(tester)..sort();
  await endHeaderTest(tester);
  return _wideActionsCache[fixture] = actions;
}

void main() {
  group('every width and scale', () {
    for (final HeaderFixture fixture in HeaderFixture.values) {
      testWidgets('${fixture.name}: the 1200 px header lists every action', (
        WidgetTester tester,
      ) async {
        _wideActionsCache.remove(fixture);
        expect(await _wideActions(tester, fixture), isNotEmpty);
      });

      for (final double width in _widths) {
        for (final double scale in _scales) {
          testWidgets('${fixture.name} at $width px, ${scale}x', (
            WidgetTester tester,
          ) async {
            final List<String> everyAction = await _wideActions(
              tester,
              fixture,
            );
            await pumpChannelHeader(
              tester,
              fixture: fixture,
              width: width,
              textScale: scale,
            );
            // (a) nothing overflows.
            expect(tester.takeException(), isNull);
            final PartyHeaderBar bar = _bar(tester);
            final PartyHeaderFold fold = partyHeaderFold(
              slots: bar.lastSlots,
              rowWidth: bar.rowWidth,
              leadingWidth: bar.leadingWidth,
              textScale: scale,
              gap: kPartyHeaderGap,
              buttonWidth: kPartyHeaderButtonWidth,
            );
            if (fold.active) {
              // (d) the name keeps its minimum.
              expect(
                tester.getSize(find.byType(ChannelHeaderLeftSection)).width,
                greaterThanOrEqualTo(partyHeaderMinTitleWidth(scale) - 0.01),
              );
            } else {
              // (e) drift guard: the reported widths are the real ones.
              expect(
                tester.getSize(find.byType(ChannelHeaderToolbar)).width,
                moreOrLessEquals(
                  partyHeaderNaturalWidth(bar.lastSlots, kPartyHeaderGap),
                ),
              );
              expect(_more, findsNothing);
            }
            // (b) every action is reachable exactly once.
            final List<String> inline = _inlineActions(tester);
            final List<String> menu = await _menuLabels(tester);
            expect(<String>[...inline, ...menu]..sort(), everyAction);
            await endHeaderTest(tester);
          });
        }
      }
    }
  });

  group('drift guard', () {
    for (final HeaderFixture fixture in HeaderFixture.values) {
      for (final bool update in <bool>[false, true]) {
        testWidgets('${fixture.name}, update ${update ? 'shown' : 'none'}', (
          WidgetTester tester,
        ) async {
          await pumpChannelHeader(
            tester,
            fixture: fixture,
            width: 1200,
            updateAvailable: update,
          );
          final PartyHeaderBar bar = _bar(tester);
          final PartyHeaderSlotSpec updateSlot = bar.lastSlots.firstWhere(
            (PartyHeaderSlotSpec s) => s.id == PartyHeaderActionId.update,
          );
          expect(updateSlot.width, update ? 32 : 0);
          expect(updateSlot.foldable, isFalse);
          if (fixture == HeaderFixture.thread) {
            final PartyHeaderSlotSpec threads = bar.lastSlots.firstWhere(
              (PartyHeaderSlotSpec s) => s.id == PartyHeaderActionId.threads,
            );
            // Browser, notifications (joined) and more options.
            expect(threads.width, 3 * 32 + 2 * 8);
          }
          expect(
            tester.getSize(find.byType(ChannelHeaderToolbar)).width,
            moreOrLessEquals(
              partyHeaderNaturalWidth(bar.lastSlots, kPartyHeaderGap),
            ),
          );
          await endHeaderTest(tester);
        });
      }
    }
  });

  for (final double scale in _scales) {
    testWidgets("at 720 px, ${scale}x, the header is exactly upstream's", (
      WidgetTester tester,
    ) async {
      Map<String, Rect> rects() => <String, Rect>{
        for (final Element e in find.byType(ChannelHeaderIconButton).evaluate())
          (e.widget as ChannelHeaderIconButton).label: tester.getRect(
            find.byElementPredicate((Element x) => x == e),
          ),
        'search': tester.getRect(find.byType(ChannelHeaderSearchField)),
      };
      final HeaderTestHandle handle = await pumpChannelHeader(
        tester,
        fixture: HeaderFixture.guildText,
        textScale: scale,
      );
      expect(_more, findsNothing);
      expect(find.byType(ChannelHeaderSearchField), findsOneWidget);
      final Map<String, Rect> on = rects();
      handle.setCompact(value: false);
      await tester.pump();
      await tester.pump();
      expect(
        PartyHeaderBarScope.peekOf(
          tester.element(find.byType(ChannelHeaderToolbar)),
        ),
        isNull,
      );
      expect(rects(), on);
      await endHeaderTest(tester);
    });
  }

  group('menu', () {
    // A 260 px header beside docked rails in an 800 px window: everything
    // but search and update folds.
    Future<HeaderTestHandle> pumpNarrow(
      WidgetTester tester, {
      bool unreadPins = true,
      bool memberListAvailable = true,
    }) => pumpChannelHeader(
      tester,
      fixture: HeaderFixture.guildText,
      width: 800,
      headerWidth: 260,
      unreadPins: unreadPins,
      memberListAvailable: memberListAvailable,
    );

    testWidgets('the members item toggles the member list', (
      WidgetTester tester,
    ) async {
      final HeaderTestHandle handle = await pumpNarrow(tester);
      expect(tester.takeException(), isNull);
      await _openMenu(tester);
      await _activate(tester, testL10n.channelHeaderHideMembers);
      expect(handle.channelList.toggles, <String>['text-1']);
      expect(_menuItems, findsNothing);
      await endHeaderTest(tester);
    });

    testWidgets('a disabled members button is a disabled item', (
      WidgetTester tester,
    ) async {
      final HeaderTestHandle handle = await pumpNarrow(
        tester,
        memberListAvailable: false,
      );
      await _openMenu(tester);
      final FluxerMenuItem item = tester.widget<FluxerMenuItem>(
        find.widgetWithText(
          FluxerMenuItem,
          testL10n.channelHeaderMembersUnavailable,
        ),
      );
      expect(item.enabled, isFalse);
      await tester.tap(
        find.text(testL10n.channelHeaderMembersUnavailable),
        warnIfMissed: false,
      );
      await tester.pump();
      await tester.pump();
      expect(handle.channelList.toggles, isEmpty);
      await endHeaderTest(tester);
    });

    testWidgets('the pins item opens the pins popout below More', (
      WidgetTester tester,
    ) async {
      await pumpNarrow(tester);
      final Rect more = tester.getRect(_more);
      await _openMenu(tester);
      await _activate(tester, testL10n.channelHeaderPinnedMessagesUnread);
      expect(find.byType(ChannelPinsContent), findsOneWidget);
      expect(
        tester.getRect(find.byType(ChannelPinsContent)).top,
        greaterThanOrEqualTo(more.bottom),
      );
      // Focus moved into the popout, as with the inline button.
      expect(
        _focusInsideOverlay(
          tester,
          FocusManager.instance.primaryFocus?.context,
        ),
        isTrue,
      );
      await endHeaderTest(tester);
    });

    testWidgets('the pins shortcut request opens pins while folded', (
      WidgetTester tester,
    ) async {
      final HeaderTestHandle handle = await pumpNarrow(tester);
      expect(find.byType(ChannelPinsContent), findsNothing);
      handle.container.read(channelPinsOpenRequestProvider.notifier).open();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(ChannelPinsContent), findsOneWidget);
      await endHeaderTest(tester);
    });

    testWidgets('the inbox item opens the inbox popout', (
      WidgetTester tester,
    ) async {
      await pumpNarrow(tester);
      await _openMenu(tester);
      await _activate(tester, testL10n.channelHeaderInbox);
      expect(find.byType(InboxPopout), findsOneWidget);
      await endHeaderTest(tester);
    });

    testWidgets('keyboard: Tab, Enter, arrows and Escape', (
      WidgetTester tester,
    ) async {
      final HeaderTestHandle handle = await pumpNarrow(tester);
      final Set<String> reached = <String>{};
      bool moreReached = false;
      for (int i = 0; i < 12; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        final BuildContext? focused =
            FocusManager.instance.primaryFocus?.context;
        if (focused == null) {
          continue;
        }
        final Element element = focused as Element;
        expect(_inFoldedSlot(element), isFalse);
        if (find
            .descendant(
              of: _more,
              matching: find.byElementPredicate((Element e) => e == element),
            )
            .evaluate()
            .isNotEmpty) {
          moreReached = true;
          break;
        }
        reached.add(element.widget.runtimeType.toString());
      }
      expect(moreReached, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(_menuItems, findsWidgets);
      // Walk down to the members item and activate it.
      final List<String> labels = <String>[
        for (final FluxerMenuItem item in tester.widgetList<FluxerMenuItem>(
          _menuItems,
        ))
          item.label,
      ];
      final int members = labels.indexOf(testL10n.channelHeaderHideMembers);
      expect(members, greaterThanOrEqualTo(0));
      for (int i = 0; i <= members; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(handle.channelList.toggles, <String>['text-1']);

      // Escape closes the menu and gives focus back to More.
      await _openMenu(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(_menuItems, findsNothing);
      final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
      expect(
        find
            .descendant(
              of: _more,
              matching: find.byElementPredicate((Element e) => e == focused),
            )
            .evaluate(),
        isNotEmpty,
      );
      await endHeaderTest(tester);
    });

    testWidgets('folded slots take no pointer and have no semantics', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pumpNarrow(tester);
      final Iterable<Element> folded = find
          .byType(ChannelHeaderIconButton)
          .evaluate()
          .where(_inFoldedSlot);
      expect(folded, isNotEmpty);
      for (final Element e in folded) {
        final Finder f = find.byElementPredicate((Element x) => x == e);
        expect(f.hitTestable(), findsNothing);
        final String label = (e.widget as ChannelHeaderIconButton).label;
        if (label == testL10n.partyHeaderMoreLabel) {
          continue;
        }
        expect(find.bySemanticsLabel(_semanticsLabel(label)), findsNothing);
      }
      // More's label says something inside is unread (pins).
      expect(
        find.bySemanticsLabel(
          _semanticsLabel(testL10n.partyHeaderMoreLabelUnread),
        ),
        findsOneWidget,
      );
      semantics.dispose();
      await endHeaderTest(tester);
    });

    testWidgets('More without anything unread has the plain label', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pumpNarrow(tester, unreadPins: false);
      expect(
        find.bySemanticsLabel(_semanticsLabel(testL10n.partyHeaderMoreLabel)),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(
          _semanticsLabel(testL10n.partyHeaderMoreLabelUnread),
        ),
        findsNothing,
      );
      semantics.dispose();
      await endHeaderTest(tester);
    });

    testWidgets('the members item shows its shortcut', (
      WidgetTester tester,
    ) async {
      await pumpNarrow(tester);
      final String? shortcut = watchShortcutLabelFor(
        tester,
        KeybindAction.chatToggleMemberList,
      );
      expect(shortcut, isNotNull);
      await _openMenu(tester);
      final FluxerMenuItem item = tester.widget<FluxerMenuItem>(
        find.widgetWithText(FluxerMenuItem, testL10n.channelHeaderHideMembers),
      );
      expect(item.shortcut, shortcut);
      await endHeaderTest(tester);
    });

    testWidgets('unfolding unregisters every entry', (
      WidgetTester tester,
    ) async {
      final HeaderTestHandle handle = await pumpChannelHeader(
        tester,
        fixture: HeaderFixture.guildText,
        width: 800,
        headerWidth: 260,
      );
      final PartyHeaderMenuRegistry registry = _bar(tester).registry;
      expect(registry.length, greaterThan(0));
      expect(registry.debugHasListeners, isTrue);
      await tester.pumpWidget(
        headerTestApp(
          container: handle.container,
          child: headerUnderTest(channelId: 'text-1', width: 720),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(_more, findsNothing);
      expect(registry.length, 0);
      expect(registry.debugHasListeners, isFalse);
      await endHeaderTest(tester);
    });
  });

  group('off means upstream', () {
    testWidgets('setting off: no scope, no More, upstream overflow at 400', (
      WidgetTester tester,
    ) async {
      await pumpChannelHeader(
        tester,
        fixture: HeaderFixture.guildText,
        width: 400,
        compact: false,
      );
      expect(tester.takeException(), isA<FlutterError>());
      expect(
        PartyHeaderBarScope.peekOf(
          tester.element(find.byType(ChannelHeaderToolbar)),
        ),
        isNull,
      );
      expect(_more, findsNothing);
      await endHeaderTest(tester);
    });

    // A 1200 px window keeps the wide header bar, so the toolbar is built
    // and only the pointer check keeps the fold away.
    for (final TargetPlatform platform in <TargetPlatform>[
      TargetPlatform.android,
      TargetPlatform.windows,
    ]) {
      testWidgets('${platform.name} with touch: no scope and no More', (
        WidgetTester tester,
      ) async {
        await pumpChannelHeader(
          tester,
          fixture: HeaderFixture.guildText,
          width: 1200,
          headerWidth: 260,
          touch: true,
          platform: platform,
        );
        tester.takeException();
        expect(find.byType(ChannelHeaderToolbar), findsOneWidget);
        expect(
          PartyHeaderBarScope.peekOf(
            tester.element(find.byType(ChannelHeaderToolbar)),
          ),
          isNull,
        );
        expect(_more, findsNothing);
        expect(find.byKey(kPartyHeaderSearchButtonKey), findsNothing);
        await endHeaderTest(tester);
      });
    }
  });
}

bool _focusInsideOverlay(WidgetTester tester, BuildContext? focused) {
  if (focused == null) {
    return false;
  }
  bool inside = false;
  focused.visitAncestorElements((Element e) {
    if (e.widget is ChannelPinsContent || e.widget is FluxerLayer) {
      inside = true;
      return false;
    }
    return true;
  });
  return inside;
}

/// The shortcut label the menus show for [action] with default bindings.
String? watchShortcutLabelFor(WidgetTester tester, KeybindAction action) {
  for (final DefaultKeybind entry in buildDefaultKeybinds()) {
    if (entry.action == action && entry.combo.key.isNotEmpty) {
      return formatKeybindComboLabel(entry.combo);
    }
  }
  return null;
}
