import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/background/hidden_saver_settings_entry.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_settings.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 1200);

Future<ProviderContainer> _pumpPage(WidgetTester tester) async {
  tester.view
    ..physicalSize = _kDesktopSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  useExampleGamingSections(
    entries: const <PartySettingsEntry>[kStreamSaverSettingsEntry],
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
  return ProviderScope.containerOf(
    tester.element(find.byType(PartyGamingSettingsPage)),
  );
}

FluxerSettingsSwitchItem _row(WidgetTester tester) => tester
    .widget<FluxerSettingsSwitchItem>(find.byType(FluxerSettingsSwitchItem));

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('registered after the minimised saver, with its setting', () {
    final int index = partyGamingSettingsRegistry.indexOf(
      kStreamSaverSettingsEntry,
    );
    expect(partyGamingSettingsRegistry[index - 1], kHiddenSaverSettingsEntry);
    expect(kStreamSaverSettingsEntry.id, 'party-stream-saver');
    expect(kStreamSaverSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    // What "Reset to defaults" covers.
    expect(kStreamSaverSettingsEntry.settings, <PartySetting<Object?>>[
      kPauseVideoUnderGame,
    ]);
  });

  test('on by default, under a party_ storage name', () {
    expect(kPauseVideoUnderGame.defaultValue, isTrue);
    expect(kPauseVideoUnderGame.name, 'party_pause_video_under_game');
  });

  test('available on Windows only', () {
    for (final TargetPlatform platform in TargetPlatform.values) {
      debugDefaultTargetPlatformOverride = platform;
      expect(
        kStreamSaverSettingsEntry.isAvailable!(),
        platform == TargetPlatform.windows,
        reason: '$platform',
      );
    }
  });

  test('the hint quotes the detection row and Game mode', () {
    expect(
      testL10n.partyStreamSaverNeedsDetectionHint,
      allOf(
        contains('"${testL10n.partyGameModeAutoFullScreenLabel}"'),
        contains(testL10n.partyGameModeTitle),
      ),
    );
  });

  test('settings search finds the section by "bandwidth"', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    expect(
      searchVisibleUserSettings(
        l10n: testL10n,
        query: 'bandwidth',
        showBilling: false,
        isTouchPrimary: false,
      ).any(
        (UserSettingsSearchHit hit) =>
            hit.section == UserSettingsSection.partyGaming &&
            hit.fieldId == kStreamSaverSettingsEntry.id,
      ),
      isTrue,
    );
  });

  testWidgets('the switch is on, works and persists; a reset turns it back '
      'on', (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(tester);
    expect(find.text(testL10n.partyStreamSaverSectionTitle), findsWidgets);
    expect(_row(tester).enabled, isTrue);
    expect(_row(tester).value, isTrue);
    expect(_row(tester).description, contains('Voice and stream audio keep'));
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(
      kPauseVideoUnderGame.readFrom(c.read(localSettingsStoreProvider)),
      isFalse,
    );
    resetPartySettings(c.read, kStreamSaverSettingsEntry.settings);
    await tester.pumpAndSettle();
    expect(_row(tester).value, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('with detection off, the row is disabled with the hint and '
      'keeps the choice', (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(tester);
    c.read(partySettingProvider(kPauseVideoUnderGame).notifier).set(false);
    c.read(partySettingProvider(kGameModeAutoFullScreen).notifier).set(false);
    await tester.pumpAndSettle();
    expect(_row(tester).enabled, isFalse);
    expect(
      _row(tester).description,
      testL10n.partyStreamSaverNeedsDetectionHint,
    );
    expect(c.read(partySettingProvider(kPauseVideoUnderGame)), isFalse);

    c.read(partySettingProvider(kGameModeAutoFullScreen).notifier).set(true);
    await tester.pumpAndSettle();
    expect(_row(tester).enabled, isTrue);
    expect(_row(tester).value, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });
}
