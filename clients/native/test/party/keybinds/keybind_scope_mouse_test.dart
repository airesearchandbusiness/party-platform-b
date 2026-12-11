import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../support/recording_fluxer_sfx.dart';

// Party, Windows: KeybindScope treats a Global mouse push-to-talk as global
// only while the mouse listener is confirmed (fail closed), and re-routes
// when that changes.

final TargetPlatformVariant _windows = TargetPlatformVariant.only(
  TargetPlatform.windows,
);

const VoiceSessionState _inVoice = VoiceSessionState(
  isConnected: true,
  channelId: 'voice',
  activeConnectionId: 'connection',
);

/// The keyboard listener runs and Windows confirmed the mouse buttons.
const GlobalShortcutsState _mouseOk = GlobalShortcutsState(
  running: true,
  supported: true,
  mouseOptIn: true,
  mouseConfirmed: true,
);

/// The keyboard listener runs but the mouse listener was refused.
const GlobalShortcutsState _mouseFailed = GlobalShortcutsState(
  running: true,
  supported: true,
  mouseOptIn: true,
  mouseButtonsFailed: true,
);

class _Preferences extends KeybindPreferences {
  @override
  KeybindPreferencesState build() => KeybindPreferencesState(
    transmitMode: VoiceTransmitMode.pushToTalk,
    customKeybinds: <CustomKeybindEntry>[
      // Push-to-talk on the forward side button ("Mouse 5"), Global.
      CustomKeybindEntry(
        id: 'ptt-mouse',
        action: keybindActionId(KeybindAction.voicePushToTalk),
        combo: const StoredKeybindCombo(mouseButton: 4, global: true),
      ),
      // And on V, in the window only. A push-to-talk combo is Global unless
      // it says otherwise (isGlobalCustomKeybind), and while the listener
      // runs the window leaves a Global hold to it.
      CustomKeybindEntry(
        id: 'ptt-key',
        action: keybindActionId(KeybindAction.voicePushToTalk),
        combo: const StoredKeybindCombo(key: 'v', code: 'KeyV', global: false),
      ),
    ],
  );
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => _inVoice;
}

class _GlobalShortcuts extends GlobalShortcuts {
  _GlobalShortcuts(this._initial);

  final GlobalShortcutsState _initial;
  GlobalShortcutListener? listener;

  @override
  GlobalShortcutsState build() => _initial;

  @override
  void attach(GlobalShortcutListener listener) => this.listener = listener;

  @override
  void detach(GlobalShortcutListener listener) {
    if (this.listener == listener) {
      this.listener = null;
    }
  }

  // ignore: use_setters_to_change_properties -- test control, not a property.
  void seed(GlobalShortcutsState next) => state = next;
}

class _RecordingRegistry extends KeybindHandlerRegistry {
  final List<KeybindAction> invoked = <KeybindAction>[];

  @override
  Future<bool> invoke(KeybindAction action) {
    invoked.add(action);
    return super.invoke(action);
  }
}

class _Rig {
  _Rig(this.tester, this.registry);

  final WidgetTester tester;
  final _RecordingRegistry registry;

  ProviderContainer get container =>
      ProviderScope.containerOf(tester.element(find.byType(KeybindScope)));

  bool get pttHeld => container.read(voiceTransmitHoldProvider).pushToTalkHeld;

  _GlobalShortcuts get globals =>
      container.read(globalShortcutsProvider.notifier) as _GlobalShortcuts;

  Future<void> settle() => tester.pump(const Duration(milliseconds: 100));

  /// Presses the forward side button over the window.
  Future<TestGesture> pressMouse() async {
    final TestGesture gesture = await tester.startGesture(
      tester.getCenter(find.byType(KeybindScope)),
      kind: PointerDeviceKind.mouse,
      buttons: kForwardMouseButton,
    );
    await tester.pump();
    return gesture;
  }

  Future<void> setShortcuts(GlobalShortcutsState next) async {
    globals.seed(next);
    await tester.pump();
  }
}

Future<_Rig> _pump(
  WidgetTester tester, {
  required GlobalShortcutsState shortcuts,
}) async {
  final _RecordingRegistry registry = _RecordingRegistry();
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        keybindPreferencesProvider.overrideWith(_Preferences.new),
        voiceSessionProvider.overrideWith(_Session.new),
        globalShortcutsProvider.overrideWith(() => _GlobalShortcuts(shortcuts)),
        keybindHandlerRegistryProvider.overrideWithValue(registry),
        activeSelfVoiceStateProvider.overrideWithValue(null),
        fluxerSfxProvider.overrideWithValue(RecordingFluxerSfx()),
      ],
      child: const KeybindScope(child: Material(child: SizedBox.expand())),
    ),
  );
  await tester.pump();
  return _Rig(tester, registry);
}

Future<void> _tearDown(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  testWidgets('with the mouse listener confirmed, the window leaves the '
      'side button to the listener', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester, shortcuts: _mouseOk);

    final TestGesture gesture = await rig.pressMouse();
    expect(rig.registry.invoked, isEmpty, reason: 'no double press');
    expect(rig.pttHeld, isFalse);
    await gesture.up();

    rig.globals.listener!(
      const GlobalShortcutTransition(
        sourceId: 'ptt-mouse',
        action: KeybindAction.voicePushToTalk,
        phase: GlobalShortcutPhase.press,
      ),
    );
    await tester.pump();
    expect(rig.pttHeld, isTrue, reason: 'the listener press still works');
    rig.globals.listener!(
      const GlobalShortcutTransition(
        sourceId: 'ptt-mouse',
        action: KeybindAction.voicePushToTalk,
        phase: GlobalShortcutPhase.release,
      ),
    );
    await rig.settle();
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('with the mouse listener refused, the side button works in '
      'the window', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester, shortcuts: _mouseFailed);

    final TestGesture gesture = await rig.pressMouse();
    expect(rig.registry.invoked, <KeybindAction>[
      KeybindAction.voicePushToTalk,
    ]);
    expect(rig.pttHeld, isTrue);

    await gesture.up();
    await rig.settle();
    expect(rig.pttHeld, isFalse);
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('when the listener is confirmed mid-hold, the window mouse '
      'hold is released and later presses go to the listener', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, shortcuts: _mouseFailed);

    final TestGesture gesture = await rig.pressMouse();
    expect(rig.pttHeld, isTrue);

    await rig.setShortcuts(_mouseOk);
    await rig.settle();
    expect(rig.pttHeld, isFalse, reason: 'its button-up would not match');
    await gesture.up();
    await tester.pump();

    rig.registry.invoked.clear();
    final TestGesture again = await rig.pressMouse();
    expect(rig.registry.invoked, isEmpty, reason: 're-routed to the listener');
    expect(rig.pttHeld, isFalse);
    await again.up();
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('a keyboard hold survives the mouse listener changing state', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, shortcuts: _mouseFailed);

    await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();
    expect(rig.pttHeld, isTrue);

    await rig.setShortcuts(_mouseOk);
    await rig.settle();
    expect(rig.pttHeld, isTrue, reason: 'the keyboard transmission goes on');

    await tester.sendKeyUpEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await rig.settle();
    expect(rig.pttHeld, isFalse);
    await _tearDown(tester);
  }, variant: _windows);
}
