import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary_settings_section.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1600);

Future<ProviderContainer> _pumpPage(WidgetTester tester) async {
  useExampleGamingSections(
    entries: const <PartySettingsEntry>[kHighlightWordsSettingsEntry],
  );
  tester.view
    ..physicalSize = _kDesktopSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [inputModalityOverride(touch: false)],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(size: _kDesktopSize),
          child: const Scaffold(body: PartyGamingSettingsPage()),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(
    tester.element(find.byType(PartyGamingSettingsPage)),
  );
}

List<String> _words(ProviderContainer c) =>
    c.read(partySettingProvider(kHighlightWords));

Finder get _field => find.byType(EditableText);

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(_field, text);
  await tester.pump();
}

Future<void> _tapAdd(WidgetTester tester) async {
  await tester.tap(
    find.widgetWithText(FluxerButton, testL10n.partyHighlightWordsAdd),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('the entry is registered after the Game mode summary', () {
    expect(kHighlightWordsSettingsEntry.id, 'party-highlight-words');
    expect(kHighlightWordsSettingsEntry.settings, <PartySetting<Object?>>[
      kHighlightWords,
    ]);
    expect(kHighlightWordsSettingsEntry.platforms, kAllPartySettingsPlatforms);
    final int summary = partyGamingSettingsRegistry.indexOf(
      kGameModeSummarySettingsEntry,
    );
    expect(
      partyGamingSettingsRegistry.indexOf(kHighlightWordsSettingsEntry),
      summary + 1,
    );
  });

  testWidgets('adds a word with the button and with Enter', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pumpPage(tester);
    expect(find.text(testL10n.partyHighlightWordsTitle), findsWidgets);
    expect(find.text(testL10n.partyHighlightWordsNone), findsOneWidget);

    await _type(tester, '  @tank ');
    await _tapAdd(tester);
    expect(_words(c), <String>['tank']);
    expect(find.text('tank'), findsOneWidget);
    expect(find.text(testL10n.partyHighlightWordsCount(1, 25)), findsOneWidget);

    await _type(tester, '[KRT]');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(_words(c), <String>['tank', '[KRT]']);
    expect(find.text(testL10n.partyHighlightWordsCount(2, 25)), findsOneWidget);
  });

  testWidgets('turns down a duplicate and an unmatchable word', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pumpPage(tester);
    c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
      'tank',
    ]);
    await tester.pumpAndSettle();

    await _type(tester, 'TANK');
    await _tapAdd(tester);
    expect(
      find.text(testL10n.partyHighlightWordsErrorDuplicate),
      findsOneWidget,
    );
    expect(_words(c), <String>['tank']);
    // The reason is announced by screen readers.
    final Finder error = find.text(testL10n.partyHighlightWordsErrorDuplicate);
    expect(
      find.ancestor(
        of: error,
        matching: find.byWidgetPredicate(
          (Widget w) => w is Semantics && (w.properties.liveRegion ?? false),
        ),
      ),
      findsOneWidget,
    );

    await _type(tester, 'tanks`');
    expect(
      find.text(testL10n.partyHighlightWordsErrorDuplicate),
      findsNothing,
      reason: 'typing clears the old reason',
    );
    await _tapAdd(tester);
    expect(
      find.text(testL10n.partyHighlightWordsErrorUnmatchable),
      findsOneWidget,
    );
    expect(_words(c), <String>['tank']);
  });

  testWidgets('removes a word with its labelled button', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer c = await _pumpPage(tester);
    c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
      'tank',
      'healer',
    ]);
    await tester.pumpAndSettle();

    final Finder remove = find.bySemanticsLabel(
      testL10n.partyHighlightWordsRemove('tank'),
    );
    expect(remove, findsOneWidget);
    await tester.tap(remove);
    await tester.pumpAndSettle();
    expect(_words(c), <String>['healer']);

    // Keyboard: the remaining remove button takes focus and Enter
    // presses it.
    final Finder removeHealer = find.bySemanticsLabel(
      testL10n.partyHighlightWordsRemove('healer'),
    );
    final FocusNode node = Focus.of(
      tester.element(
        find.descendant(of: removeHealer, matching: find.byType(PhosphorIcon)),
      ),
    );
    expect(node.canRequestFocus, isTrue);
    node.requestFocus();
    await tester.pump();
    expect(node.hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_words(c), isEmpty);
    expect(find.text(testL10n.partyHighlightWordsNone), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('says when the list is full', (WidgetTester tester) async {
    final ProviderContainer c = await _pumpPage(tester);
    c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
      for (int i = 0; i < kHighlightWordsMax; i++) 'word$i',
    ]);
    await tester.pumpAndSettle();
    expect(
      find.text(testL10n.partyHighlightWordsCount(25, 25)),
      findsOneWidget,
    );

    await _type(tester, 'one more');
    await _tapAdd(tester);
    expect(
      find.text(testL10n.partyHighlightWordsErrorFull(kHighlightWordsMax)),
      findsOneWidget,
    );
    expect(_words(c), hasLength(kHighlightWordsMax));
  });

  testWidgets('reset empties the list', (WidgetTester tester) async {
    final ProviderContainer c = await _pumpPage(tester);
    c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
      'tank',
    ]);
    await tester.pumpAndSettle();

    await tester.tap(
      find.widgetWithText(FluxerButton, testL10n.partySettingsResetButton),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(
        FluxerButton,
        testL10n.partySettingsResetConfirmAction,
      ),
    );
    await tester.pumpAndSettle();
    expect(_words(c), isEmpty);
    expect(find.text(testL10n.partyHighlightWordsNone), findsOneWidget);
  });
}
