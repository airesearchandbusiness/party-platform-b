import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/read_hold/read_hold.dart';
import 'package:fluxer_app/party/read_hold/read_hold_settings_section.dart';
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
  test('the section is registered for the desktop only, owning the hold', () {
    expect(partyGamingSettingsRegistry, contains(kReadHoldSettingsEntry));
    expect(kReadHoldSettingsEntry.id, 'party-read-hold');
    expect(kReadHoldSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kReadHoldSettingsEntry.settings, <PartySetting<Object?>>[
      kHoldReadWhileUnfocused,
    ]);
  });

  test('the section is absent on Android and present on Windows', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    expect(
      visiblePartyGamingSettingsEntries(),
      isNot(contains(kReadHoldSettingsEntry)),
    );
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    expect(
      visiblePartyGamingSettingsEntries(),
      contains(kReadHoldSettingsEntry),
    );
  });

  testWidgets('the switch turns the unfocused hold on, and says the hidden '
      'hold is always on', (WidgetTester tester) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kReadHoldSettingsEntry],
    );
    final ProviderContainer container = await _pumpPage(tester);

    expect(find.text(testL10n.partyReadHoldSectionTitle), findsWidgets);
    expect(find.text(testL10n.partyReadHoldSwitchLabel), findsOneWidget);
    expect(
      find.text(testL10n.partyReadHoldSwitchDescription(_productName)),
      findsOneWidget,
    );
    expect(
      testL10n.partyReadHoldSwitchDescription(_productName),
      contains('minimised or in the tray always stay unread'),
    );
    expect(
      container.read(partySettingProvider(kHoldReadWhileUnfocused)),
      isFalse,
    );

    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(
      container.read(partySettingProvider(kHoldReadWhileUnfocused)),
      isTrue,
    );
  });
}
