import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';
import 'package:fluxer_app/party/window/window_pin_section.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import 'support/fake_window_manager.dart';

const Size _kDesktopSize = Size(1400, 1200);

final String _productName = InstanceRuntimeConfig.defaults.productName;

Future<ProviderContainer> _pumpPage(WidgetTester tester) async {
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

void main() {
  test('the section is registered for the desktop only, owning the pin', () {
    expect(partyGamingSettingsRegistry, contains(kWindowPinSettingsEntry));
    expect(kWindowPinSettingsEntry.id, 'party-window-pin');
    expect(kWindowPinSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kWindowPinSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyAlwaysOnTop,
    ]);
  });

  test('the section is absent on Android and present on Windows', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    expect(
      visiblePartyGamingSettingsEntries(),
      isNot(contains(kWindowPinSettingsEntry)),
    );

    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    expect(
      visiblePartyGamingSettingsEntries(),
      contains(kWindowPinSettingsEntry),
    );
  });

  testWidgets('the switch pins the window and the page reset unpins it', (
    WidgetTester tester,
  ) async {
    final List<bool> pins = fakeAlwaysOnTopChannel();
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kWindowPinSettingsEntry],
    );
    final ProviderContainer container = await _pumpPage(tester);
    // As the signed-in shell does.
    container.listen(partyAlwaysOnTopBindingProvider, (_, _) {});
    await tester.pump();

    expect(find.text(testL10n.partyWindowPinSectionTitle), findsWidgets);
    expect(
      find.text(testL10n.partyWindowPinSwitchLabel(_productName)),
      findsOneWidget,
    );
    expect(find.text(testL10n.partyWindowPinSwitchDescription), findsOneWidget);

    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(container.read(partySettingProvider(kPartyAlwaysOnTop)), isTrue);
    expect(pins.last, isTrue);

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

    expect(container.read(partySettingProvider(kPartyAlwaysOnTop)), isFalse);
    expect(pins.last, isFalse);
  });

  testWidgets('on Android the page does not show the section', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kWindowPinSettingsEntry],
      platform: PartySettingsPlatform.mobile,
    );
    await _pumpPage(tester);

    expect(
      find.text(testL10n.partyWindowPinSwitchLabel(_productName)),
      findsNothing,
    );
  });
}
