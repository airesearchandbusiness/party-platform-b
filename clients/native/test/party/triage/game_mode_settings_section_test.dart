import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_settings_section.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import 'support/triage_test_support.dart';

const Size _kDesktopSize = Size(1400, 1200);

Future<ProviderContainer> _pumpPage(WidgetTester tester) async {
  tester.view
    ..physicalSize = _kDesktopSize
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        inputModalityOverride(touch: false),
        // Game mode reads voice state once "in voice" is on.
        voiceSessionProvider.overrideWith(FakeVoiceSession.new),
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

T _value<T>(ProviderContainer c, PartySetting<T> setting) =>
    c.read(partySettingProvider(setting));

void main() {
  // Was "registered on every platform". On a phone the game is in front,
  // so every alert is a push notification and push never reads Game mode:
  // showing the section there promised something it could not do.
  test('the section is registered for desktop only', () {
    expect(partyGamingSettingsRegistry, contains(kGameModeSettingsEntry));
    expect(kGameModeSettingsEntry.id, 'party-game-mode');
    expect(kGameModeSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(
      kGameModeSettingsEntry.isAvailableOn(PartySettingsPlatform.mobile),
      isFalse,
    );
    expect(kGameModeSettingsEntry.settings, <PartySetting<Object?>>[
      kGameModeManual,
      kGameModeLetThrough,
      kGameModeAutoInVoice,
      kGameModeAutoFullScreen,
      kStreamerBreakthrough,
    ]);
  });

  testWidgets('the full-screen row shows on Windows only', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kGameModeSettingsEntry],
    );
    await _pumpPage(tester);
    expect(find.text(testL10n.partyGameModeAutoFullScreenLabel), findsNothing);

    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final ProviderContainer c = await _pumpPage(tester);
    expect(
      find.text(testL10n.partyGameModeAutoFullScreenLabel),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyGameModeAutoFullScreenDescription),
      findsOneWidget,
    );
    expect(_value(c, kGameModeAutoFullScreen), isTrue);
    await tester.tap(find.text(testL10n.partyGameModeAutoFullScreenLabel));
    await tester.pumpAndSettle();
    expect(_value(c, kGameModeAutoFullScreen), isFalse);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('shows the four rows and changes their settings', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kGameModeSettingsEntry],
    );
    final ProviderContainer c = await _pumpPage(tester);

    expect(find.text(testL10n.partyGameModeTitle), findsWidgets);
    expect(find.text(testL10n.partyGameModeSwitchDescription), findsOneWidget);
    expect(find.text(testL10n.partyGameModeLetThroughLabel), findsWidgets);
    expect(
      find.text(testL10n.partyGameModeLetThroughCallsDmsMentions),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyGameModeLetThroughCallsOnly),
      findsOneWidget,
    );
    expect(find.text(testL10n.partyGameModeAutoInVoiceLabel), findsOneWidget);
    expect(
      find.text(testL10n.partyGameModeStreamerBreakthroughLabel),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyGameModeStreamerBreakthroughDescription),
      findsOneWidget,
    );

    await tester.tap(find.text(testL10n.partyGameModeLetThroughCallsOnly));
    await tester.pumpAndSettle();
    expect(_value(c, kGameModeLetThrough), GameModeLetThrough.callsOnly);
    // The switch no longer says that DMs and mentions alert the player.
    expect(find.text(testL10n.partyGameModeSwitchDescription), findsNothing);
    expect(
      find.text(testL10n.partyGameModeSwitchDescriptionCallsOnly),
      findsOneWidget,
    );

    await tester.tap(find.text(testL10n.partyGameModeAutoInVoiceLabel));
    await tester.pumpAndSettle();
    expect(_value(c, kGameModeAutoInVoice), isTrue);
  });

  testWidgets('reset restores the defaults, breakthrough on', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(
      entries: const <PartySettingsEntry>[kGameModeSettingsEntry],
    );
    final ProviderContainer c = await _pumpPage(tester);
    c.read(partySettingProvider(kGameModeManual).notifier).set(true);
    c
        .read(partySettingProvider(kGameModeLetThrough).notifier)
        .set(GameModeLetThrough.callsOnly);
    c.read(partySettingProvider(kGameModeAutoInVoice).notifier).set(true);
    c.read(partySettingProvider(kStreamerBreakthrough).notifier).set(false);
    await tester.pumpAndSettle();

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

    expect(_value(c, kGameModeManual), isFalse);
    expect(_value(c, kGameModeLetThrough), GameModeLetThrough.callsDmsMentions);
    expect(_value(c, kGameModeAutoInVoice), isFalse);
    expect(_value(c, kStreamerBreakthrough), isTrue);
  });

  testWidgets(
    'the main switch shows Game mode on from voice and turns it off',
    (WidgetTester tester) async {
      useExampleGamingSections(
        entries: const <PartySettingsEntry>[kGameModeSettingsEntry],
      );
      final ProviderContainer c = await _pumpPage(tester);
      c.read(partySettingProvider(kGameModeAutoInVoice).notifier).set(true);
      fakeVoice(c).connect('v1');
      await tester.pumpAndSettle();

      final Finder mainSwitch = find.widgetWithText(
        FluxerSettingsSwitchItem,
        testL10n.partyGameModeTitle,
      );
      expect(tester.widget<FluxerSettingsSwitchItem>(mainSwitch).value, isTrue);
      expect(_value(c, kGameModeManual), isFalse);

      await tester.tap(mainSwitch);
      await tester.pumpAndSettle();
      expect(c.read(gameModeStateProvider).active, isFalse);
      expect(c.read(gameModeStateProvider).pausedSources, <GameModeSource>{
        GameModeSource.inVoice,
      });
      expect(
        tester.widget<FluxerSettingsSwitchItem>(mainSwitch).value,
        isFalse,
      );

      // Switching it back on while still in voice resumes voice. It does
      // not turn on the saved manual setting, so leaving voice ends it.
      await tester.tap(mainSwitch);
      await tester.pumpAndSettle();
      expect(c.read(gameModeStateProvider).active, isTrue);
      expect(c.read(gameModeStateProvider).pausedSources, isEmpty);
      expect(_value(c, kGameModeManual), isFalse);

      fakeVoice(c).disconnect();
      await tester.pumpAndSettle();
      expect(c.read(gameModeStateProvider).active, isFalse);
      expect(
        tester.widget<FluxerSettingsSwitchItem>(mainSwitch).value,
        isFalse,
      );
    },
  );
}
