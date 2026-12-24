import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/own_devices/own_device_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/ready_check/ready_check_settings.dart';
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
    expect(container.read(partySettingProvider(kPartyReadyChecks)), isTrue);
    expect(kPartyReadyChecks.name, 'party_ready_checks');
  });

  test('registered once, after "Your other devices", on both platforms', () {
    expect(
      partyGamingSettingsRegistry.indexOf(kReadyCheckSettingsEntry),
      partyGamingSettingsRegistry.indexOf(kPartyOwnDevicesSettingsEntry) + 1,
    );
    expect(
      partyGamingSettingsRegistry.where(
        (PartySettingsEntry e) => e.id == 'party-ready-check',
      ),
      hasLength(1),
    );
    expect(kReadyCheckSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
      PartySettingsPlatform.mobile,
    });
    expect(kReadyCheckSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyReadyChecks,
    ]);
    expect(kReadyCheckSettingsEntry.title(testL10n, 'Party'), 'Ready check');
  });

  test('search finds it by "squad", "lobby" and the switch label', () {
    final String terms = <String>[
      for (final PartySettingsText term in kReadyCheckSettingsEntry.searchTerms)
        term(testL10n, 'Party'),
    ].join(' ').toLowerCase();
    expect(terms, contains('squad'));
    expect(terms, contains('lobby'));
    expect(
      terms,
      contains(testL10n.partyReadyCheckSettingsLabel.toLowerCase()),
    );
  });

  testWidgets('the switch turns it off', (WidgetTester tester) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kReadyCheckSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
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
    expect(find.text(testL10n.partyReadyCheckSettingsLabel), findsOneWidget);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyReadyChecks)), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
