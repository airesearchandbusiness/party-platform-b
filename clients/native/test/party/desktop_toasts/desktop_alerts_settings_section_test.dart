import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/desktop_toasts/desktop_alerts_settings_section.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1400);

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
  test('the section is registered and owns its four settings', () {
    expect(partyGamingSettingsRegistry, contains(kDesktopAlertsSettingsEntry));
    expect(kDesktopAlertsSettingsEntry.id, 'party-desktop-alerts');
    expect(kDesktopAlertsSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyCallToastEnabled,
      kPartyCallFlashEnabled,
      kPartyChannelToastCollapse,
      kPartyRingInStreamerMode,
    ]);
    for (final PartySetting<Object?> setting
        in kDesktopAlertsSettingsEntry.settings) {
      expect(setting.defaultValue, isTrue, reason: setting.name);
    }
  });

  test('the section is available on Windows only', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() {
      debugPartySettingsPlatformOverride = null;
      debugDefaultTargetPlatformOverride = null;
    });
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    expect(
      visiblePartyGamingSettingsEntries(),
      isNot(contains(kDesktopAlertsSettingsEntry)),
    );

    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(
      visiblePartyGamingSettingsEntries(),
      contains(kDesktopAlertsSettingsEntry),
    );
  });

  testWidgets('the four switches are on and change their settings', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kDesktopAlertsSettingsEntry],
    );
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final ProviderContainer container = await _pumpPage(tester);

    expect(find.text(testL10n.partyDesktopAlertsTitle), findsWidgets);
    for (final String label in <String>[
      testL10n.partyDesktopAlertsCallToastLabel,
      testL10n.partyDesktopAlertsFlashLabel,
      testL10n.partyDesktopAlertsCollapseLabel,
      testL10n.partyDesktopAlertsRingLabel,
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(
      find.text(testL10n.partyDesktopAlertsRingDescription),
      findsOneWidget,
    );

    await tester.tap(
      find.widgetWithText(
        FluxerSettingsSwitchItem,
        testL10n.partyDesktopAlertsRingLabel,
      ),
    );
    await tester.pumpAndSettle();
    expect(
      container.read(partySettingProvider(kPartyRingInStreamerMode)),
      isFalse,
    );
    debugDefaultTargetPlatformOverride = null;
  });
}
