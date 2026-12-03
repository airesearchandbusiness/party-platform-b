import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_priority_speaker_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_transmit/ptt_cue_controller.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../support/recording_fluxer_sfx.dart';

final TargetPlatformVariant _windows = TargetPlatformVariant.only(
  TargetPlatform.windows,
);

const VoiceSessionState _inVoice = VoiceSessionState(
  isConnected: true,
  channelId: 'voice',
  activeConnectionId: 'connection',
);

class _Preferences extends KeybindPreferences {
  _Preferences({required this.pushToTalk});

  final bool pushToTalk;

  @override
  KeybindPreferencesState build() => KeybindPreferencesState(
    transmitMode: pushToTalk
        ? VoiceTransmitMode.pushToTalk
        : VoiceTransmitMode.voiceActivity,
    customKeybinds: <CustomKeybindEntry>[
      CustomKeybindEntry(
        id: 'ptt',
        action: keybindActionId(KeybindAction.voicePushToTalk),
        combo: const StoredKeybindCombo(key: 'v', code: 'KeyV'),
      ),
    ],
  );
}

class _Session extends VoiceSession {
  _Session({required this.initial});

  final VoiceSessionState initial;
  int muteToggles = 0;

  @override
  VoiceSessionState build() => initial;

  // ignore: use_setters_to_change_properties -- test control, not a property.
  void seed(VoiceSessionState next) => state = next;

  @override
  Future<void> toggleSelfMute() async => muteToggles++;
}

class _Modality extends InputModalityNotifier {
  @override
  bool build() => false;

  // ignore: use_setters_to_change_properties -- test control, not a property.
  void setTouch({required bool touch}) => state = touch;
}

class _GlobalShortcuts extends GlobalShortcuts {
  GlobalShortcutListener? listener;
  final Set<KeybindAction> _held = <KeybindAction>{};

  @override
  GlobalShortcutsState build() => const GlobalShortcutsState();

  @override
  void attach(GlobalShortcutListener listener) => this.listener = listener;

  /// Sends a hook press and remembers it, as the matcher would.
  void press(KeybindAction action) {
    _held.add(action);
    listener!(
      GlobalShortcutTransition(
        sourceId: 'test',
        action: action,
        phase: GlobalShortcutPhase.press,
      ),
    );
  }

  /// Like the real detach: releases every held shortcut to the listener.
  @override
  void detach(GlobalShortcutListener listener) {
    if (this.listener != listener) {
      return;
    }
    final List<KeybindAction> held = _held.toList();
    _held.clear();
    this.listener = null;
    for (final KeybindAction action in held) {
      listener(
        GlobalShortcutTransition(
          sourceId: 'test',
          action: action,
          phase: GlobalShortcutPhase.release,
        ),
      );
    }
  }
}

class _RecordingRegistry extends KeybindHandlerRegistry {
  final List<KeybindAction> invoked = <KeybindAction>[];

  /// When set, invoke runs the handler and then waits for this, so a test
  /// can dispose the scope while a press is in flight.
  Completer<void>? afterHandler;

  @override
  Future<bool> invoke(KeybindAction action) async {
    invoked.add(action);
    final bool handled = await super.invoke(action);
    final Completer<void>? gate = afterHandler;
    if (gate != null) {
      await gate.future;
    }
    return handled;
  }
}

class _Rig {
  _Rig(this.tester, this.sfx, this.registry, this.textFocus);

  final WidgetTester tester;
  final RecordingFluxerSfx sfx;
  final _RecordingRegistry registry;
  final FocusNode textFocus;

  ProviderContainer get container =>
      ProviderScope.containerOf(tester.element(find.byType(KeybindScope)));

  bool get pttHeld => container.read(voiceTransmitHoldProvider).pushToTalkHeld;

  _Session get session =>
      container.read(voiceSessionProvider.notifier) as _Session;

  _GlobalShortcuts get globals =>
      container.read(globalShortcutsProvider.notifier) as _GlobalShortcuts;

  _Modality get modality =>
      container.read(inputModalityProvider.notifier) as _Modality;

  /// Lets the push-to-talk release delay run out.
  Future<void> settle() => tester.pump(const Duration(milliseconds: 100));
}

Future<_Rig> _pump(
  WidgetTester tester, {
  bool pushToTalk = true,
  VoiceSessionState session = _inVoice,
  bool withRecorder = false,
  ValueListenable<bool>? scopeShown,
}) async {
  final RecordingFluxerSfx sfx = RecordingFluxerSfx();
  final _RecordingRegistry registry = _RecordingRegistry();
  final FocusNode textFocus = FocusNode();
  addTearDown(textFocus.dispose);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        keybindPreferencesProvider.overrideWith(
          () => _Preferences(pushToTalk: pushToTalk),
        ),
        voiceSessionProvider.overrideWith(() => _Session(initial: session)),
        inputModalityProvider.overrideWith(_Modality.new),
        globalShortcutsProvider.overrideWith(_GlobalShortcuts.new),
        keybindHandlerRegistryProvider.overrideWithValue(registry),
        activeSelfVoiceStateProvider.overrideWithValue(null),
        fluxerSfxProvider.overrideWithValue(sfx),
      ],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? child) {
          ref.watch(partyPttCueControllerProvider);
          return child!;
        },
        child: ValueListenableBuilder<bool>(
          valueListenable: scopeShown ?? ValueNotifier<bool>(true),
          builder: (BuildContext context, bool shown, Widget? child) =>
              shown ? KeybindScope(child: child!) : const SizedBox.shrink(),
          child: Material(
            child: Column(
              children: <Widget>[
                TextField(focusNode: textFocus),
                if (withRecorder)
                  KeybindRecorder(
                    combo: const StoredKeybindCombo(),
                    onChanged: (_) {},
                  ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return _Rig(tester, sfx, registry, textFocus);
}

Future<void> _tearDown(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  testWidgets('typing v in a text field types it and holds push-to-talk '
      'without a cue', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester);
    rig.textFocus.requestFocus();
    await tester.pump();

    final bool handled = await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();

    expect(handled, isFalse, reason: 'the letter reaches the text field');
    expect(rig.pttHeld, isTrue);

    await tester.sendKeyUpEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await rig.settle();
    expect(rig.pttHeld, isFalse);
    expect(rig.sfx.oneShots, isEmpty);
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('outside a text field the key is consumed and cues', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);

    final bool handled = await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();
    expect(handled, isTrue);
    expect(rig.pttHeld, isTrue);

    await tester.sendKeyUpEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await rig.settle();
    expect(rig.pttHeld, isFalse);
    expect(rig.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.pttActive,
      FluxerSfxClip.pttInactive,
    ]);
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('a key-up while the recorder records still releases', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, withRecorder: true);
    await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();
    expect(rig.pttHeld, isTrue);

    await tester.tap(
      find.byType(KeybindRecorder),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    expect(KeybindRecorder.isRecording, isTrue);

    await tester.sendKeyUpEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await rig.settle();
    expect(rig.pttHeld, isFalse);
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('a key-up after a touch event on a desktop releases', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();
    expect(rig.pttHeld, isTrue);

    rig.modality.setTouch(touch: true);
    await tester.pump();
    expect(
      rig.container.read(voicePushToTalkActiveProvider),
      isTrue,
      reason: 'a touch on a desktop does not leave push-to-talk',
    );

    await tester.sendKeyUpEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await rig.settle();
    expect(rig.pttHeld, isFalse);
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('the watchdog releases a hold whose key-up was lost', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();
    expect(rig.pttHeld, isTrue);

    // The key-up never arrives, but the keyboard no longer reports the key.
    HardwareKeyboard.instance.clearState();
    await tester.pump(const Duration(milliseconds: 1100));
    await rig.settle();
    expect(rig.pttHeld, isFalse);
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('leaving voice drops a held push-to-talk key', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();
    expect(rig.pttHeld, isTrue);

    rig.session.seed(const VoiceSessionState());
    await tester.pump();
    expect(rig.pttHeld, isFalse);

    await tester.sendKeyUpEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await _tearDown(tester);
  }, variant: _windows);

  testWidgets('a hold that lands after the scope is disposed is dropped', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> shown = ValueNotifier<bool>(true);
    addTearDown(shown.dispose);
    final _Rig rig = await _pump(tester, scopeShown: shown);
    final ProviderContainer container = rig.container;
    final Completer<void> gate = Completer<void>();
    rig.registry.afterHandler = gate;

    await tester.sendKeyDownEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    await tester.pump();
    expect(container.read(voiceTransmitHoldProvider).pushToTalkHeld, isTrue);

    shown.value = false;
    await tester.pump();
    gate.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      container.read(voiceTransmitHoldProvider).pushToTalkHeld,
      isFalse,
      reason: 'the late hold fails closed',
    );
    await tester.sendKeyUpEvent(
      LogicalKeyboardKey.keyV,
      physicalKey: PhysicalKeyboardKey.keyV,
    );
    // A leaked watchdog timer would fail the test as a pending timer.
    await _tearDown(tester);
  }, variant: _windows);

  group('global shortcuts', () {
    testWidgets('a push-to-talk press while a text field has focus holds '
        'without a cue', (WidgetTester tester) async {
      final _Rig rig = await _pump(tester);
      // The window is in front, so the hooked letter also typed.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      rig.textFocus.requestFocus();
      await tester.pump();

      rig.globals.listener!(
        const GlobalShortcutTransition(
          sourceId: 'test',
          action: KeybindAction.voicePushToTalk,
          phase: GlobalShortcutPhase.press,
        ),
      );
      await tester.pump();
      expect(rig.pttHeld, isTrue);

      rig.globals.listener!(
        const GlobalShortcutTransition(
          sourceId: 'test',
          action: KeybindAction.voicePushToTalk,
          phase: GlobalShortcutPhase.release,
        ),
      );
      await rig.settle();
      expect(rig.pttHeld, isFalse);
      expect(rig.sfx.oneShots, isEmpty);
      await _tearDown(tester);
    }, variant: _windows);

    testWidgets('a push-to-talk press with no text field focused cues', (
      WidgetTester tester,
    ) async {
      final _Rig rig = await _pump(tester);

      rig.globals.listener!(
        const GlobalShortcutTransition(
          sourceId: 'test',
          action: KeybindAction.voicePushToTalk,
          phase: GlobalShortcutPhase.press,
        ),
      );
      await tester.pump();
      expect(rig.pttHeld, isTrue);
      expect(rig.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.pttActive]);

      rig.globals.listener!(
        const GlobalShortcutTransition(
          sourceId: 'test',
          action: KeybindAction.voicePushToTalk,
          phase: GlobalShortcutPhase.release,
        ),
      );
      await rig.settle();
      await _tearDown(tester);
    }, variant: _windows);

    testWidgets('unmounting the scope during a global push-to-talk hold '
        'releases it and detaches', (WidgetTester tester) async {
      final ValueNotifier<bool> shown = ValueNotifier<bool>(true);
      addTearDown(shown.dispose);
      final _Rig rig = await _pump(tester, scopeShown: shown);
      final ProviderContainer container = rig.container;
      final _GlobalShortcuts globals = rig.globals
        ..press(KeybindAction.voicePushToTalk);
      await tester.pump();
      expect(rig.pttHeld, isTrue);

      // The shell unmounts (a reconnect redirect) while the key is held.
      shown.value = false;
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        container.read(voiceTransmitHoldProvider).pushToTalkHeld,
        isFalse,
        reason: 'the hold must not outlive the scope (open mic)',
      );
      expect(globals.listener, isNull, reason: 'the hook listener detached');
      await _tearDown(tester);
    }, variant: _windows);

    testWidgets('unmounting the scope during a global priority hold drops '
        'priority speaker', (WidgetTester tester) async {
      final ValueNotifier<bool> shown = ValueNotifier<bool>(true);
      addTearDown(shown.dispose);
      final _Rig rig = await _pump(
        tester,
        pushToTalk: false,
        scopeShown: shown,
      );
      final ProviderContainer container = rig.container;

      rig.globals.press(KeybindAction.voicePriorityVad);
      await tester.pump();
      expect(container.read(voicePrioritySpeakerProvider), isTrue);

      shown.value = false;
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(container.read(voicePrioritySpeakerProvider), isFalse);
      await _tearDown(tester);
    }, variant: _windows);

    testWidgets('unmounting the scope during a global push-to-mute hold '
        'unmutes', (WidgetTester tester) async {
      final ValueNotifier<bool> shown = ValueNotifier<bool>(true);
      addTearDown(shown.dispose);
      final _Rig rig = await _pump(tester, scopeShown: shown);
      final ProviderContainer container = rig.container;

      rig.globals.press(KeybindAction.voicePushToMute);
      await tester.pump();
      expect(container.read(voiceTransmitHoldProvider).pushToMuteHeld, isTrue);

      shown.value = false;
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(
        container.read(voiceTransmitHoldProvider).pushToMuteHeld,
        isFalse,
        reason: 'the player must not stay muted after the scope goes',
      );
      await _tearDown(tester);
    }, variant: _windows);

    testWidgets('unmounting the scope during an in-window push-to-talk hold '
        'releases it', (WidgetTester tester) async {
      final ValueNotifier<bool> shown = ValueNotifier<bool>(true);
      addTearDown(shown.dispose);
      final _Rig rig = await _pump(tester, scopeShown: shown);
      final ProviderContainer container = rig.container;

      await tester.sendKeyDownEvent(
        LogicalKeyboardKey.keyV,
        physicalKey: PhysicalKeyboardKey.keyV,
      );
      await tester.pump();
      expect(rig.pttHeld, isTrue);

      shown.value = false;
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        container.read(voiceTransmitHoldProvider).pushToTalkHeld,
        isFalse,
        reason: 'the hold must not outlive the scope (open mic)',
      );
      await tester.sendKeyUpEvent(
        LogicalKeyboardKey.keyV,
        physicalKey: PhysicalKeyboardKey.keyV,
      );
      await _tearDown(tester);
    }, variant: _windows);

    testWidgets('a push-to-talk press while push-to-talk is off runs '
        'nothing', (WidgetTester tester) async {
      final _Rig rig = await _pump(tester, pushToTalk: false);

      rig.globals.listener!(
        const GlobalShortcutTransition(
          sourceId: 'test',
          action: KeybindAction.voicePushToTalk,
          phase: GlobalShortcutPhase.press,
        ),
      );
      rig.globals.listener!(
        const GlobalShortcutTransition(
          sourceId: 'test',
          action: KeybindAction.voicePushToTalk,
          phase: GlobalShortcutPhase.release,
        ),
      );
      await tester.pump();

      expect(rig.registry.invoked, isEmpty);
      expect(rig.pttHeld, isFalse);
      await _tearDown(tester);
    }, variant: _windows);

    testWidgets('a mute press outside voice toggles mute', (
      WidgetTester tester,
    ) async {
      final _Rig rig = await _pump(tester, session: const VoiceSessionState());

      rig.globals.listener!(
        const GlobalShortcutTransition(
          sourceId: 'test',
          action: KeybindAction.voiceToggleMute,
          phase: GlobalShortcutPhase.press,
        ),
      );
      await tester.pump();

      expect(rig.registry.invoked, <KeybindAction>[
        KeybindAction.voiceToggleMute,
      ]);
      expect(rig.session.muteToggles, 1);
      await _tearDown(tester);
    }, variant: _windows);
  });
}
