import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search_index.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/cues/self_cue_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/push_sounds/party_push_sounds_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/settings/party_settings_search.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kPhoneSize = Size(400, 1600);

final String _productName = InstanceRuntimeConfig.defaults.productName;

void main() {
  test('the setting defaults to on under a party_ key', () {
    expect(kPartyPhonePushSounds.name, 'party_phone_push_sounds');
    expect(kPartyPhonePushSounds.defaultValue, isTrue);
  });

  test('the section is registered for phones, right after own sounds', () {
    final int own = partyGamingSettingsRegistry.indexOf(
      kPartyOwnCuesSettingsEntry,
    );
    expect(
      partyGamingSettingsRegistry.indexOf(kPartyPhonePushSoundsSettingsEntry),
      own + 1,
    );
    expect(kPartyPhonePushSoundsSettingsEntry.id, 'party-phone-push-sounds');
    expect(
      kPartyPhonePushSoundsSettingsEntry.platforms,
      <PartySettingsPlatform>{PartySettingsPlatform.mobile},
    );
    expect(kPartyPhonePushSoundsSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyPhonePushSounds,
    ]);
  });

  test('the section is hidden on desktop and shown on Android', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    expect(
      visiblePartyGamingSettingsEntries(),
      isNot(contains(kPartyPhonePushSoundsSettingsEntry)),
    );
    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    expect(
      visiblePartyGamingSettingsEntries(),
      contains(kPartyPhonePushSoundsSettingsEntry),
    );
  });

  test('settings search finds the section by title, label and text', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    final UserSettingsSearchDescriptor descriptor =
        partyGamingSettingsSearchDescriptors().singleWhere(
          (UserSettingsSearchDescriptor d) =>
              d.id == 'party:party-phone-push-sounds',
        );
    expect(
      descriptor.label(testL10n, productName: 'Acme'),
      testL10n.partyPhonePushSoundsTitle,
    );
    final List<String> keywords = <String>[
      for (final UserSettingsSearchLabel k in descriptor.keywords)
        k(testL10n, productName: 'Acme'),
    ];
    expect(
      keywords,
      containsAll(<String>[
        testL10n.partyPhonePushSoundsTitle,
        testL10n.partyPhonePushSoundsLabel('Acme'),
        testL10n.partyPhonePushSoundsDescription('Acme'),
      ]),
    );

    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    expect(
      partyGamingSettingsSearchDescriptors().map(
        (UserSettingsSearchDescriptor d) => d.id,
      ),
      isNot(contains('party:party-phone-push-sounds')),
    );
  });

  test('the strings name the product, never a literal brand', () {
    expect(
      testL10n.partyPhonePushSoundsLabel('Acme'),
      'Acme sounds for DMs and mentions',
    );
    expect(testL10n.partyPhonePushSoundsDescription('Acme'), contains('Acme'));
    expect(
      testL10n.partyNotificationChannelDirectMessages('Acme'),
      'Acme direct messages',
    );
    expect(testL10n.partyNotificationChannelMentions('Acme'), 'Acme mentions');
  });

  testWidgets('the switch turns Party phone sounds off and reset turns them '
      'back on', (WidgetTester tester) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kPartyPhonePushSoundsSettingsEntry],
      platform: PartySettingsPlatform.mobile,
    );
    tester.view
      ..physicalSize = _kPhoneSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [inputModalityOverride(touch: true)],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(size: _kPhoneSize),
            child: const Scaffold(body: PartyGamingSettingsPage()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );

    expect(find.text(testL10n.partyPhonePushSoundsTitle), findsWidgets);
    expect(
      find.text(testL10n.partyPhonePushSoundsLabel(_productName)),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyPhonePushSoundsDescription(_productName)),
      findsOneWidget,
    );
    expect(container.read(partySettingProvider(kPartyPhonePushSounds)), isTrue);

    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(
      container.read(partySettingProvider(kPartyPhonePushSounds)),
      isFalse,
    );

    await tester.ensureVisible(
      find.widgetWithText(FluxerButton, testL10n.partySettingsResetButton),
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
    expect(container.read(partySettingProvider(kPartyPhonePushSounds)), isTrue);
  });
}
