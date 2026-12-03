import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 900);
const Size _kPhoneSize = Size(400, 860);

Future<ProviderContainer> _pumpPage(
  WidgetTester tester, {
  Size size = _kDesktopSize,
}) async {
  final bool desktop = size == _kDesktopSize;
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [inputModalityOverride(touch: !desktop)],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(size: size),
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

T _value<T>(ProviderContainer container, PartySetting<T> setting) =>
    container.read(partySettingProvider(setting));

Finder _resetButton() =>
    find.widgetWithText(FluxerButton, testL10n.partySettingsResetButton);

SemanticsNode _option(WidgetTester tester, String label) =>
    tester.getSemantics(find.bySemanticsLabel(label));

Matcher _selectedOption({required bool isChecked}) => isSemantics(
  isInMutuallyExclusiveGroup: true,
  hasCheckedState: true,
  isChecked: isChecked,
);

/// Labels of the ancestors of [node] that name the radio group, nearest
/// first. The title Text is a sibling of the group, so only the group's own
/// Semantics can appear here.
List<String> _ancestorLabels(SemanticsNode node) => <String>[
  for (SemanticsNode? n = node.parent; n != null; n = n.parent)
    if (n.label == kExampleChoiceLabel) n.label,
];

bool _resetEnabled(WidgetTester tester) =>
    tester.widget<FluxerButton>(_resetButton()).onPressed != null;

void main() {
  testWidgets('desktop shows the shared and desktop sections, then reset', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections();
    await _pumpPage(tester);

    expect(find.text(kExampleSectionTitle), findsOneWidget);
    expect(find.text(kExampleSectionDescription), findsOneWidget);
    expect(find.text(kExampleDesktopTitle), findsOneWidget);
    expect(find.text(kExampleMobileTitle), findsNothing);
    expect(find.text(kExampleSwitchLabel), findsOneWidget);
    expect(find.text(kExampleChoiceLabel), findsOneWidget);
    expect(find.text(kExampleSliderLabel), findsOneWidget);
    expect(find.text('80%'), findsWidgets);
    expect(find.text(testL10n.partySettingsResetSectionTitle), findsOneWidget);
    expect(find.byType(FluxerMenuGroup), findsNothing);
    expect(
      tester.getTopLeft(find.text(kExampleSectionTitle)).dy,
      lessThan(tester.getTopLeft(find.text(kExampleDesktopTitle)).dy),
    );
    expect(
      tester.getTopLeft(find.text(kExampleDesktopTitle)).dy,
      lessThan(
        tester
            .getTopLeft(find.text(testL10n.partySettingsResetSectionTitle))
            .dy,
      ),
    );
  });

  testWidgets('phones show the shared and phone sections in cards', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(platform: PartySettingsPlatform.mobile);
    await _pumpPage(tester, size: _kPhoneSize);

    expect(find.text(kExampleSectionTitle), findsOneWidget);
    expect(find.text(kExampleMobileTitle), findsOneWidget);
    expect(find.text(kExampleDesktopTitle), findsNothing);
    expect(
      find.ancestor(
        of: find.text(kExampleSwitchLabel),
        matching: find.byType(FluxerMenuGroup),
      ),
      findsOneWidget,
    );
  });

  testWidgets('rows change their settings and speak their state', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections();
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = await _pumpPage(tester);

    expect(
      tester.getSemantics(find.bySemanticsLabel(kExampleSwitchLabel).first),
      isSemantics(hasToggledState: true, isToggled: true),
    );
    await tester.tap(find.text(kExampleSwitchLabel));
    await tester.pumpAndSettle();
    expect(_value(container, kExampleOverlayEnabled), isFalse);

    expect(_option(tester, 'Top right'), _selectedOption(isChecked: true));
    expect(_option(tester, 'Bottom right'), _selectedOption(isChecked: false));
    expect(_ancestorLabels(_option(tester, 'Top right')), [
      kExampleChoiceLabel,
    ]);
    await tester.tap(find.text('Bottom right'));
    await tester.pumpAndSettle();
    expect(
      _value(container, kExampleOverlayCorner),
      ExampleOverlayCorner.bottomRight,
    );
    expect(_option(tester, 'Top right'), _selectedOption(isChecked: false));
    expect(_option(tester, 'Bottom right'), _selectedOption(isChecked: true));

    final FluxerSlider slider = tester.widget<FluxerSlider>(
      find.byType(FluxerSlider),
    );
    expect(slider.semanticLabel, kExampleSliderLabel);
    expect(slider.semanticValue?.call(slider.value!), '80%');
    expect(slider.maxValue, 5);
    slider.onValueChange?.call(5);
    await tester.pumpAndSettle();
    expect(_value(container, kExampleOverlayOpacity), 100);
    expect(find.text('100%'), findsWidgets);
    semantics.dispose();
  });

  testWidgets('reset is disabled at defaults and restores them on confirm', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections();
    final ProviderContainer container = await _pumpPage(tester);
    expect(_resetEnabled(tester), isFalse);

    container
        .read(partySettingProvider(kExampleOverlayEnabled).notifier)
        .set(false);
    container
        .read(partySettingProvider(kExampleOverlayCorner).notifier)
        .set(ExampleOverlayCorner.topLeft);
    container
        .read(partySettingProvider(kExampleDesktopOnly).notifier)
        .set(true);
    await tester.pumpAndSettle();
    expect(_resetEnabled(tester), isTrue);

    await tester.tap(_resetButton());
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partySettingsResetConfirmTitle), findsOneWidget);
    await tester.tap(
      find.widgetWithText(
        FluxerButton,
        testL10n.partySettingsResetConfirmAction,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(testL10n.partySettingsResetConfirmTitle), findsNothing);
    expect(_value(container, kExampleOverlayEnabled), isTrue);
    expect(
      _value(container, kExampleOverlayCorner),
      ExampleOverlayCorner.topRight,
    );
    expect(_value(container, kExampleDesktopOnly), isFalse);
    expect(_resetEnabled(tester), isFalse);
  });

  testWidgets('cancelling the reset keeps the changes', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections();
    final ProviderContainer container = await _pumpPage(tester);
    container
        .read(partySettingProvider(kExampleOverlayOpacity).notifier)
        .set(60);
    await tester.pumpAndSettle();

    await tester.tap(_resetButton());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FluxerButton, testL10n.cancel));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.partySettingsResetConfirmTitle), findsNothing);
    expect(_value(container, kExampleOverlayOpacity), 60);
  });

  testWidgets('says so instead of a blank pane when no section has rows', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kExampleEmptySection],
    );
    await _pumpPage(tester);
    expect(find.text(testL10n.partySettingsGamingEmpty), findsOneWidget);
    expect(find.text(kExampleSectionTitle), findsNothing);
  });

  testWidgets('leaves out a section whose feature the device lacks', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[
        kExampleOverlaySection,
        kExampleUnavailableSection,
      ],
    );
    await _pumpPage(tester);
    expect(find.text(kExampleSectionTitle), findsOneWidget);
    expect(find.text(kExampleUnavailableTitle), findsNothing);
    expect(find.text(testL10n.partySettingsGamingEmpty), findsNothing);
  });

  testWidgets('reset covers settings of empty and unavailable sections', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[
        kExampleOverlaySection,
        kExampleEmptySection,
        kExampleUnavailableSection,
      ],
    );
    final ProviderContainer container = await _pumpPage(tester);
    expect(_resetEnabled(tester), isFalse);

    container.read(partySettingProvider(kExampleEmptyOwned).notifier).set(true);
    await tester.pumpAndSettle();
    expect(_resetEnabled(tester), isTrue);
    container
        .read(partySettingProvider(kExampleUnavailableOwned).notifier)
        .set(true);
    await tester.pumpAndSettle();

    await tester.tap(_resetButton());
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(
        FluxerButton,
        testL10n.partySettingsResetConfirmAction,
      ),
    );
    await tester.pumpAndSettle();

    expect(_value(container, kExampleEmptyOwned), isFalse);
    expect(_value(container, kExampleUnavailableOwned), isFalse);
    expect(_resetEnabled(tester), isFalse);
  });

  testWidgets('a row whose setting its section does not list fails in debug', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kExampleUnlistedSection],
    );
    await _pumpPage(tester);
    final Object? error = tester.takeException();
    expect(error, isA<FlutterError>());
    expect('$error', contains(kExampleDesktopOnly.name));
    expect('$error', contains(kExampleUnlistedSection.id));
  });
}
