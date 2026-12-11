import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/own_devices/own_device_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1200);

void main() {
  test('on by default, from an empty store', () {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      ],
    );
    addTearDown(container.dispose);
    expect(
      container.read(partySettingProvider(kPartyMuteOwnOtherDevices)),
      isTrue,
    );
    expect(kPartyMuteOwnOtherDevices.name, 'party_mute_own_other_devices');
    expect(kPartyMuteOwnOtherDevices.decode('yes'), isNull);
  });

  test('the section is registered once, on both platforms', () {
    expect(
      partyGamingSettingsRegistry,
      contains(kPartyOwnDevicesSettingsEntry),
    );
    expect(
      partyGamingSettingsRegistry
          .where((PartySettingsEntry e) => e.id == 'party-own-devices')
          .length,
      1,
    );
    expect(kPartyOwnDevicesSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
      PartySettingsPlatform.mobile,
    });
    expect(kPartyOwnDevicesSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyMuteOwnOtherDevices,
    ]);
    expect(
      kPartyOwnDevicesSettingsEntry.title(testL10n, 'Party'),
      'Your other devices',
    );
  });

  test('search finds it by "echo", "phone" and the switch label', () {
    final String terms = <String>[
      for (final PartySettingsText term
          in kPartyOwnDevicesSettingsEntry.searchTerms)
        term(testL10n, 'Party'),
    ].join(' ').toLowerCase();
    expect(terms, contains('echo'));
    expect(terms, contains('phone'));
    expect(terms, contains('second device'));
    expect(
      terms,
      contains(testL10n.partyOwnDevicesMuteSwitchLabel.toLowerCase()),
    );
  });

  testWidgets('the switch row renders and turns the guard off', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kPartyOwnDevicesSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(size: _kDesktopSize),
            child: const Scaffold(body: PartyGamingSettingsPage()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );
    expect(find.text(testL10n.partyOwnDevicesMuteSwitchLabel), findsOneWidget);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyMuteOwnOtherDevices)), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
