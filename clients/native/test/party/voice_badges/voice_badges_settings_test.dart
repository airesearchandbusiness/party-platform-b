import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/voice_badges/voice_badges_settings.dart';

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
    expect(container.read(partySettingProvider(kPartyPipNames)), isTrue);
    expect(kPartyPipNames.name, 'party_pip_names');
    expect(kPartyPipNames.name, startsWith(kPartySettingNamePrefix));
  });

  test('the section is registered once, with its setting and words', () {
    expect(
      partyGamingSettingsRegistry
          .where((PartySettingsEntry e) => e == kVoiceBadgesSettingsEntry)
          .length,
      1,
    );
    expect(kVoiceBadgesSettingsEntry.id, 'party-voice-badges');
    expect(kVoiceBadgesSettingsEntry.platforms, kAllPartySettingsPlatforms);
    expect(kVoiceBadgesSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyPipNames,
    ]);
    expect(
      kVoiceBadgesSettingsEntry.title(testL10n, 'Party'),
      testL10n.partyPipNamesSectionTitle,
    );
    expect(
      <String>[
        for (final PartySettingsText term
            in kVoiceBadgesSettingsEntry.searchTerms)
          term(testL10n, 'Party'),
      ],
      <String>[
        testL10n.partyPipNamesSwitchLabel,
        testL10n.partyPipNamesSwitchDescription,
      ],
    );
  });

  testWidgets('the switch turns the names off in the store', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kVoiceBadgesSettingsEntry],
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
    expect(find.text(testL10n.partyPipNamesSwitchLabel), findsOneWidget);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyPipNames)), isFalse);
    expect(
      kPartyPipNames.readFrom(c.read(localSettingsStoreProvider)),
      isFalse,
    );
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(kPartyPipNames.readFrom(c.read(localSettingsStoreProvider)), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
