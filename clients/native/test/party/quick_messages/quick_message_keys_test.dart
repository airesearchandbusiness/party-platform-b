import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_binding.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../gateway_live/support/fake_gateway_link.dart';
import '../global_keys/support/fake_global_input_source.dart';
import '../support/recording_fluxer_sfx.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeGatewayReady;
import 'support/quick_message_fakes.dart';

// The whole way of a key press: the window's key events and the system-wide
// listener, through the real KeybindScope, to the message that goes out.

final TargetPlatformVariant _windows = TargetPlatformVariant.only(
  TargetPlatform.windows,
);

const StoredKeybindCombo _f6 = StoredKeybindCombo(
  key: 'F6',
  code: 'F6',
  global: true,
);
const StoredKeybindCombo _ctrlF6 = StoredKeybindCombo(
  key: 'F6',
  code: 'F6',
  ctrl: true,
  global: true,
);
const StoredKeybindCombo _f4 = StoredKeybindCombo(
  key: 'F4',
  code: 'F4',
  global: true,
);
const StoredKeybindCombo _bareJ = StoredKeybindCombo(
  key: 'j',
  code: 'KeyJ',
  global: true,
);

// As recorded on a German layout, where AltGr+Q types "@".
const StoredKeybindCombo _altGrQ = StoredKeybindCombo(
  key: '@',
  code: 'KeyQ',
  ctrl: true,
  alt: true,
  global: true,
);

const Set<KeybindModifier> _ctrl = <KeybindModifier>{KeybindModifier.ctrl};
const Set<KeybindModifier> _alt = <KeybindModifier>{KeybindModifier.alt};

class _Rig {
  _Rig(this.tester, this.quick, this.source, this.container);

  final WidgetTester tester;
  final QuickMessageRig quick;
  final FakeGlobalInputSource source;
  final ProviderContainer container;

  /// A press seen by the listener, by the window, or by both.
  Future<void> press(
    String code,
    LogicalKeyboardKey logical, {
    Set<KeybindModifier> modifiers = const <KeybindModifier>{},
    bool hook = true,
    bool window = true,
  }) async {
    final LogicalKeyboardKey? held = modifiers.contains(KeybindModifier.ctrl)
        ? LogicalKeyboardKey.controlLeft
        : modifiers.contains(KeybindModifier.alt)
        ? LogicalKeyboardKey.altLeft
        : null;
    if (window && held != null) {
      await tester.sendKeyDownEvent(held);
    }
    if (hook) {
      source.key(code, down: true, modifiers: modifiers);
    }
    if (window) {
      await tester.sendKeyEvent(logical);
    }
    if (hook) {
      source.key(code, down: false, modifiers: modifiers);
    }
    if (window && held != null) {
      await tester.sendKeyUpEvent(held);
    }
    await tester.pump();
  }

  void later() => quick.now += const Duration(seconds: 4);
}

Future<_Rig> _pump(
  WidgetTester tester,
  List<CustomKeybindEntry> binds, {
  Widget child = const SizedBox.expand(),
}) async {
  final QuickMessageRig quick = QuickMessageRig();
  final FakeGlobalInputSource source = FakeGlobalInputSource();
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        globalInputSourceProvider.overrideWithValue(source),
        keybindPreferencesProvider.overrideWith(
          () => FakeKeybindPreferences(binds),
        ),
        voiceSessionProvider.overrideWith(
          () => FixedVoiceSession(
            const VoiceSessionState(
              isConnected: true,
              channelId: 'voice',
              guildId: 'guild',
            ),
          ),
        ),
        activeSelfVoiceStateProvider.overrideWithValue(null),
        gatewayReadyProvider.overrideWith(
          () => FakeGatewayReady(initial: true),
        ),
        ...FakeGatewayLink().overrides,
        windowAttentionProvider.overrideWith(FixedWindowAttention.new),
        fluxerSfxProvider.overrideWithValue(RecordingFluxerSfx()),
        ...quick.overrides,
      ],
      child: KeybindScope(child: Scaffold(body: child)),
    ),
  );
  final ProviderContainer container = ProviderScope.containerOf(
    tester.element(find.byType(KeybindScope)),
  );
  container
      .read(partySettingProvider(kQuickMessages).notifier)
      .set(const <QuickMessage>[
        QuickMessage(id: 'a', text: 'one', keySlot: 1),
        QuickMessage(id: 'b', text: 'two', keySlot: 2),
      ]);
  container
      .read(partySettingProvider(kQuickMessageDestinationMode).notifier)
      .set(QuickMessageDestinationMode.currentCall);
  container.listen(quickMessageBindingProvider, (_, _) {});
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
  return _Rig(tester, quick, source, container);
}

Future<void> _end(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 6));
}

void main() {
  testWidgets('a press seen by the listener and the window sends once', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, <CustomKeybindEntry>[
      quickBind('a', KeybindAction.partyQuickMessage1, _f6),
    ]);
    expect(rig.container.read(globalShortcutsProvider).running, isTrue);
    await rig.press('F6', LogicalKeyboardKey.f6);
    expect(rig.quick.texts, <String>['one']);
    expect(rig.quick.cues, <FluxerSfxClip>[FluxerSfxClip.quickMessageSent]);

    rig.later();
    await rig.press('F6', LogicalKeyboardKey.f6, window: false);
    expect(rig.quick.texts, <String>['one', 'one'], reason: 'in a game');
    await _end(tester);
  }, variant: _windows);

  testWidgets('F6 and Ctrl+F6 send their own message', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, <CustomKeybindEntry>[
      quickBind('a', KeybindAction.partyQuickMessage1, _f6),
      quickBind('b', KeybindAction.partyQuickMessage2, _ctrlF6),
    ]);
    await rig.press(
      'F6',
      LogicalKeyboardKey.f6,
      modifiers: _ctrl,
      window: false,
    );
    expect(rig.quick.texts, <String>['two']);
    rig.later();
    await rig.press('F6', LogicalKeyboardKey.f6, window: false);
    expect(rig.quick.texts, <String>['two', 'one']);
    rig.later();
    await rig.press('F6', LogicalKeyboardKey.f6, modifiers: _ctrl);
    expect(rig.quick.texts, <String>['two', 'one', 'two']);
    await _end(tester);
  }, variant: _windows);

  testWidgets('Alt+F4 with a message on F4 sends nothing', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, <CustomKeybindEntry>[
      quickBind('a', KeybindAction.partyQuickMessage1, _f4),
    ]);
    await rig.press('F4', LogicalKeyboardKey.f4, modifiers: _alt);
    expect(rig.quick.sent, isEmpty);
    await rig.press('F4', LogicalKeyboardKey.f4);
    expect(rig.quick.texts, <String>['one']);
    await _end(tester);
  }, variant: _windows);

  testWidgets('nothing is sent while a key is being recorded', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(
      tester,
      <CustomKeybindEntry>[
        quickBind('a', KeybindAction.partyQuickMessage1, _f6),
      ],
      child: Center(
        child: KeybindRecorder(
          combo: const StoredKeybindCombo(),
          onChanged: (_) {},
        ),
      ),
    );
    await tester.tap(find.byType(KeybindRecorder));
    await tester.pump();
    expect(KeybindRecorder.isRecording, isTrue);
    rig.source.key('F6', down: true);
    await tester.pump();
    expect(rig.quick.sent, isEmpty);
    await tester.sendKeyEvent(LogicalKeyboardKey.f6);
    await tester.pump();
    expect(rig.quick.sent, isEmpty);
    await _end(tester);
  }, variant: _windows);

  testWidgets('a stored bare letter never sends; a good key beside it does', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, <CustomKeybindEntry>[
      quickBind('bad', KeybindAction.partyQuickMessage1, _bareJ),
      quickBind(
        'ctrl',
        KeybindAction.partyQuickMessage1,
        const StoredKeybindCombo(
          key: 'Control',
          code: 'ControlLeft',
          ctrl: true,
          modifierOnly: true,
          global: true,
        ),
      ),
      quickBind(
        'mouse',
        KeybindAction.partyQuickMessage1,
        const StoredKeybindCombo(mouseButton: 3, global: true),
      ),
      quickBind('good', KeybindAction.partyQuickMessage1, _f6),
    ]);
    expect(rig.source.filter!.keyCodes, <String>['F6']);
    expect(rig.source.filter!.modifiers, isFalse);
    expect(rig.source.filter!.mouseButtons, isEmpty);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
    await tester.sendKeyEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(rig.quick.sent, isEmpty);
    await rig.press('F6', LogicalKeyboardKey.f6);
    expect(rig.quick.texts, <String>['one']);
    await _end(tester);
  }, variant: _windows);

  testWidgets('two messages on one key: only one goes out', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, <CustomKeybindEntry>[
      quickBind('a', KeybindAction.partyQuickMessage1, _f6),
      quickBind('b', KeybindAction.partyQuickMessage2, _f6),
    ]);
    await rig.press('F6', LogicalKeyboardKey.f6);
    expect(rig.quick.sent, hasLength(1));
    rig.later();
    await rig.press('F6', LogicalKeyboardKey.f6, window: false);
    expect(rig.quick.sent, hasLength(2));
    await _end(tester);
  }, variant: _windows);

  group('a key that types a character', () {
    // Windows reports AltGr as left Ctrl and right Alt.
    Future<bool> altKey(
      WidgetTester tester, {
      required LogicalKeyboardKey alt,
      required String character,
    }) async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyDownEvent(alt);
      final bool handled = await tester.sendKeyDownEvent(
        LogicalKeyboardKey.keyQ,
        character: character,
      );
      await tester.sendKeyUpEvent(LogicalKeyboardKey.keyQ);
      await tester.sendKeyUpEvent(alt);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      return handled;
    }

    for (final KeybindAction action in <KeybindAction>[
      KeybindAction.partyQuickMessage1,
      KeybindAction.partyReadyCheck,
    ]) {
      testWidgets('${action.name}: AltGr in a text field only types', (
        WidgetTester tester,
      ) async {
        final _Rig rig = await _pump(tester, <CustomKeybindEntry>[
          quickBind('a', action, _altGrQ),
        ], child: const TextField(autofocus: true));
        int ran = 0;
        rig.container.read(keybindHandlerRegistryProvider).register(
          action,
          () async {
            ran++;
            return true;
          },
        );
        expect(
          await altKey(
            tester,
            alt: LogicalKeyboardKey.altRight,
            character: '@',
          ),
          isFalse,
          reason: 'the character still reaches the field',
        );
        expect(ran, 0);

        // The same keys on a layout where they type nothing.
        expect(
          await altKey(tester, alt: LogicalKeyboardKey.altLeft, character: ''),
          isTrue,
        );
        expect(ran, 1);
        await _end(tester);
      }, variant: _windows);
    }

    testWidgets('the listener leaves it to the window while typing there', (
      WidgetTester tester,
    ) async {
      final _Rig rig = await _pump(tester, <CustomKeybindEntry>[
        quickBind('a', KeybindAction.partyQuickMessage1, _altGrQ),
      ], child: const TextField(autofocus: true));
      const Set<KeybindModifier> ctrlAlt = <KeybindModifier>{
        KeybindModifier.ctrl,
        KeybindModifier.alt,
      };
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      // Left Ctrl and left Alt type "@" too, as AltGr does.
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      rig.source.key('KeyQ', down: true, modifiers: ctrlAlt);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.keyQ, character: '@');
      rig.source.key('KeyQ', down: false, modifiers: ctrlAlt);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.keyQ);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      expect(rig.quick.sent, isEmpty);

      rig.source.key('KeyQ', down: true, modifiers: ctrlAlt);
      rig.source.key('KeyQ', down: false, modifiers: ctrlAlt);
      await tester.pump();
      expect(rig.quick.texts, <String>['one'], reason: 'in a game');
      await _end(tester);
    }, variant: _windows);
  });

  testWidgets('a phone has no send keys', (WidgetTester tester) async {
    final KeybindHandlerRegistry registry = KeybindHandlerRegistry();
    final ProviderContainer c = ProviderContainer(
      overrides: [
        keybindHandlerRegistryProvider.overrideWithValue(registry),
        quickMessageKeysSupportedProvider.overrideWithValue(false),
      ],
    );
    addTearDown(c.dispose);
    c.listen(quickMessageBindingProvider, (_, _) {});
    for (final KeybindAction action in kQuickMessageSendActions) {
      expect(await registry.invoke(action), isFalse, reason: action.name);
    }
    expect(
      await registry.invoke(KeybindAction.partyQuickMessages),
      isFalse,
      reason: 'no composer is on screen',
    );
  });
}
