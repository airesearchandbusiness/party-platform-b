import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_settings.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/narrow_shell/narrow_shell_section.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import 'support/narrow_shell_fakes.dart';

const Size _kDesktopSize = Size(1400, 1200);

void main() {
  test('the section is registered for the desktop only', () {
    expect(partyGamingSettingsRegistry, contains(kNarrowShellSettingsEntry));
    expect(kNarrowShellSettingsEntry.id, 'party-side-window');
    expect(kNarrowShellSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kNarrowShellSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyChannelPanelHidden,
      kPartyNarrowVoicePage,
      kPartyCompactUserArea,
    ]);
    expect(kNarrowShellSettingsEntry.title(testL10n, 'Party'), 'Narrow window');
    expect(
      kNarrowShellSettingsEntry.description?.call(testL10n, 'Party'),
      testL10n.partySideWindowSectionDescription,
    );

    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    expect(
      visiblePartyGamingSettingsEntries(),
      isNot(contains(kNarrowShellSettingsEntry)),
    );
  });

  test('the help text names the bound shortcut, or the button', () {
    expect(
      partySideWindowHideHint(testL10n, r'Ctrl+\'),
      r'Folds communities and channels into a drawer. Ctrl+\ shows them.',
    );
    expect(
      partySideWindowHideHint(testL10n, null),
      testL10n.partySideWindowHideHintNoKey,
    );
  });

  test('the compact voice page is on by default, under a Party name', () {
    expect(kPartyNarrowVoicePage.name, 'party_narrow_voice_page');
    expect(kPartyNarrowVoicePage.defaultValue, isTrue);
  });

  test('the compact voice panel is on by default, under a Party name', () {
    expect(kPartyCompactUserArea.name, 'party_compact_user_area');
    expect(kPartyCompactUserArea.defaultValue, isTrue);
  });

  test('settings search for "short windows" finds the section', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    final List<UserSettingsSearchHit> hits = searchUserSettings(
      l10n: testL10n,
      query: 'short windows',
      visibleSections: <UserSettingsSection>{UserSettingsSection.partyGaming},
      isTouchPrimary: false,
    );
    expect(
      hits.any(
        (UserSettingsSearchHit hit) =>
            hit.fieldId == kNarrowShellSettingsEntry.id,
      ),
      isTrue,
    );
  });

  test('settings search for "compact voice" finds the section', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    final List<UserSettingsSearchHit> hits = searchUserSettings(
      l10n: testL10n,
      query: 'compact voice',
      visibleSections: <UserSettingsSection>{UserSettingsSection.partyGaming},
      isTouchPrimary: false,
    );
    expect(
      hits.any(
        (UserSettingsSearchHit hit) =>
            hit.fieldId == kNarrowShellSettingsEntry.id,
      ),
      isTrue,
    );
  });

  testWidgets('the switch hides the channel list', (WidgetTester tester) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kNarrowShellSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
          ...narrowShellOverrides(),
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

    expect(find.text(testL10n.partySideWindowHideLabel), findsOneWidget);
    expect(
      find.text(testL10n.partySideWindowHideHint(r'Ctrl+\')),
      findsOneWidget,
    );
    await tester.tap(find.byType(FluxerSettingsSwitchItem).first);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the compact voice page switch shows and writes its setting', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kNarrowShellSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
          ...narrowShellOverrides(),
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

    expect(find.text(testL10n.partyNarrowVoiceLabel), findsOneWidget);
    expect(find.text(testL10n.partyNarrowVoiceHint), findsOneWidget);
    expect(c.read(partySettingProvider(kPartyNarrowVoicePage)), isTrue);
    final Finder voiceSwitch = find.ancestor(
      of: find.text(testL10n.partyNarrowVoiceLabel),
      matching: find.byType(FluxerSettingsSwitchItem),
    );
    await tester.tap(voiceSwitch);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyNarrowVoicePage)), isFalse);
    expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isFalse);
    await tester.tap(voiceSwitch);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyNarrowVoicePage)), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the compact voice panel switch shows and writes its setting', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = _kDesktopSize
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kNarrowShellSettingsEntry],
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          inputModalityOverride(touch: false),
          ...narrowShellOverrides(),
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

    expect(find.text(testL10n.partyCompactUserAreaLabel), findsOneWidget);
    expect(find.text(testL10n.partyCompactUserAreaHint), findsOneWidget);
    expect(c.read(partySettingProvider(kPartyCompactUserArea)), isTrue);
    final Finder panelSwitch = find.ancestor(
      of: find.text(testL10n.partyCompactUserAreaLabel),
      matching: find.byType(FluxerSettingsSwitchItem),
    );
    await tester.ensureVisible(panelSwitch);
    await tester.pumpAndSettle();
    await tester.tap(panelSwitch);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyCompactUserArea)), isFalse);
    expect(c.read(partySettingProvider(kPartyNarrowVoicePage)), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
