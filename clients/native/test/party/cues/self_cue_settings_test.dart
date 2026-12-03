import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/cues/self_cue_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1400);

Future<ProviderContainer> _pumpPage(WidgetTester tester) async {
  useExampleGamingSections(
    entries: <PartySettingsEntry>[kPartyOwnCuesSettingsEntry],
  );
  tester.view
    ..physicalSize = _kDesktopSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(child: const Scaffold(body: PartyGamingSettingsPage())),
  );
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(
    tester.element(find.byType(PartyGamingSettingsPage)),
  );
}

void main() {
  test('the setting is stored as party_self_cue_volume, 0 to 100, '
      'default 100', () {
    expect(kPartySelfCueVolume.name, 'party_self_cue_volume');
    expect(kPartySelfCueVolume.defaultValue, 100);
    expect(kPartySelfCueVolume.min, 0);
    expect(kPartySelfCueVolume.max, 100);
    expect(kPartyOwnCuesSettingsEntry.id, 'party-own-cues');
  });

  test('the percentage becomes the feedback volume scale', () {
    expect(partySelfCueVolumeScale(100), 1);
    expect(partySelfCueVolumeScale(50), 0.5);
    expect(partySelfCueVolumeScale(0), 0);
  });

  test('the section is registered on the Gaming page', () {
    expect(
      partyGamingSettingsRegistry,
      contains(same(kPartyOwnCuesSettingsEntry)),
    );
  });

  testWidgets('the Gaming page shows the slider and reset restores 100', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpPage(tester);

    expect(find.text(testL10n.partySelfCueVolumeTitle), findsWidgets);
    expect(find.text(testL10n.partySelfCueVolumeLabel), findsOneWidget);
    expect(find.text(testL10n.partySelfCueVolumeDescription), findsOneWidget);
    expect(find.byType(FluxerSlider), findsOneWidget);

    container.read(partySettingProvider(kPartySelfCueVolume).notifier).set(40);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partySelfCueVolumeValue(40)), findsWidgets);

    final Finder reset = find.widgetWithText(
      FluxerButton,
      testL10n.partySettingsResetButton,
    );
    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(
        FluxerButton,
        testL10n.partySettingsResetConfirmAction,
      ),
    );
    await tester.pumpAndSettle();

    expect(container.read(partySettingProvider(kPartySelfCueVolume)), 100);
  });
}
