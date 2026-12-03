import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/audio_devices_settings_entry.dart';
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
      overrides: <Override>[inputModalityOverride(touch: false)],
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
  test('the section is registered for desktop with its one setting', () {
    expect(partyGamingSettingsRegistry, contains(kAudioDevicesSettingsEntry));
    expect(kAudioDevicesSettingsEntry.id, 'party-audio-devices');
    expect(kAudioDevicesSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kAudioDevicesSettingsEntry.settings, <PartySetting<Object?>>[
      kReturnToPreferredAudioDevice,
    ]);
    expect(kReturnToPreferredAudioDevice.name, startsWith('party_'));
    expect(kReturnToPreferredAudioDevice.defaultValue, isTrue);
  });

  testWidgets('appears on the Gaming page, switches and resets', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kAudioDevicesSettingsEntry],
    );
    final ProviderContainer c = await _pumpPage(tester);

    expect(find.text(testL10n.partyAudioDevicesTitle), findsWidgets);
    final Finder row = find.widgetWithText(
      FluxerSettingsSwitchItem,
      testL10n.partyAudioDevicesReturnLabel,
    );
    expect(row, findsOneWidget);
    expect(tester.widget<FluxerSettingsSwitchItem>(row).value, isTrue);

    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(
      c.read(partySettingProvider(kReturnToPreferredAudioDevice)),
      isFalse,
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

    expect(c.read(partySettingProvider(kReturnToPreferredAudioDevice)), isTrue);
  });
}
