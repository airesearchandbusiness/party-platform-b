import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search_index.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blip_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/settings/party_settings_search.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_settings.dart';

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
    expect(container.read(partySettingProvider(kPartyUploadFitOffer)), isTrue);
    expect(kPartyUploadFitOffer.name, 'party_upload_fit_offer');
  });

  test('registered on both platforms, after Sending messages', () {
    expect(
      partyGamingSettingsRegistry.indexOf(kPartyUploadFitSettingsEntry),
      partyGamingSettingsRegistry.indexOf(kPartyChatSendBlipSettingsEntry) + 1,
    );
    expect(kPartyUploadFitSettingsEntry.id, 'party-upload-fit');
    expect(kPartyUploadFitSettingsEntry.platforms, kAllPartySettingsPlatforms);
    expect(kPartyUploadFitSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyUploadFitOffer,
    ]);
  });

  for (final PartySettingsPlatform platform in PartySettingsPlatform.values) {
    test('settings search finds the section on ${platform.name}', () {
      debugPartySettingsPlatformOverride = platform;
      addTearDown(() => debugPartySettingsPlatformOverride = null);
      final UserSettingsSearchDescriptor descriptor =
          partyGamingSettingsSearchDescriptors().singleWhere(
            (UserSettingsSearchDescriptor d) =>
                d.id == 'party:party-upload-fit',
          );
      expect(
        descriptor.label(testL10n, productName: 'Acme'),
        testL10n.partyUploadFitSectionTitle,
      );
      final String words = <String>[
        for (final UserSettingsSearchLabel k in descriptor.keywords)
          k(testL10n, productName: 'Acme'),
      ].join('\n');
      for (final String word in <String>[
        'screenshot',
        'image size',
        'upload limit',
        'compress',
        testL10n.partyUploadFitOfferLabel,
        testL10n.partyUploadFitOfferHint('Acme'),
      ]) {
        expect(words, contains(word));
      }
    });
  }

  testWidgets('the switch turns the offer off', (WidgetTester tester) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kPartyUploadFitSettingsEntry],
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
    expect(find.text(testL10n.partyUploadFitSectionTitle), findsWidgets);
    expect(find.text(testL10n.partyUploadFitOfferLabel), findsOneWidget);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyUploadFitOffer)), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
