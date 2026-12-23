import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/push_sounds/party_push_sounds_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';
import 'package:fluxer_app/party/spoken_roster/spoken_roster_settings.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import 'support/fake_roster_voice.dart';

class _Sounds extends SoundPreferences {
  @override
  SoundPreferencesState build() => const SoundPreferencesState();

  SoundPreferencesState get shown => state;
  set shown(SoundPreferencesState next) => state = next;
}

class _Page {
  final FakeRosterVoice voice = FakeRosterVoice();
  final FakeTtsService reading = FakeTtsService();
  final _Sounds sounds = _Sounds();
  late ProviderContainer container;

  bool get sampleActive => container.read(rosterSampleActiveProvider);

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(1400, 1400),
    double textScale = 1,
    bool hasVoice = true,
  }) async {
    useExampleGamingSections(
      entries: <PartySettingsEntry>[kSpokenRosterSettingsEntry],
    );
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          rosterVoiceProvider.overrideWithValue(hasVoice ? voice : null),
          fluxerTtsServiceProvider.overrideWith(() => reading),
          soundPreferencesProvider.overrideWith(() => sounds),
          effectiveAppLocaleProvider.overrideWithValue(kTestLocale),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQueryData(
              size: size,
              textScaler: TextScaler.linear(textScale),
              disableAnimations: true,
            ),
            child: const Scaffold(body: PartyGamingSettingsPage()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    container = ProviderScope.containerOf(
      tester.element(find.byType(PartyGamingSettingsPage)),
    );
  }

  void setEnabled() => container
      .read(partySettingProvider(kSpokenRosterEnabled).notifier)
      .set(true);
}

Finder _button(String label) => find.widgetWithText(FluxerButton, label);

final Finder _play = _button(testL10n.accessibilityTtsPlaySampleLabel);
final Finder _silence = _button(testL10n.accessibilityTtsSilenceSampleLabel);

bool _canPress(WidgetTester tester, Finder button) =>
    tester.widget<FluxerButton>(button).onPressed != null;

void main() {
  test('storage names, defaults and range', () {
    expect(kSpokenRosterEnabled.name, 'party_spoken_roster');
    expect(kSpokenRosterEnabled.defaultValue, isFalse);
    expect(kSpokenRosterVolume.name, 'party_spoken_roster_volume');
    expect(kSpokenRosterVolume.defaultValue, 100);
    expect(kSpokenRosterVolume.min, 0);
    expect(kSpokenRosterVolume.max, 100);
  });

  test('registered after the phone sounds, with both settings', () {
    final int phone = partyGamingSettingsRegistry.indexOf(
      kPartyPhonePushSoundsSettingsEntry,
    );
    expect(
      partyGamingSettingsRegistry[phone + 1],
      same(kSpokenRosterSettingsEntry),
    );
    expect(kSpokenRosterSettingsEntry.id, 'party-spoken-roster');
    expect(kSpokenRosterSettingsEntry.settings, <PartySetting<Object?>>[
      kSpokenRosterEnabled,
      kSpokenRosterVolume,
    ]);
  });

  test('offered on Windows, macOS and Android only', () {
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final Set<TargetPlatform> offered = <TargetPlatform>{};
    for (final TargetPlatform platform in TargetPlatform.values) {
      debugDefaultTargetPlatformOverride = platform;
      final bool shown = kSpokenRosterSettingsEntry.isAvailable!();
      if (shown) {
        offered.add(platform);
      }
      final ProviderContainer container = ProviderContainer();
      expect(container.read(rosterVoiceProvider) != null, shown);
      container.dispose();
    }
    expect(offered, <TargetPlatform>{
      TargetPlatform.windows,
      TargetPlatform.macOS,
      TargetPlatform.android,
    });
  });

  testWidgets('the slider works only while the switch is on', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page();
    await page.pump(tester);
    expect(find.text(testL10n.partySpokenRosterTitle), findsWidgets);
    FluxerSlider slider() => tester.widget(find.byType(FluxerSlider));
    expect(slider().disabled, isTrue);
    await tester.tap(find.byType(FluxerSettingsSwitchItem));
    await tester.pumpAndSettle();
    expect(
      page.container.read(partySettingProvider(kSpokenRosterEnabled)),
      isTrue,
    );
    expect(slider().disabled, isFalse);
  });

  testWidgets('the sample plays while off, at the set volume, and stops when '
      'pressed again', (WidgetTester tester) async {
    final _Page page = _Page();
    await page.pump(tester);
    page.container
        .read(partySettingProvider(kSpokenRosterVolume).notifier)
        .set(50);
    await tester.pumpAndSettle();
    await tester.tap(_play);
    await tester.pumpAndSettle();
    expect(page.voice.calls.single, (
      text: 'Ada joined',
      rate: 1.0,
      volume: 0.5,
      language: 'en',
    ));
    expect(page.sampleActive, isTrue);
    await tester.tap(_silence);
    await tester.pumpAndSettle();
    expect(page.voice.stops, 1);
    expect(page.sampleActive, isFalse);
    expect(_play, findsOneWidget);

    await tester.tap(_play);
    await tester.pumpAndSettle();
    page.voice.finish();
    await tester.pumpAndSettle();
    expect(page.sampleActive, isFalse);
    expect(_play, findsOneWidget);
  });

  testWidgets('a message being read goes first', (WidgetTester tester) async {
    final _Page page = _Page();
    await page.pump(tester);
    await tester.tap(_play);
    await tester.pumpAndSettle();
    page.reading.show(isSpeaking: true);
    await tester.pumpAndSettle();
    expect(page.voice.stops, 1);
    expect(page.sampleActive, isFalse);
    expect(_canPress(tester, _play), isFalse);
    page.reading.show(isSpeaking: false);
    await tester.pumpAndSettle();
    expect(_canPress(tester, _play), isTrue);
  });

  testWidgets('no sample at volume 0, and the page says which volume', (
    WidgetTester tester,
  ) async {
    const String master =
        'Nothing to hear: Master volume is 0 in '
        'Notifications.';
    const String own = 'Nothing to hear: Computer voice volume is 0.';
    final _Page page = _Page();
    await page.pump(tester);
    expect(find.textContaining('Nothing to hear'), findsNothing);
    page.sounds.shown = const SoundPreferencesState(masterVolume: 0);
    await tester.pumpAndSettle();
    expect(_canPress(tester, _play), isFalse);
    expect(find.text(master), findsOneWidget);
    expect(find.text(own), findsNothing);

    page.sounds.shown = const SoundPreferencesState();
    page.container
        .read(partySettingProvider(kSpokenRosterVolume).notifier)
        .set(0);
    await tester.pumpAndSettle();
    expect(_canPress(tester, _play), isFalse);
    expect(find.text(master), findsNothing);
    expect(find.text(own), findsOneWidget);
  });

  testWidgets('says that switched-off notification sounds keep it quiet', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final Finder quiet = find.text(
      'Quiet now: "Disable all notification sounds" is on in Notifications.',
    );
    final _Page page = _Page();
    await page.pump(tester);
    page.sounds.shown = const SoundPreferencesState(allSoundsDisabled: true);
    await tester.pumpAndSettle();
    // Off, it is quiet anyway.
    expect(quiet, findsNothing);
    page.setEnabled();
    await tester.pumpAndSettle();
    expect(quiet, findsOneWidget);
    expect(tester.getSemantics(quiet), isSemantics(isLiveRegion: true));
    expect(_canPress(tester, _play), isTrue);
    page.sounds.shown = const SoundPreferencesState();
    await tester.pumpAndSettle();
    expect(quiet, findsNothing);
    semantics.dispose();
  });

  testWidgets('says where the main volume and the speed are set', (
    WidgetTester tester,
  ) async {
    await _Page().pump(tester);
    expect(
      find.text(
        'On top of Master volume in Notifications. The speed is Speech '
        'playback speed in Accessibility.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('a voice that is missing or fails is reported, and announced', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _Page page = _Page();
    await page.pump(tester);
    for (final (RosterVoiceOutcome outcome, String text)
        in <(RosterVoiceOutcome, String)>[
          (
            RosterVoiceOutcome.unavailable,
            testL10n.accessibilityTtsUnsupportedDescription,
          ),
          (
            RosterVoiceOutcome.failed,
            testL10n.accessibilityTtsPlaybackFailedDescription,
          ),
        ]) {
      await tester.tap(_play);
      await tester.pumpAndSettle();
      expect(find.text(text), findsNothing);
      page.voice.finish(outcome);
      await tester.pumpAndSettle();
      expect(find.text(text), findsOneWidget);
      expect(
        tester.getSemantics(find.text(text)),
        isSemantics(isLiveRegion: true),
      );
    }
    semantics.dispose();
  });

  testWidgets('without a voice the sample says so', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page();
    await page.pump(tester, hasVoice: false);
    await tester.tap(_play);
    await tester.pumpAndSettle();
    expect(
      find.text(testL10n.accessibilityTtsUnsupportedDescription),
      findsOneWidget,
    );
  });

  testWidgets('leaving the page stops the sample', (WidgetTester tester) async {
    final FakeRosterVoice voice = FakeRosterVoice();
    final ValueNotifier<bool> open = ValueNotifier<bool>(true);
    addTearDown(open.dispose);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          rosterVoiceProvider.overrideWithValue(voice),
          fluxerTtsServiceProvider.overrideWith(FakeTtsService.new),
          soundPreferencesProvider.overrideWith(_Sounds.new),
          effectiveAppLocaleProvider.overrideWithValue(kTestLocale),
        ],
        child: Scaffold(
          body: ValueListenableBuilder<bool>(
            valueListenable: open,
            builder: (_, bool shown, _) =>
                shown ? const SpokenRosterSample() : const SizedBox.shrink(),
          ),
        ),
      ),
    );
    await tester.tap(_play);
    await tester.pumpAndSettle();
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold)),
    );
    expect(container.read(rosterSampleActiveProvider), isTrue);
    open.value = false;
    await tester.pumpAndSettle();
    expect(voice.stops, 1);
    expect(container.read(rosterSampleActiveProvider), isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Enter and Space press the button', (WidgetTester tester) async {
    final _Page page = _Page();
    await page.pump(tester);
    bool focused() => Focus.of(
      tester.element(find.text(testL10n.accessibilityTtsPlaySampleLabel)),
    ).hasPrimaryFocus;
    for (int i = 0; i < 40 && !focused(); i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(focused(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(page.voice.calls, hasLength(1));
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(page.voice.stops, 1);
  });

  testWidgets('fits 400 pixels at 150% text', (WidgetTester tester) async {
    final _Page page = _Page();
    await page.pump(tester, size: const Size(400, 900), textScale: 1.5);
    page.sounds.shown = const SoundPreferencesState(allSoundsDisabled: true);
    page.setEnabled();
    await tester.pumpAndSettle();
    await tester.ensureVisible(_play);
    await tester.tap(_play);
    await tester.pumpAndSettle();
    page.voice.finish(RosterVoiceOutcome.failed);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(tester.getRect(_play).right, lessThanOrEqualTo(400));
  });

  testWidgets('reset covers the switch and the volume', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page();
    await page.pump(tester);
    page.setEnabled();
    page.container
        .read(partySettingProvider(kSpokenRosterVolume).notifier)
        .set(30);
    await tester.pumpAndSettle();
    final Finder reset = _button(testL10n.partySettingsResetButton);
    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    await tester.tap(_button(testL10n.partySettingsResetConfirmAction));
    await tester.pumpAndSettle();
    expect(
      page.container.read(partySettingProvider(kSpokenRosterEnabled)),
      isFalse,
    );
    expect(page.container.read(partySettingProvider(kSpokenRosterVolume)), 100);
  });
}
