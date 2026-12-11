import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion_settings.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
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

const Size _kDesktopSize = Size(1400, 1200);

Future<ProviderContainer> _pumpPage(
  WidgetTester tester, {
  required bool detectionOn,
}) async {
  tester.view
    ..physicalSize = _kDesktopSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  useExampleGamingSections(
    entries: const <PartySettingsEntry>[kCalmMotionSettingsEntry],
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
  c
      .read(partySettingProvider(kGameModeAutoFullScreen).notifier)
      .set(detectionOn);
  await tester.pumpAndSettle();
  return c;
}

FluxerSettingsSwitchItem _row(WidgetTester tester) => tester
    .widget<FluxerSettingsSwitchItem>(find.byType(FluxerSettingsSwitchItem));

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('the section is registered for the desktop with its setting', () {
    expect(partyGamingSettingsRegistry, contains(kCalmMotionSettingsEntry));
    expect(kCalmMotionSettingsEntry.id, 'party-calm-motion');
    expect(kCalmMotionSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kCalmMotionSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyCalmMotionDuringGame,
    ]);
  });

  test('available on Windows only', () {
    for (final TargetPlatform platform in <TargetPlatform>[
      TargetPlatform.linux,
      TargetPlatform.macOS,
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      expect(kCalmMotionSettingsEntry.isAvailable!(), isFalse);
    }
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(kCalmMotionSettingsEntry.isAvailable!(), isTrue);
  });

  test('the hint quotes the detection row and Game mode', () {
    expect(
      testL10n.partyCalmMotionNeedsDetectionHint,
      allOf(
        contains('"${testL10n.partyGameModeAutoFullScreenLabel}"'),
        contains(testL10n.partyGameModeTitle),
      ),
    );
  });

  test('settings search finds the section by "calm"', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    final List<UserSettingsSearchHit> hits = searchVisibleUserSettings(
      l10n: testL10n,
      query: 'calm',
      showBilling: false,
      isTouchPrimary: false,
    );
    expect(
      hits.any(
        (UserSettingsSearchHit hit) =>
            hit.section == UserSettingsSection.partyGaming &&
            hit.fieldId == kCalmMotionSettingsEntry.id,
      ),
      isTrue,
    );
  });

  testWidgets('with detection on, the switch works and persists', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(tester, detectionOn: true);
    expect(find.text(testL10n.partyCalmMotionSectionTitle), findsWidgets);
    expect(_row(tester).enabled, isTrue);
    expect(
      _row(tester).description,
      testL10n.partyCalmMotionDuringGameDescription,
    );
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyCalmMotionDuringGame)), isTrue);
    expect(
      kPartyCalmMotionDuringGame.readFrom(c.read(localSettingsStoreProvider)),
      isTrue,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('with detection off, the row is disabled with the hint and '
      'keeps the choice', (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(tester, detectionOn: true);
    c.read(partySettingProvider(kPartyCalmMotionDuringGame).notifier).set(true);
    c.read(partySettingProvider(kGameModeAutoFullScreen).notifier).set(false);
    await tester.pumpAndSettle();
    expect(_row(tester).enabled, isFalse);
    expect(
      _row(tester).description,
      testL10n.partyCalmMotionNeedsDetectionHint,
    );
    expect(c.read(partySettingProvider(kPartyCalmMotionDuringGame)), isTrue);

    c.read(partySettingProvider(kGameModeAutoFullScreen).notifier).set(true);
    await tester.pumpAndSettle();
    expect(_row(tester).enabled, isTrue);
    expect(_row(tester).value, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });
}
