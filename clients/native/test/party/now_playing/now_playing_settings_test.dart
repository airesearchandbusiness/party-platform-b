import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/now_playing/now_playing_record.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

const Size _kDesktopSize = Size(1400, 2400);

Future<ProviderContainer> _pumpPage(
  WidgetTester tester, {
  List<String> seen = const <String>[],
}) async {
  tester.view
    ..physicalSize = _kDesktopSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  useExampleGamingSections(
    entries: const <PartySettingsEntry>[kNowPlayingSettingsEntry],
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
  if (seen.isNotEmpty) {
    c.read(partySettingProvider(kNowPlayingSeen).notifier).set(seen);
    await tester.pumpAndSettle();
  }
  return c;
}

Finder _switchLabelled(String label) => find.byWidgetPredicate(
  (Widget w) => w is FluxerSettingsSwitchItem && w.label == label,
);

Finder _buttonLabelled(String label) =>
    find.byWidgetPredicate((Widget w) => w is FluxerButton && w.label == label);

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('registered once, for the desktop, without the crash record', () {
    expect(
      partyGamingSettingsRegistry.where(
        (PartySettingsEntry e) => e.id == 'party-now-playing',
      ),
      <PartySettingsEntry>[kNowPlayingSettingsEntry],
    );
    expect(kNowPlayingSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kNowPlayingSettingsEntry.settings, <PartySetting<Object?>>[
      kNowPlayingEnabled,
      kNowPlayingExistingStatus,
      kNowPlayingIgnored,
      kNowPlayingRenames,
      kNowPlayingSeen,
    ]);
    expect(
      allPartyGamingSettings.map((PartySetting<Object?> s) => s.name),
      isNot(contains(kNowPlayingRecord.name)),
    );
  });

  test('defaults: off, keep mine, browsers and players ignored', () {
    expect(kNowPlayingEnabled.defaultValue, isFalse);
    expect(
      kNowPlayingExistingStatus.defaultValue,
      NowPlayingExistingStatusMode.keepMine,
    );
    expect(kNowPlayingIgnored.defaultValue, kNowPlayingDefaultIgnored);
    expect(kNowPlayingRenames.defaultValue, isEmpty);
    expect(kNowPlayingSeen.defaultValue, isEmpty);
  });

  test('hidden off Windows, also from search', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    for (final TargetPlatform platform in <TargetPlatform>[
      TargetPlatform.linux,
      TargetPlatform.macOS,
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      expect(kNowPlayingSettingsEntry.isAvailable!(), isFalse);
      expect(
        visiblePartyGamingSettingsEntries(),
        isNot(contains(kNowPlayingSettingsEntry)),
      );
      final List<UserSettingsSearchHit> hits = searchVisibleUserSettings(
        l10n: testL10n,
        query: 'custom status',
        showBilling: false,
        isTouchPrimary: false,
      );
      expect(
        hits.where(
          (UserSettingsSearchHit hit) =>
              hit.fieldId == kNowPlayingSettingsEntry.id,
        ),
        isEmpty,
      );
    }
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(kNowPlayingSettingsEntry.isAvailable!(), isTrue);
  });

  test('settings search finds the section on Windows', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    for (final String query in <String>[
      "what i'm playing",
      'show the game',
      'already have a custom status',
    ]) {
      final List<UserSettingsSearchHit> hits = searchVisibleUserSettings(
        l10n: testL10n,
        query: query,
        showBilling: false,
        isTouchPrimary: false,
      );
      expect(
        hits.any(
          (UserSettingsSearchHit hit) =>
              hit.section == UserSettingsSection.partyGaming &&
              hit.fieldId == kNowPlayingSettingsEntry.id,
        ),
        isTrue,
        reason: query,
      );
    }
  });

  test('the page reset leaves the crash record alone', () async {
    final ProviderContainer c = ProviderContainer(
      overrides: [fluxerDatabaseProvider.overrideWithValue(openTestDatabase())],
    );
    addTearDown(c.dispose);
    final NowPlayingRecord record = NowPlayingRecord(
      userId: 'u1',
      ownedText: 'Playing Hades',
      expiresAt: DateTime.utc(2026, 12, 12, 23),
    );
    c.read(partySettingProvider(kNowPlayingEnabled).notifier).set(true);
    c.read(partySettingProvider(kNowPlayingRecord).notifier).set(record);
    resetPartySettings(c.read, allPartyGamingSettings);
    await c.read(localSettingsStoreProvider).flush();
    expect(c.read(partySettingProvider(kNowPlayingEnabled)), isFalse);
    expect(c.read(partySettingProvider(kNowPlayingRecord)), record);
    expect(
      kNowPlayingRecord.readFrom(c.read(localSettingsStoreProvider)),
      record,
    );
  });

  testWidgets('the switch is off and the mode disabled until it is on', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(tester);
    expect(find.text(testL10n.partyNowPlayingSectionTitle), findsWidgets);
    expect(find.text(testL10n.partyNowPlayingPrivacy), findsOneWidget);
    final FluxerSettingsSwitchItem row = tester.widget(
      _switchLabelled(testL10n.partyNowPlayingSwitch),
    );
    expect(row.value, isFalse);
    expect(row.description, testL10n.partyNowPlayingSwitchSubtitle);
    PartyChoiceSetting<NowPlayingExistingStatusMode> mode() => tester.widget(
      find.byType(PartyChoiceSetting<NowPlayingExistingStatusMode>),
    );
    expect(mode().enabled, isFalse);

    await tester.tap(_switchLabelled(testL10n.partyNowPlayingSwitch));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kNowPlayingEnabled)), isTrue);
    expect(mode().enabled, isTrue);
    await tester.tap(find.text(testL10n.partyNowPlayingExistingRestore));
    await tester.pumpAndSettle();
    expect(
      c.read(partySettingProvider(kNowPlayingExistingStatus)),
      NowPlayingExistingStatusMode.showThenRestore,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('an empty seen list says so', (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(tester);
    final String productName = c
        .read(instanceRuntimeConfigProvider)
        .productName;
    expect(
      find.text(testL10n.partyNowPlayingSeenEmpty(productName)),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyNowPlayingSeenTitle(productName)),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('"Don\'t show this one" writes the ignore list and Reset '
      'ignored apps restores the defaults', (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(
      tester,
      seen: <String>['eldenring.exe=ELDEN RING'],
    );
    expect(find.text('ELDEN RING'), findsOneWidget);
    expect(find.text('eldenring.exe'), findsOneWidget);
    FluxerButton reset() =>
        tester.widget(_buttonLabelled(testL10n.partyNowPlayingResetIgnored));
    expect(reset().onPressed, isNull);

    await tester.tap(_switchLabelled(testL10n.partyNowPlayingHide));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kNowPlayingIgnored)), <String>[
      ...kNowPlayingDefaultIgnored,
      'eldenring.exe',
    ]);
    expect(
      tester
          .widget<FluxerSettingsSwitchItem>(
            _switchLabelled(testL10n.partyNowPlayingHide),
          )
          .value,
      isTrue,
    );

    await tester.tap(_buttonLabelled(testL10n.partyNowPlayingResetIgnored));
    await tester.pumpAndSettle();
    expect(
      c.read(partySettingProvider(kNowPlayingIgnored)),
      kNowPlayingDefaultIgnored,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('rename writes "exe=Name"; "Use the app\'s name" removes it', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer c = await _pumpPage(
      tester,
      seen: <String>['game-win64-shipping.exe'],
    );
    expect(find.text('game-win64-shipping'), findsOneWidget);

    await tester.tap(_buttonLabelled(testL10n.partyNowPlayingRename));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyNowPlayingRenameTitle), findsWidgets);
    expect(find.text(testL10n.partyNowPlayingRenameReset), findsNothing);
    FluxerButton save() =>
        tester.widget(_buttonLabelled(testL10n.partyNowPlayingRenameSave));
    expect(save().onPressed, isNull, reason: 'Save is disabled while blank');
    final Finder field = find.byType(TextField);
    expect(tester.widget<TextField>(field).autofocus, isTrue);
    expect(tester.widget<TextField>(field).maxLength, kNowPlayingNameMaxLength);

    await tester.enterText(field, '  Satisfactory = factory  ');
    await tester.pump();
    expect(save().onPressed, isNotNull);
    await tester.tap(_buttonLabelled(testL10n.partyNowPlayingRenameSave));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kNowPlayingRenames)), <String>[
      'game-win64-shipping.exe=Satisfactory = factory',
    ]);
    expect(find.text('Satisfactory = factory'), findsOneWidget);

    await tester.tap(_buttonLabelled(testL10n.partyNowPlayingRename));
    await tester.pumpAndSettle();
    await tester.tap(_buttonLabelled(testL10n.partyNowPlayingRenameReset));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kNowPlayingRenames)), isEmpty);
    expect(find.text('game-win64-shipping'), findsOneWidget);

    await tester.tap(_buttonLabelled(testL10n.partyNowPlayingRename));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Nope');
    await tester.tap(_buttonLabelled(testL10n.cancel));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kNowPlayingRenames)), isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
    debugDefaultTargetPlatformOverride = null;
  });
}
