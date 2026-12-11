import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search_index.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/settings/party_settings_search.dart';
import 'package:fluxer_app/party/theme/party_comfort_section.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1400);

Future<ProviderContainer> _pumpPage(
  WidgetTester tester, {
  bool highContrast = false,
}) async {
  useExampleGamingSections(
    entries: <PartySettingsEntry>[kPartyReadabilitySettingsEntry],
  );
  tester.view
    ..physicalSize = _kDesktopSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(size: _kDesktopSize, highContrast: highContrast),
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

void main() {
  test('the section is registered on the Gaming page', () {
    expect(
      partyGamingSettingsRegistry,
      contains(same(kPartyReadabilitySettingsEntry)),
    );
  });

  testWidgets('rows render with their defaults', (WidgetTester tester) async {
    final ProviderContainer container = await _pumpPage(tester);

    expect(find.text(testL10n.partyReadabilityTitle), findsOneWidget);
    expect(find.text(testL10n.partyReadabilityDescription), findsOneWidget);
    expect(find.text(testL10n.partyReadabilityContrastLabel), findsWidgets);
    expect(find.text(testL10n.partyReadabilityContrastStandard), findsOne);
    expect(find.text(testL10n.partyReadabilityContrastHigh), findsOne);
    expect(find.text(testL10n.partyReadabilityContrastAsDesigned), findsOne);
    expect(find.text(testL10n.partyReadabilitySofterTextLabel), findsOne);
    expect(find.text(testL10n.partyReadabilityLegibleNamesLabel), findsOne);
    expect(find.text(testL10n.partyReadabilityShapeCuesLabel), findsOne);
    expect(find.text(testL10n.partyReadabilityShapeCuesDescription), findsOne);
    final String productName = container
        .read(instanceRuntimeConfigProvider)
        .productName;
    expect(
      find.text(testL10n.partyReadabilityNote(productName)),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyReadabilitySystemHighContrastNote),
      findsNothing,
    );
    expect(_value(container, kPartyContrastLevel), PartyContrastLevel.standard);
    expect(_value(container, kPartySofterText), isFalse);
    expect(_value(container, kPartyLegibleNameColours), isTrue);
    expect(_value(container, kPartyShapeCues), isTrue);
  });

  testWidgets('the shape cues switch writes its setting', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpPage(tester);

    await tester.ensureVisible(
      find.text(testL10n.partyReadabilityShapeCuesLabel),
    );
    await tester.tap(find.text(testL10n.partyReadabilityShapeCuesLabel));
    await tester.pumpAndSettle();
    expect(_value(container, kPartyShapeCues), isFalse);

    await tester.tap(find.text(testL10n.partyReadabilityShapeCuesLabel));
    await tester.pumpAndSettle();
    expect(_value(container, kPartyShapeCues), isTrue);
  });

  test('settings search finds the section by the shape cues label', () {
    expect(kPartyReadabilitySettingsEntry.settings, contains(kPartyShapeCues));
    final UserSettingsSearchDescriptor descriptor =
        partyGamingSettingsSearchDescriptors().singleWhere(
          (UserSettingsSearchDescriptor d) => d.id == 'party:party-readability',
        );
    expect(<String>[
      for (final UserSettingsSearchLabel keyword in descriptor.keywords)
        keyword(testL10n, productName: 'Party'),
    ], contains(testL10n.partyReadabilityShapeCuesLabel));
  });

  testWidgets('choosing an option and switches write the settings', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpPage(tester);

    await tester.tap(find.text(testL10n.partyReadabilityContrastHigh));
    await tester.pumpAndSettle();
    expect(_value(container, kPartyContrastLevel), PartyContrastLevel.high);

    await tester.tap(find.text(testL10n.partyReadabilityContrastAsDesigned));
    await tester.pumpAndSettle();
    expect(
      _value(container, kPartyContrastLevel),
      PartyContrastLevel.asDesigned,
    );

    await tester.tap(find.text(testL10n.partyReadabilitySofterTextLabel));
    await tester.pumpAndSettle();
    expect(_value(container, kPartySofterText), isTrue);

    await tester.tap(find.text(testL10n.partyReadabilityLegibleNamesLabel));
    await tester.pumpAndSettle();
    expect(_value(container, kPartyLegibleNameColours), isFalse);
  });

  testWidgets('reset returns Standard, softer text off and names on', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpPage(tester);
    container
        .read(partySettingProvider(kPartyContrastLevel).notifier)
        .set(PartyContrastLevel.asDesigned);
    container.read(partySettingProvider(kPartySofterText).notifier).set(true);
    container
        .read(partySettingProvider(kPartyLegibleNameColours).notifier)
        .set(false);
    container.read(partySettingProvider(kPartyShapeCues).notifier).set(false);
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.widgetWithText(FluxerButton, testL10n.partySettingsResetButton),
    );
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

    expect(_value(container, kPartyContrastLevel), PartyContrastLevel.standard);
    expect(_value(container, kPartySofterText), isFalse);
    expect(_value(container, kPartyLegibleNameColours), isTrue);
    expect(_value(container, kPartyShapeCues), isTrue);
  });

  testWidgets('says when the system high contrast setting makes Standard '
      'work like High', (WidgetTester tester) async {
    final ProviderContainer container = await _pumpPage(
      tester,
      highContrast: true,
    );
    expect(
      find.text(testL10n.partyReadabilitySystemHighContrastNote),
      findsOneWidget,
    );

    container
        .read(partySettingProvider(kPartyContrastLevel).notifier)
        .set(PartyContrastLevel.high);
    await tester.pumpAndSettle();
    expect(
      find.text(testL10n.partyReadabilitySystemHighContrastNote),
      findsNothing,
    );
  });
}
