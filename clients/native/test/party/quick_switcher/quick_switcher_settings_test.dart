import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_settings.dart';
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
    expect(container.read(partySettingProvider(kPartySwitcherRanking)), isTrue);
    expect(kPartySwitcherRanking.name, startsWith(kPartySettingNamePrefix));
  });

  test('the section is registered on both platforms with its setting', () {
    expect(
      partyGamingSettingsRegistry,
      contains(kPartyQuickSwitcherSettingsEntry),
    );
    expect(kPartyQuickSwitcherSettingsEntry.id, 'party-quick-switcher');
    expect(
      kPartyQuickSwitcherSettingsEntry.platforms,
      kAllPartySettingsPlatforms,
    );
    expect(kPartyQuickSwitcherSettingsEntry.settings, <PartySetting<Object?>>[
      kPartySwitcherRanking,
    ]);
    expect(
      kPartyQuickSwitcherSettingsEntry.title(testL10n, 'Party'),
      'Quick switcher',
    );
    expect(<String>[
      for (final PartySettingsText term
          in kPartyQuickSwitcherSettingsEntry.searchTerms)
        term(testL10n, 'Party'),
    ], contains(testL10n.partyQuickSwitcherRankingLabel));
    // Shown on phones and Macs too, and the key can be changed.
    expect(
      testL10n.partyQuickSwitcherRankingDescription,
      isNot(contains('Ctrl')),
    );
  });

  testWidgets('the switch turns the ranking off', (WidgetTester tester) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kPartyQuickSwitcherSettingsEntry],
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
    expect(find.text(testL10n.partyQuickSwitcherRankingLabel), findsOneWidget);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartySwitcherRanking)), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
