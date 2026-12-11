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
      container.read(partySettingProvider(kPartyChatSendBlipRetry)),
      isTrue,
    );
    expect(kPartyChatSendBlipRetry.name, 'party_chat_send_blip_retry');
  });

  test('the section is registered on both platforms with its setting', () {
    expect(
      partyGamingSettingsRegistry,
      contains(kPartyChatSendBlipSettingsEntry),
    );
    expect(kPartyChatSendBlipSettingsEntry.id, 'party-chat-send-blips');
    expect(
      kPartyChatSendBlipSettingsEntry.platforms,
      kAllPartySettingsPlatforms,
    );
    expect(kPartyChatSendBlipSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyChatSendBlipRetry,
    ]);
  });

  for (final PartySettingsPlatform platform in PartySettingsPlatform.values) {
    test('settings search finds the section on ${platform.name}', () {
      debugPartySettingsPlatformOverride = platform;
      addTearDown(() => debugPartySettingsPlatformOverride = null);
      final UserSettingsSearchDescriptor descriptor =
          partyGamingSettingsSearchDescriptors().singleWhere(
            (UserSettingsSearchDescriptor d) =>
                d.id == 'party:party-chat-send-blips',
          );
      expect(
        descriptor.label(testL10n, productName: 'Acme'),
        testL10n.partyChatSendBlipSectionTitle,
      );
      expect(
        <String>[
          for (final UserSettingsSearchLabel k in descriptor.keywords)
            k(testL10n, productName: 'Acme'),
        ],
        containsAll(<String>[
          testL10n.partyChatSendBlipSwitchLabel,
          testL10n.partyChatSendBlipSwitchDescription('Acme'),
        ]),
      );
    });
  }

  test('the strings name the product and the retry count', () {
    expect(
      testL10n.partyChatSendBlipSwitchDescription('Acme'),
      startsWith(
        'If a message fails because the connection dropped, Acme '
        'tries again up to 3 times',
      ),
    );
  });

  testWidgets('the switch turns the quiet resend off', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kPartyChatSendBlipSettingsEntry],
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
    expect(find.text(testL10n.partyChatSendBlipSectionTitle), findsWidgets);
    expect(find.text(testL10n.partyChatSendBlipSwitchLabel), findsOneWidget);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyChatSendBlipRetry)), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
