import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1200);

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
  test('the section is registered for the desktop, owning its setting', () {
    expect(
      partyGamingSettingsRegistry,
      contains(kDesktopVoiceIndicatorsSettingsEntry),
    );
    expect(
      kDesktopVoiceIndicatorsSettingsEntry.id,
      'party-desktop-voice-indicators',
    );
    expect(
      kDesktopVoiceIndicatorsSettingsEntry.platforms,
      <PartySettingsPlatform>{PartySettingsPlatform.desktop},
    );
    expect(
      kDesktopVoiceIndicatorsSettingsEntry.settings,
      <PartySetting<Object?>>[kDesktopVoiceIndicators],
    );
  });

  testWidgets('the switch turns the indicators off', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kDesktopVoiceIndicatorsSettingsEntry],
    );
    final ProviderContainer container = await _pumpPage(tester);

    expect(find.text(testL10n.partyVoiceGlanceSectionTitle), findsWidgets);
    expect(find.text(testL10n.partyVoiceGlanceSwitchLabel), findsOneWidget);
    expect(
      find.text(testL10n.partyVoiceGlanceSwitchDescription),
      findsOneWidget,
    );
    expect(
      container.read(partySettingProvider(kDesktopVoiceIndicators)),
      isTrue,
    );

    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(
      container.read(partySettingProvider(kDesktopVoiceIndicators)),
      isFalse,
    );
  });

  testWidgets('on Android the page does not show the section', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kDesktopVoiceIndicatorsSettingsEntry],
      platform: PartySettingsPlatform.mobile,
    );
    await _pumpPage(tester);
    expect(find.text(testL10n.partyVoiceGlanceSwitchLabel), findsNothing);
  });
}
