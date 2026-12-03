import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/background/hidden_saver_settings_entry.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1200);

final String _productName = InstanceRuntimeConfig.defaults.productName;

void main() {
  test('the section is registered for the desktop only, owning the saver', () {
    expect(partyGamingSettingsRegistry, contains(kHiddenSaverSettingsEntry));
    expect(kHiddenSaverSettingsEntry.id, 'party-hidden-saver');
    expect(kHiddenSaverSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kHiddenSaverSettingsEntry.settings, <PartySetting<Object?>>[
      kPartySaveResourcesWhenHidden,
    ]);
  });

  test('the section is absent on Android and present on Windows', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    expect(
      visiblePartyGamingSettingsEntries(),
      isNot(contains(kHiddenSaverSettingsEntry)),
    );
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    expect(
      visiblePartyGamingSettingsEntries(),
      contains(kHiddenSaverSettingsEntry),
    );
  });

  test('the strings name the product, never a literal brand', () {
    expect(
      testL10n.partyHiddenSaverSwitchLabel('Acme'),
      'Save resources while Acme is minimised',
    );
    expect(
      testL10n.partyHiddenSaverSwitchDescription('Acme'),
      startsWith('When Acme is in the tray or minimised'),
    );
  });

  testWidgets('the switch turns the saver off and the page reset turns it '
      'back on', (WidgetTester tester) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kHiddenSaverSettingsEntry],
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
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );

    expect(find.text(testL10n.partyHiddenSaverSectionTitle), findsWidgets);
    expect(
      find.text(testL10n.partyHiddenSaverSwitchLabel(_productName)),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyHiddenSaverSwitchDescription(_productName)),
      findsOneWidget,
    );
    expect(container.read(partyHiddenSaverEnabledProvider), isTrue);

    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(container.read(partyHiddenSaverEnabledProvider), isFalse);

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
    expect(container.read(partyHiddenSaverEnabledProvider), isTrue);
  });
}
