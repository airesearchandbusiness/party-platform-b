import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/default_chips.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/row_menus.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_push_to_talk_settings.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';

/// The product name the test app runs with.
final String _kProduct = InstanceRuntimeConfig.defaults.productName;

class _Shortcuts extends GlobalShortcuts {
  _Shortcuts(this._initial);

  final GlobalShortcutsState _initial;

  @override
  GlobalShortcutsState build() => _initial;
}

class _Preferences extends KeybindPreferences {
  _Preferences([this._initial = const KeybindPreferencesState()]);

  final KeybindPreferencesState _initial;

  @override
  KeybindPreferencesState build() => _initial;
}

/// Preferences whose push-to-talk is one custom bind on [combo] (Global by
/// default, as upstream).
KeybindPreferencesState _pushToTalkOn(StoredKeybindCombo combo) =>
    KeybindPreferencesState(
      customKeybinds: <CustomKeybindEntry>[
        CustomKeybindEntry(
          id: 'ptt',
          action: keybindActionId(KeybindAction.voicePushToTalk),
          combo: combo,
        ),
      ],
    );

const GlobalShortcutsState _kRunning = GlobalShortcutsState(
  running: true,
  supported: true,
);
const GlobalShortcutsState _kFailed = GlobalShortcutsState(
  startFailed: true,
  supported: true,
);

/// Runs [body] with Windows as the target platform, restoring it after.
Future<void> _onWindows(Future<void> Function() body) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  try {
    await body();
  } finally {
    debugDefaultTargetPlatformOverride = null;
  }
}

Future<ProviderContainer> _pump(
  WidgetTester tester,
  Widget child, {
  GlobalShortcutsState shortcuts = _kRunning,
  KeybindPreferencesState preferences = const KeybindPreferencesState(),
}) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: false),
        globalShortcutsProvider.overrideWith(() => _Shortcuts(shortcuts)),
        keybindPreferencesProvider.overrideWith(
          () => _Preferences(preferences),
        ),
      ],
      child: Scaffold(body: Center(child: child)),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(tester.element(find.byType(Scaffold)));
}

Finder _icon(IconData icon) => find.byWidgetPredicate(
  (Widget widget) => widget is Icon && widget.icon == icon,
);

void main() {
  group('Global keybind menu item', () {
    test('is not offered where nothing can listen system-wide', () {
      expect(globalInputSupported, isFalse);
      expect(canMakeKeybindGlobal(KeybindAction.voicePushToTalk), isFalse);
    });

    test('is offered on Windows', () async {
      await _onWindows(() async {
        expect(canMakeKeybindGlobal(KeybindAction.voicePushToTalk), isTrue);
      });
    });
  });

  group('globalKeybindStatus', () {
    GlobalKeybindStatus? status({
      bool global = true,
      bool builtInDefault = false,
      bool listenable = true,
      bool enabled = true,
      bool confirmed = false,
      GlobalShortcutsState shortcuts = _kRunning,
    }) => globalKeybindStatus(
      global: global,
      builtInDefault: builtInDefault,
      listenable: listenable,
      enabled: enabled,
      defaultsConfirmed: confirmed,
      shortcuts: shortcuts,
    );

    test('shows nothing off Windows', () {
      expect(status(), isNull);
    });

    test('reads the listener state on Windows', () async {
      await _onWindows(() async {
        expect(status(), GlobalKeybindStatus.worksInGames);
        expect(status(shortcuts: _kFailed), GlobalKeybindStatus.focusedOnly);
        expect(status(listenable: false), GlobalKeybindStatus.focusedOnly);
        expect(
          status(builtInDefault: true),
          GlobalKeybindStatus.askToUseInGames,
        );
        expect(
          status(builtInDefault: true, confirmed: true),
          GlobalKeybindStatus.worksInGames,
        );
        // With the kill switch off, a global bind says it is app-only.
        expect(status(enabled: false), GlobalKeybindStatus.focusedOnly);
        expect(
          status(enabled: false, builtInDefault: true),
          GlobalKeybindStatus.focusedOnly,
        );
        expect(status(enabled: false, global: false), isNull);
        expect(status(global: false), isNull);
        expect(status(shortcuts: const GlobalShortcutsState()), isNull);
      });
    });
  });

  testWidgets('badges pair an icon with text', (WidgetTester tester) async {
    await _onWindows(() async {
      await _pump(
        tester,
        const Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            GlobalKeybindStatusBadge(status: GlobalKeybindStatus.worksInGames),
            GlobalKeybindStatusBadge(status: GlobalKeybindStatus.focusedOnly),
            GlobalKeybindStatusBadge(
              status: GlobalKeybindStatus.askToUseInGames,
            ),
          ],
        ),
      );
      expect(find.text(testL10n.partyGlobalKeysBadgeWorks), findsOneWidget);
      expect(
        find.text(testL10n.partyGlobalKeysBadgeFocusedOnly(_kProduct)),
        findsOneWidget,
      );
      expect(find.text(testL10n.partyGlobalKeysBadgeAsk), findsOneWidget);
      expect(_icon(PhosphorIconsFill.warning), findsOneWidget);
      expect(_icon(PhosphorIconsBold.gameController), findsWidgets);
      await releaseTestWidgetTree(tester);
    });
  });

  testWidgets('the default chord row asks, and asking confirms', (
    WidgetTester tester,
  ) async {
    await _onWindows(() async {
      final ProviderContainer container = await _pump(
        tester,
        const DefaultShortcutChipList(
          chips: <String>['Ctrl', 'Shift', 'M'],
          action: KeybindAction.voiceToggleMute,
        ),
      );
      expect(find.text(testL10n.partyGlobalKeysBadgeAsk), findsOneWidget);

      await tester.tap(find.text(testL10n.partyGlobalKeysBadgeAsk));
      await tester.pumpAndSettle();
      expect(
        find.text(
          testL10n.partyGlobalKeysPromptBoth('Ctrl+Shift+M', 'Ctrl+Shift+D'),
        ),
        findsOneWidget,
      );
      await tester.tap(
        find.widgetWithText(FluxerButton, testL10n.partyGlobalKeysUseInGames),
      );
      await tester.pumpAndSettle();

      expect(
        container.read(partySettingProvider(kPartyGlobalDefaultsConfirmed)),
        isTrue,
      );
      expect(find.text(testL10n.partyGlobalKeysBadgeAsk), findsNothing);
      expect(find.text(testL10n.partyGlobalKeysBadgeWorks), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });
  });

  testWidgets('chips without an action show no badge', (
    WidgetTester tester,
  ) async {
    await _onWindows(() async {
      await _pump(tester, const DefaultShortcutChipList(chips: <String>['K']));
      expect(find.byType(GlobalKeybindStatusBadge), findsNothing);
      await releaseTestWidgetTree(tester);
    });
  });

  testWidgets('push-to-talk settings show a failed start', (
    WidgetTester tester,
  ) async {
    final String line = testL10n.partyGlobalKeysStartFailed(_kProduct);
    await _onWindows(() async {
      await _pump(
        tester,
        const SingleChildScrollView(child: VoicePushToTalkSettings()),
        shortcuts: _kFailed,
      );
      expect(find.text(line), findsOneWidget);
      expect(_icon(PhosphorIconsFill.warning), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });
  });

  testWidgets('push-to-talk settings stay quiet while the listener runs', (
    WidgetTester tester,
  ) async {
    await _onWindows(() async {
      await _pump(
        tester,
        const SingleChildScrollView(child: VoicePushToTalkSettings()),
      );
      expect(
        find.text(testL10n.partyGlobalKeysStartFailed(_kProduct)),
        findsNothing,
      );
      await releaseTestWidgetTree(tester);
    });
  });

  group('push-to-talk description', () {
    Future<void> pumpWith(WidgetTester tester, StoredKeybindCombo combo) =>
        _pump(
          tester,
          const SingleChildScrollView(child: VoicePushToTalkSettings()),
          preferences: _pushToTalkOn(combo),
        );

    testWidgets('says global for a Global key the listener reports', (
      WidgetTester tester,
    ) async {
      await _onWindows(() async {
        await pumpWith(
          tester,
          const StoredKeybindCombo(key: 'F13', code: 'F13'),
        );
        expect(
          find.text(testL10n.audioAndVideoPushToTalkGlobalDescription),
          findsOneWidget,
        );
        await releaseTestWidgetTree(tester);
      });
    });

    testWidgets('says focused-only for a Global mouse button', (
      WidgetTester tester,
    ) async {
      await _onWindows(() async {
        await pumpWith(tester, const StoredKeybindCombo(mouseButton: 4));
        expect(
          find.text(testL10n.audioAndVideoPushToTalkDescription),
          findsOneWidget,
        );
        expect(
          find.text(testL10n.audioAndVideoPushToTalkGlobalDescription),
          findsNothing,
        );
        await releaseTestWidgetTree(tester);
      });
    });
  });

  testWidgets('with the kill switch off, a Global bind says app-only', (
    WidgetTester tester,
  ) async {
    await _onWindows(() async {
      final KeybindPreferencesState preferences = _pushToTalkOn(
        const StoredKeybindCombo(key: 'F13', code: 'F13'),
      );
      final ProviderContainer container = await _pump(
        tester,
        CustomKeybindGlobalStatus(entry: preferences.customKeybinds.single),
        preferences: preferences,
      );
      expect(find.text(testL10n.partyGlobalKeysBadgeWorks), findsOneWidget);

      container
          .read(partySettingProvider(kPartyGlobalVoiceKeys).notifier)
          .set(false);
      await tester.pump();
      expect(find.text(testL10n.partyGlobalKeysBadgeWorks), findsNothing);
      expect(
        find.text(testL10n.partyGlobalKeysBadgeFocusedOnly(_kProduct)),
        findsOneWidget,
      );
      await releaseTestWidgetTree(tester);
    });
  });

  testWidgets('the default row tick follows consent and asks when tapped', (
    WidgetTester tester,
  ) async {
    await _onWindows(() async {
      final DefaultKeybind mute = buildDefaultKeybinds().firstWhere(
        (DefaultKeybind e) => e.action == KeybindAction.voiceToggleMute,
      );
      final ProviderContainer container = await _pump(
        tester,
        Consumer(
          builder: (BuildContext context, WidgetRef ref, _) =>
              FluxerButton.primary(
                label: 'menu',
                onPressed: () => unawaited(
                  showDefaultShortcutRowMenu(
                    context,
                    ref,
                    position: const Offset(100, 100),
                    entries: <DefaultKeybind>[mute],
                  ),
                ),
              ),
        ),
      );
      // The menu shows as a popup or a sheet depending on the layout.
      bool tick() => tester
          .widgetList<Widget>(
            find.byWidgetPredicate(
              (Widget w) =>
                  (w is FluxerMenuCheckboxItem &&
                      w.label == testL10n.keybindsGlobalKeybind) ||
                  (w is FluxerBottomSheetCheckboxItem &&
                      w.label == testL10n.keybindsGlobalKeybind),
            ),
          )
          .map(
            (Widget w) => w is FluxerMenuCheckboxItem
                ? w.isChecked
                : (w as FluxerBottomSheetCheckboxItem).isChecked,
          )
          .single;

      await tester.tap(find.text('menu'));
      await tester.pumpAndSettle();
      expect(tick(), isFalse);

      await tester.tap(find.text(testL10n.keybindsGlobalKeybind));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(FluxerButton, testL10n.partyGlobalKeysUseInGames),
      );
      await tester.pumpAndSettle();
      expect(
        container.read(partySettingProvider(kPartyGlobalDefaultsConfirmed)),
        isTrue,
      );
      // Consent only: the built-in chord was not turned into a custom bind.
      expect(
        container.read(keybindPreferencesProvider).customKeybinds,
        isEmpty,
      );

      await tester.tap(find.text('menu'));
      await tester.pumpAndSettle();
      expect(tick(), isTrue);
      await releaseTestWidgetTree(tester);
    });
  });

  testWidgets('the Gaming section renders and resets', (
    WidgetTester tester,
  ) async {
    useExampleGamingSections(entries: const [kGlobalVoiceKeysSettingsEntry]);
    await _onWindows(() async {
      tester.view
        ..physicalSize = const Size(1400, 900)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            inputModalityOverride(touch: false),
            globalShortcutsProvider.overrideWith(() => _Shortcuts(_kRunning)),
          ],
          child: Builder(
            builder: (BuildContext context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(size: const Size(1400, 900)),
              child: const Scaffold(body: PartyGamingSettingsPage()),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final ProviderContainer container = ProviderScope.containerOf(
        tester.element(find.byType(PartyGamingSettingsPage)),
      );

      expect(
        find.text(testL10n.partyGlobalVoiceKeysSectionTitle),
        findsOneWidget,
      );
      expect(find.text(testL10n.partyGlobalVoiceKeysLabel), findsOneWidget);
      expect(
        find.text(testL10n.partyGlobalVoiceKeysDescription(_kProduct)),
        findsOneWidget,
      );
      expect(find.text(testL10n.partyGlobalDefaultKeysLabel), findsOneWidget);

      // A game running as administrator shows its line in the section.
      final String blocked = elevatedKeysNoticeText(
        testL10n,
        productName: _kProduct,
        programName: 'game.exe',
      );
      expect(find.text(blocked), findsNothing);
      container
          .read(elevatedKeysBlockProvider.notifier)
          .set(const ElevatedKeysBlock(pid: 1, programName: 'game.exe'));
      await tester.pump();
      expect(find.text(blocked), findsOneWidget);
      container.read(elevatedKeysBlockProvider.notifier).set(null);

      container
          .read(partySettingProvider(kPartyGlobalVoiceKeys).notifier)
          .set(false);
      container
          .read(partySettingProvider(kPartyGlobalDefaultsConfirmed).notifier)
          .set(true);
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

      expect(
        container.read(partySettingProvider(kPartyGlobalVoiceKeys)),
        isTrue,
      );
      expect(
        container.read(partySettingProvider(kPartyGlobalDefaultsConfirmed)),
        isFalse,
      );
      await releaseTestWidgetTree(tester);
    });
  });

  test('the Gaming section is offered on Windows only', () async {
    expect(kGlobalVoiceKeysSettingsEntry.isAvailable!(), isFalse);
    await _onWindows(() async {
      expect(kGlobalVoiceKeysSettingsEntry.isAvailable!(), isTrue);
    });
  });
}
