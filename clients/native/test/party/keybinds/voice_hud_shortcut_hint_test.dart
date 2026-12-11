import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../voice_status_chip/support/chip_test_support.dart';

class _HiddenHints extends AppearancePreferences {
  @override
  AppearancePreferencesState build() =>
      super.build().copyWith(hideKeyboardHints: true);
}

Future<void> _pump(
  WidgetTester tester, {
  KeybindPreferencesState keybinds = kVoiceActivity,
  bool hideKeyboardHints = false,
  bool touch = false,
}) async {
  tester.view.physicalSize = const Size(1200, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final ChipTestSession session = ChipTestSession(kChipConnected);
  await tester.pumpWidget(
    chipTestApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        partyKeybindPlatformProvider.overrideWithValue(KeybindPlatform.windows),
        ...chipCallOverrides(session: session, keybinds: keybinds),
        activeSelfVoiceStateProvider.overrideWith((Ref ref) => null),
        screenShareCapabilityProvider.overrideWith(
          (Ref ref) => Future<bool>.value(true),
        ),
        if (hideKeyboardHints)
          appearancePreferencesProvider.overrideWith(_HiddenHints.new),
      ],
      child: touch
          // The shared chip overrides fix a pointer device at the root, so
          // a touch device is set in a nested scope.
          ? ProviderScope(
              overrides: <Override>[inputModalityOverride(touch: true)],
              child: const Center(child: VoiceDesktopControlBar()),
            )
          : const Center(child: VoiceDesktopControlBar()),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
}

Finder _tooltip(String message) => find.byWidgetPredicate(
  (Widget widget) => widget is Tooltip && widget.message == message,
);

Finder _semantics(String label) => find.byWidgetPredicate(
  (Widget widget) => widget is Semantics && widget.properties.label == label,
);

Finder _semanticsContaining(String text) => find.byWidgetPredicate(
  (Widget widget) =>
      widget is Semantics && (widget.properties.label?.contains(text) ?? false),
);

void main() {
  testWidgets('the mute tooltip shows its key; the screen reader label '
      'does not', (WidgetTester tester) async {
    await _pump(tester);

    expect(_tooltip('Mute (Ctrl+Shift+M)'), findsOneWidget);
    expect(_tooltip('Deafen (Ctrl+Shift+D)'), findsOneWidget);
    expect(
      _tooltip('${testL10n.voiceControlStartScreenShare} (Ctrl+Shift+S)'),
      findsOneWidget,
    );
    expect(_semantics(testL10n.voiceControlMute), findsOneWidget);
    expect(_semanticsContaining('Ctrl+Shift'), findsNothing);
    await _unmount(tester);
  });

  testWidgets('Hide keyboard hints removes the keys', (
    WidgetTester tester,
  ) async {
    await _pump(tester, hideKeyboardHints: true);

    expect(_tooltip(testL10n.voiceControlMute), findsOneWidget);
    expect(_tooltip('Mute (Ctrl+Shift+M)'), findsNothing);
    await _unmount(tester);
  });

  testWidgets('Disconnect and Video without a bind show the bare label', (
    WidgetTester tester,
  ) async {
    await _pump(tester);

    expect(_tooltip(testL10n.voiceControlDisconnect), findsOneWidget);
    expect(_tooltip(testL10n.voiceControlVideo), findsOneWidget);
    expect(_semantics(testL10n.voiceControlDisconnect), findsOneWidget);
    expect(_semantics(testL10n.voiceControlVideo), findsOneWidget);
    await _unmount(tester);
  });

  testWidgets('a Disconnect bind shows its key; the screen reader label '
      'stays bare', (WidgetTester tester) async {
    await _pump(
      tester,
      keybinds: KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          CustomKeybindEntry(
            id: 'dc',
            action: keybindActionId(KeybindAction.voiceDisconnect),
            combo: const StoredKeybindCombo(key: 'F8', code: 'F8'),
          ),
        ],
      ),
    );

    expect(_tooltip('${testL10n.voiceControlDisconnect} (F8)'), findsOneWidget);
    expect(_semantics(testL10n.voiceControlDisconnect), findsOneWidget);
    expect(_semanticsContaining('(F8)'), findsNothing);
    await _unmount(tester);
  });

  testWidgets('a touch layout shows the bare label', (
    WidgetTester tester,
  ) async {
    await _pump(tester, touch: true);

    expect(_tooltip(testL10n.voiceControlMute), findsOneWidget);
    expect(_tooltip('Mute (Ctrl+Shift+M)'), findsNothing);
    await _unmount(tester);
  });

  testWidgets('a built-in key another bind took over is not advertised', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      keybinds: KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          CustomKeybindEntry(
            id: 'mute',
            action: keybindActionId(KeybindAction.voiceToggleMute),
            combo: const StoredKeybindCombo(
              key: 'S',
              code: 'KeyS',
              ctrl: true,
              shift: true,
            ),
          ),
        ],
      ),
    );

    expect(
      _tooltip(testL10n.voiceControlStartScreenShare),
      findsOneWidget,
      reason: 'Ctrl+Shift+S now mutes, so screen share shows no key',
    );
    expect(_tooltip('Mute (Ctrl+Shift+S)'), findsOneWidget);
    await _unmount(tester);
  });
}
