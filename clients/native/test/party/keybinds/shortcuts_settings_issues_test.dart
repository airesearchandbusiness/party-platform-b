import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/presentation/keyboard_shortcuts_cheatsheet_modal.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_shortcuts.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/test_l10n.dart';

class _Keybinds extends KeybindPreferences {
  _Keybinds(this._initial);

  final KeybindPreferencesState _initial;

  @override
  KeybindPreferencesState build() => _initial;

  @override
  Future<void> updateCustomKeybind(CustomKeybindEntry entry) async {
    state = state.copyWith(customKeybinds: <CustomKeybindEntry>[entry]);
  }
}

CustomKeybindEntry _custom(
  String id,
  KeybindAction action,
  StoredKeybindCombo combo,
) => CustomKeybindEntry(id: id, action: keybindActionId(action), combo: combo);

const StoredKeybindCombo _ctrlAltJ = StoredKeybindCombo(
  key: 'j',
  code: 'KeyJ',
  ctrl: true,
  alt: true,
);

/// The cheat sheet's key chips overflow with the test font (every glyph is
/// a full square), an upstream layout limit unrelated to these rows.
void _ignoreChipOverflows() {
  final FlutterExceptionHandler? previous = FlutterError.onError;
  FlutterError.onError = (FlutterErrorDetails details) {
    if (details.exception.toString().contains('RenderFlex overflowed')) {
      return;
    }
    previous?.call(details);
  };
  addTearDown(() => FlutterError.onError = previous);
}

Future<void> _pump(
  WidgetTester tester, {
  required KeybindPreferencesState keybinds,
  KeybindPlatform platform = KeybindPlatform.windows,
  bool globalInputAvailable = true,
  bool touch = false,
}) async {
  tester.view.physicalSize = const Size(1000, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        keybindPreferencesProvider.overrideWith(() => _Keybinds(keybinds)),
        partyKeybindPlatformProvider.overrideWithValue(platform),
        partyGlobalInputAvailableProvider.overrideWithValue(
          globalInputAvailable,
        ),
        inputModalityOverride(touch: touch),
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: const Scaffold(body: UserShortcuts()),
      ),
    ),
  );
  await tester.pump();
}

final String _steamWarning = testL10n.partyKeybindIssueOtherAppAlso(
  testL10n.partyKeyOwnerSteamOverlay,
);

final KeybindPreferencesState _pttOnShiftTab = KeybindPreferencesState(
  customKeybinds: <CustomKeybindEntry>[
    _custom(
      'ptt',
      KeybindAction.voicePushToTalk,
      const StoredKeybindCombo(key: 'Tab', code: 'Tab', shift: true),
    ),
  ],
);

void main() {
  testWidgets('a global push-to-talk on Shift+Tab on Windows names the '
      'Steam overlay', (WidgetTester tester) async {
    await _pump(tester, keybinds: _pttOnShiftTab);
    expect(_steamWarning, startsWith('Steam overlay uses this key by default'));
    expect(find.text(_steamWarning), findsOneWidget);
  });

  testWidgets('on Linux there is no overlay warning', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      keybinds: _pttOnShiftTab,
      platform: KeybindPlatform.linux,
      globalInputAvailable: false,
    );
    expect(find.text(_steamWarning), findsNothing);
  });

  testWidgets('a custom Mute on Ctrl+Shift+S warns on both rows', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      keybinds: KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          _custom(
            'm',
            KeybindAction.voiceToggleMute,
            const StoredKeybindCombo(
              key: 'S',
              code: 'KeyS',
              ctrl: true,
              shift: true,
            ),
          ),
        ],
      ),
    );
    expect(find.text('Conflicts with Screen share'), findsOneWidget);
    expect(find.text('Conflicts with Mute'), findsOneWidget);
  });

  testWidgets("two customs on the same keys keep today's text", (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      keybinds: KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          _custom('a', KeybindAction.voiceToggleMute, _ctrlAltJ),
          _custom('b', KeybindAction.voiceToggleDeafen, _ctrlAltJ),
        ],
      ),
    );
    expect(find.text(testL10n.keybindsConflictsWith('Deafen')), findsOneWidget);
    expect(find.text(testL10n.keybindsConflictsWith('Mute')), findsOneWidget);
  });

  for (final (KeybindAction action, bool refused) in <(KeybindAction, bool)>[
    (KeybindAction.partyQuickMessage1, true),
    (KeybindAction.partyReadyCheck, true),
    (KeybindAction.voiceToggleMute, false),
  ]) {
    testWidgets('a key recorded with AltGr for ${action.name} is '
        '${refused ? 'refused' : 'kept'}', (WidgetTester tester) async {
      await _pump(
        tester,
        keybinds: KeybindPreferencesState(
          customKeybinds: <CustomKeybindEntry>[
            _custom('k', action, const StoredKeybindCombo()),
          ],
        ),
      );
      await tester.tap(find.byType(KeybindRecorder));
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altRight);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.keyQ, character: '@');
      await tester.sendKeyUpEvent(LogicalKeyboardKey.keyQ);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altRight);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      final ProviderContainer container = ProviderScope.containerOf(
        tester.element(find.byType(UserShortcuts)),
      );
      expect(
        container
            .read(keybindPreferencesProvider)
            .customKeybinds
            .single
            .combo
            .hasTriggerInput,
        !refused,
      );
      expect(
        find.text(testL10n.partyQuickMessageKeyRefused),
        refused ? findsOneWidget : findsNothing,
      );
      // The page looks up the server once; let that finish.
      await tester.pump(const Duration(seconds: 5));
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  }

  group('cheat sheet hint', () {
    final String hint = testL10n.partyShortcutsCheatsheetHint('Ctrl+/');

    testWidgets('names Ctrl+/ and opens the overview', (
      WidgetTester tester,
    ) async {
      await _pump(tester, keybinds: const KeybindPreferencesState());
      _ignoreChipOverflows();
      expect(find.text(hint), findsOneWidget);
      expect(find.byType(KeyboardShortcutsCheatsheetBody), findsNothing);

      await tester.tap(find.text(testL10n.partyShortcutsCheatsheetOpen));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(KeyboardShortcutsCheatsheetBody), findsOneWidget);
      KeyboardShortcutsCheatsheetModal.closeIfOpen();
      await tester.pump(const Duration(milliseconds: 500));
    });

    testWidgets('hidden when the overview key is turned off', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        keybinds: KeybindPreferencesState(
          customKeybinds: <CustomKeybindEntry>[
            CustomKeybindEntry(
              id: 'off',
              action: keybindActionId(
                KeybindAction.systemToggleShortcutsOverlay,
              ),
              combo: const StoredKeybindCombo(enabled: false),
            ),
          ],
        ),
      );
      expect(find.text(hint), findsNothing);
      expect(find.text(testL10n.partyShortcutsCheatsheetOpen), findsNothing);
    });

    testWidgets('hidden on a touch layout', (WidgetTester tester) async {
      await _pump(
        tester,
        keybinds: const KeybindPreferencesState(),
        touch: true,
      );
      expect(find.text(hint), findsNothing);
      expect(find.text(testL10n.partyShortcutsCheatsheetOpen), findsNothing);
    });
  });
}
