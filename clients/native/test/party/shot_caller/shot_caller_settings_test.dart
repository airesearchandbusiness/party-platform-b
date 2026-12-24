import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_settings.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import '../voice_speaking/support/voice_speaking_fakes.dart';

const Size _kSize = Size(400, 1600);

Future<ProviderContainer> _pumpPage(
  WidgetTester tester, {
  PartySettingsPlatform platform = PartySettingsPlatform.desktop,
}) async {
  tester.view
    ..physicalSize = _kSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  useExampleGamingSections(
    entries: const <PartySettingsEntry>[kPartyShotCallerSettingsEntry],
    platform: platform,
  );
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: platform == PartySettingsPlatform.mobile),
        voiceSessionProvider.overrideWith(() => FakeVoiceSession(inGuildVoice)),
      ],
      child: const MediaQuery(
        data: MediaQueryData(
          size: _kSize,
          textScaler: TextScaler.linear(1.5),
          disableAnimations: true,
        ),
        child: Scaffold(body: PartyGamingSettingsPage()),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(
    tester.element(find.byType(PartyGamingSettingsPage)),
  );
}

final Finder _clear = find.widgetWithText(
  FluxerButton,
  testL10n.partyShotCallerClear,
);

void main() {
  test('registered after "Who is talking", for both platforms, with every '
      'setting', () {
    expect(
      partyGamingSettingsRegistry[partyGamingSettingsRegistry.indexOf(
            kPartyShotCallerSettingsEntry,
          ) -
          1],
      kVoiceSpeakingSettingsEntry,
    );
    expect(kPartyShotCallerSettingsEntry.id, 'party-shot-caller');
    expect(kPartyShotCallerSettingsEntry.platforms, kAllPartySettingsPlatforms);
    expect(kPartyShotCallerSettingsEntry.settings, <PartySetting<Object?>>[
      kPartyShotCaller,
      kPartyShotCallerOthersPercent,
      kPartyShotCallerReturn,
    ]);
  });

  test('names, defaults and holds', () {
    expect(kPartyShotCaller.name, 'party_shot_caller');
    expect(kPartyShotCaller.defaultValue, isTrue);
    expect(
      kPartyShotCallerOthersPercent.name,
      'party_shot_caller_others_percent',
    );
    expect(kPartyShotCallerOthersPercent.defaultValue, 30);
    expect(kPartyShotCallerOthersPercent.normalize(0), 5);
    expect(kPartyShotCallerOthersPercent.normalize(100), 80);
    expect(kPartyShotCallerReturn.name, 'party_shot_caller_return');
    expect(kPartyShotCallerReturn.defaultValue, ShotCallerReturn.normal);
    expect(
      <int>[for (final v in ShotCallerReturn.values) v.hold.inMilliseconds],
      <int>[300, 800, 1500],
    );
  });

  test('settings search finds it by "leader" and "quieter"', () {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.desktop;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    for (final String query in <String>['leader', 'quieter', 'shot caller']) {
      expect(
        searchVisibleUserSettings(
          l10n: testL10n,
          query: query,
          showBilling: false,
          isTouchPrimary: false,
        ).any(
          (UserSettingsSearchHit hit) =>
              hit.section == UserSettingsSection.partyGaming &&
              hit.fieldId == kPartyShotCallerSettingsEntry.id,
        ),
        isTrue,
        reason: query,
      );
    }
  });

  for (final PartySettingsPlatform platform in PartySettingsPlatform.values) {
    testWidgets('${platform.name}: fits 400 px at 150% text with people '
        'marked, and Clear works from the keyboard', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pumpPage(tester, platform: platform);
      expect(tester.takeException(), isNull);
      expect(_clear, findsNothing);

      c.read(partyShotCallersProvider.notifier)
        ..toggle('1')
        ..toggle('2');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final Finder count = find.text(testL10n.partyShotCallerMarkedCount(2));
      expect(count, findsOneWidget);
      // Stacked: both do not fit on one line here.
      expect(
        tester.getTopLeft(_clear).dy,
        greaterThanOrEqualTo(tester.getBottomLeft(count).dy),
      );
      expect(tester.getRect(_clear).right, lessThanOrEqualTo(_kSize.width));

      Focus.of(
        tester.element(
          find.descendant(
            of: _clear,
            matching: find.text(testL10n.partyShotCallerClear),
          ),
        ),
      ).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(c.read(partyShotCallersProvider), ShotCallerMarks.none);
      expect(count, findsNothing);
      await releaseTestWidgetTree(tester);
    });
  }

  testWidgets('arrow keys move the level by one step', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pumpPage(tester);
    final Finder slider = find.byType(FluxerSlider);
    expect(tester.widget<FluxerSlider>(slider).disabled, isFalse);
    Focus.of(
      tester.element(
        find.descendant(of: slider, matching: find.byType(LayoutBuilder)).first,
      ),
    ).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyShotCallerOthersPercent)), 35);
    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kPartyShotCallerOthersPercent)), 5);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('the level and the speed are disabled while the switch is off', (
    WidgetTester tester,
  ) async {
    await _pumpPage(tester);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(
      tester.widget<FluxerSlider>(find.byType(FluxerSlider)).disabled,
      isTrue,
    );
    expect(
      tester
          .widget<FluxerRadioGroup<ShotCallerReturn>>(
            find.byType(FluxerRadioGroup<ShotCallerReturn>),
          )
          .items
          .every((FluxerRadioItem<ShotCallerReturn> item) => !item.enabled),
      isTrue,
    );
    await releaseTestWidgetTree(tester);
  });
}
