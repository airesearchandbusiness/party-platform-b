import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search_index.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/settings/party_settings_search.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _desktop = Size(1400, 1200);

void main() {
  test('on by default, on every platform, registered once', () {
    expect(kPartyCodeChips.name, 'party_lobby_codes');
    expect(kPartyCodeChips.name, startsWith(kPartySettingNamePrefix));
    expect(kPartyCodeChips.defaultValue, isTrue);
    expect(kPartyCodeSettingsEntry.id, 'party-lobby-codes');
    expect(kPartyCodeSettingsEntry.platforms, kAllPartySettingsPlatforms);
    expect(kPartyCodeSettingsEntry.isAvailable, isNull);
    expect(kPartyCodeSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyCodeChips,
    ]);
    expect(
      partyGamingSettingsRegistry.where(
        (PartySettingsEntry e) => e == kPartyCodeSettingsEntry,
      ),
      hasLength(1),
    );
  });

  test('settings search finds it by the words a player types', () {
    final UserSettingsSearchDescriptor hit =
        partyGamingSettingsSearchDescriptors().singleWhere(
          (UserSettingsSearchDescriptor d) => d.fieldId == 'party-lobby-codes',
        );
    final String words = <String>[
      hit.label(testL10n, productName: 'Party'),
      for (final UserSettingsSearchLabel keyword in hit.keywords)
        keyword(testL10n, productName: 'Party'),
    ].join('\n').toLowerCase();
    for (final String word in <String>[
      'lobby code',
      'server address',
      'connect',
    ]) {
      expect(words, contains(word));
    }
  });

  testWidgets('the switch turns the chips off, and reset turns them on', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = _desktop
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kPartyCodeSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(size: _desktop),
            child: const Scaffold(body: PartyGamingSettingsPage()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );
    expect(find.text(testL10n.partyLobbyCodesSwitchLabel), findsOneWidget);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(
      kPartyCodeChips.readFrom(c.read(localSettingsStoreProvider)),
      isFalse,
    );
    resetPartySettings(c.read, kPartyCodeSettingsEntry.settings);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyCodeChips)), isTrue);
    expect(
      kPartyCodeChips.readFrom(c.read(localSettingsStoreProvider)),
      isTrue,
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
