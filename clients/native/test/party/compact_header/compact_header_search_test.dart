import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_header_search_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_scope.dart';

import '../../helpers/test_l10n.dart';
import 'support/compact_header_fakes.dart';

Finder get _field => find.byType(ChannelHeaderSearchField);
Finder get _searchButton => find.byKey(kPartyHeaderSearchButtonKey);
Finder get _close => find.byKey(kPartyHeaderCloseSearchKey);

bool _focusIn(Finder finder) {
  final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
  if (focused == null || finder.evaluate().isEmpty) {
    return false;
  }
  final Element target = finder.evaluate().first;
  if (identical(focused, target)) {
    return true;
  }
  bool inside = false;
  focused.visitAncestorElements((Element e) {
    inside = identical(e, target);
    return !inside;
  });
  return inside;
}

String _fieldText(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText)).controller.text;

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

/// A 400 px header in an 800 px window: search is a button.
Future<HeaderTestHandle> _pumpNarrow(
  WidgetTester tester, {
  bool forceVoiceCallStyle = false,
}) async {
  final HeaderTestHandle handle = await pumpChannelHeader(
    tester,
    fixture: HeaderFixture.guildText,
    width: 800,
    headerWidth: 400,
    forceVoiceCallStyle: forceVoiceCallStyle,
  );
  expect(_searchButton, findsOneWidget);
  expect(_field, findsNothing);
  return handle;
}

Future<void> _repump(
  WidgetTester tester,
  HeaderTestHandle handle, {
  required double headerWidth,
  String channelId = 'text-1',
}) async {
  await tester.pumpWidget(
    headerTestApp(
      container: handle.container,
      child: headerUnderTest(channelId: channelId, width: headerWidth),
    ),
  );
  await _settle(tester);
}

void main() {
  testWidgets('Search expands and focuses the field; Close collapses it', (
    WidgetTester tester,
  ) async {
    await _pumpNarrow(tester);
    await tester.tap(_searchButton);
    await _settle(tester);
    expect(_field, findsOneWidget);
    expect(_close, findsOneWidget);
    expect(_searchButton, findsNothing);
    expect(_focusIn(_field), isTrue);
    // The field fills the row up to the Close button.
    expect(tester.getSize(_field).width, greaterThan(244));

    await tester.tap(_close);
    await _settle(tester);
    expect(_field, findsNothing);
    expect(_close, findsNothing);
    expect(_searchButton, findsOneWidget);
    expect(_focusIn(_searchButton), isTrue);
    expect(tester.takeException(), isNull);
    await endHeaderTest(tester);
  });

  testWidgets('the search shortcut expands it', (WidgetTester tester) async {
    final HeaderTestHandle handle = await _pumpNarrow(tester);
    handle.container
        .read(channelHeaderSearchProvider.notifier)
        .activateSearch(channelId: 'text-1', guildId: kHeaderTestGuildId);
    await _settle(tester);
    expect(_field, findsOneWidget);
    expect(_focusIn(_field), isTrue);
    await endHeaderTest(tester);
  });

  testWidgets('typed text survives narrowing and widening', (
    WidgetTester tester,
  ) async {
    final HeaderTestHandle handle = await pumpChannelHeader(
      tester,
      fixture: HeaderFixture.guildText,
      width: 800,
    );
    expect(_field, findsOneWidget);
    expect(_close, findsNothing);
    await tester.enterText(find.byType(EditableText), 'boss fight');
    await _settle(tester);

    await _repump(tester, handle, headerWidth: 400);
    expect(_close, findsOneWidget);
    expect(_field, findsOneWidget);
    expect(_fieldText(tester), 'boss fight');
    expect(tester.takeException(), isNull);

    await _repump(tester, handle, headerWidth: 800);
    expect(_close, findsNothing);
    expect(_field, findsOneWidget);
    expect(_fieldText(tester), 'boss fight');
    expect(tester.getSize(_field).width, 244);
    expect(tester.takeException(), isNull);
    await endHeaderTest(tester);
  });

  testWidgets('Escape clears, then collapses and refocuses Search', (
    WidgetTester tester,
  ) async {
    await _pumpNarrow(tester);
    await tester.tap(_searchButton);
    await _settle(tester);
    await tester.enterText(find.byType(EditableText), 'loot');
    await _settle(tester);
    // Escape first dismisses suggestions, then clears the text; the field
    // stays open while it has text.
    for (int i = 0; i < 3 && _fieldText(tester).isNotEmpty; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);
      expect(_field, findsOneWidget);
    }
    expect(_fieldText(tester), isEmpty);
    expect(_close, findsOneWidget);

    for (int i = 0; i < 3 && _field.evaluate().isNotEmpty; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);
    }
    expect(_field, findsNothing);
    expect(_searchButton, findsOneWidget);
    expect(_focusIn(_searchButton), isTrue);
    await endHeaderTest(tester);
  });

  testWidgets('with Search in the More menu, Close refocuses More', (
    WidgetTester tester,
  ) async {
    // A 180 px header: even the Search button folds into More.
    await pumpChannelHeader(
      tester,
      fixture: HeaderFixture.guildText,
      width: 800,
      headerWidth: 180,
    );
    final Finder more = find.byKey(kPartyHeaderMoreButtonKey);
    expect(more, findsOneWidget);
    expect(_field, findsNothing);
    await tester.tap(more);
    await _settle(tester);
    await tester.tap(find.widgetWithText(FluxerMenuItem, testL10n.uiSearch));
    await _settle(tester);
    expect(_field, findsOneWidget);
    expect(_focusIn(_field), isTrue);

    await tester.tap(_close);
    await _settle(tester);
    expect(_field, findsNothing);
    expect(_focusIn(more), isTrue);
    expect(tester.takeException(), isNull);
    await endHeaderTest(tester);
  });

  testWidgets('switching channel collapses it', (WidgetTester tester) async {
    final HeaderTestHandle handle = await _pumpNarrow(tester);
    await tester.tap(_searchButton);
    await _settle(tester);
    expect(_close, findsOneWidget);
    await _repump(tester, handle, headerWidth: 400, channelId: 'voice-1');
    expect(_close, findsNothing);
    expect(_field, findsNothing);
    await endHeaderTest(tester);
  });

  // Where the player goes before coming back to the searched DM: another DM,
  // a server channel, or a page without a chat header (null).
  for (final String? elsewhere in const <String?>[
    kHeaderTestSecondDmId,
    'text-1',
    null,
  ]) {
    for (final (double width, double textScale) in const <(double, double)>[
      (400, 1),
      (400, 1.5),
    ]) {
      testWidgets('a search in a DM does not come back after a visit to '
          '$elsewhere at $width px, text x$textScale', (
        WidgetTester tester,
      ) async {
        final HeaderTestHandle handle = await pumpChannelHeader(
          tester,
          fixture: HeaderFixture.dm,
          width: width,
          textScale: textScale,
        );
        await tester.tap(_searchButton);
        await _settle(tester);
        await tester.enterText(find.byType(EditableText), 'boss');
        handle.container
            .read(channelHeaderSearchProvider.notifier)
            .activateSearch(channelId: 'dm-1');
        await _settle(tester);
        expect(_close, findsOneWidget);

        Future<void> show(String? channelId) async {
          await tester.pumpWidget(
            headerTestApp(
              container: handle.container,
              textScale: textScale,
              child: channelId == null
                  ? const SizedBox.shrink()
                  : headerUnderTest(channelId: channelId, width: width),
            ),
          );
          await _settle(tester);
        }

        // Picking a channel happens in the drawer, away from the field.
        FocusManager.instance.primaryFocus?.unfocus();
        await _settle(tester);
        await show(elsewhere);
        expect(_field, findsNothing);
        await show('dm-1');
        expect(_close, findsNothing);
        expect(_field, findsNothing);
        expect(_searchButton, findsOneWidget);
        final ChannelHeaderSearchState search = handle.container.read(
          channelHeaderSearchProvider,
        );
        expect(search.isActive, isFalse, reason: 'the results panel is gone');
        expect(search.displayText, isEmpty);

        // Search still opens from the button.
        await tester.tap(_searchButton);
        await _settle(tester);
        expect(_focusIn(_field), isTrue);
        expect(tester.takeException(), isNull);
        await endHeaderTest(tester);
      });
    }
  }

  testWidgets('the expanded field keeps the voice call style', (
    WidgetTester tester,
  ) async {
    await _pumpNarrow(tester, forceVoiceCallStyle: true);
    await tester.tap(_searchButton);
    await _settle(tester);
    expect(
      tester.widget<ChannelHeaderSearchField>(_field).highContrast,
      isTrue,
    );
    await endHeaderTest(tester);
  });
}
