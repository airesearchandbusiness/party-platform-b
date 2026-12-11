import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/global_keys/mac_global_input_source.dart';
import 'package:fluxer_app/party/global_keys/windows_raw_input_source.dart';

const StoredKeybindCombo _kMouse4 = StoredKeybindCombo(
  mouseButton: 4,
  global: true,
);
const StoredKeybindCombo _kV = StoredKeybindCombo(
  key: 'v',
  code: 'KeyV',
  global: true,
);

bool _pttGlobal(StoredKeybindCombo combo, {bool? mouseButtons}) =>
    _global(KeybindAction.voicePushToTalk, combo, mouseButtons: mouseButtons);

bool _global(
  KeybindAction action,
  StoredKeybindCombo combo, {
  bool? mouseButtons,
}) {
  final List<CustomKeybindEntry> custom = <CustomKeybindEntry>[
    CustomKeybindEntry(
      id: 'bind',
      action: keybindActionId(action),
      combo: combo,
    ),
  ];
  final List<DefaultKeybind> resolved = mouseButtons == null
      ? resolveEffectiveKeybinds(
          defaults: buildDefaultKeybinds(),
          customKeybinds: custom,
          disableBuiltinKeybinds: false,
        )
      : resolveEffectiveKeybinds(
          defaults: buildDefaultKeybinds(),
          customKeybinds: custom,
          disableBuiltinKeybinds: false,
          globalMouseButtons: mouseButtons,
        );
  return resolved.firstWhere((DefaultKeybind e) => e.action == action).global;
}

GlobalShortcutBinding _binding(KeybindAction action, int button) =>
    GlobalShortcutBinding(
      sourceId: 'bind',
      action: action,
      trigger: MouseShortcutTrigger(button),
    );

GlobalInputSource _source() {
  final ProviderContainer container = ProviderContainer();
  addTearDown(container.dispose);
  return container.read(globalInputSourceProvider);
}

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('Windows keeps mouse binds with the in-app dispatcher', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(globalInputCanReport(_kMouse4), isFalse);
    expect(globalInputCanReport(_kV), isTrue);
    expect(
      globalInputCanReport(
        const StoredKeybindCombo(
          key: 'Control',
          code: 'ControlRight',
          modifierOnly: true,
        ),
      ),
      isTrue,
    );
    expect(_pttGlobal(_kMouse4), isFalse);
    expect(_pttGlobal(_kV), isTrue);
    debugDefaultTargetPlatformOverride = null;
  });

  test('other platforms keep upstream globality', () {
    expect(globalInputCanReport(_kMouse4), isTrue);
    expect(_pttGlobal(_kMouse4), isTrue);
    // The mouse opt-in changes nothing off Windows.
    expect(globalInputCanReport(_kMouse4, mouseButtons: true), isTrue);
    expect(
      globalInputCanReport(
        const StoredKeybindCombo(mouseButton: 0, global: true),
        action: KeybindAction.voiceToggleVad,
      ),
      isTrue,
    );
    expect(_pttGlobal(_kMouse4, mouseButtons: false), isTrue);
    expect(
      _global(KeybindAction.voiceToggleVad, _kMouse4, mouseButtons: false),
      isTrue,
    );
  });

  group('Windows mouse buttons in games', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.windows);

    test('Mouse 4 push-to-talk is focused-only until the opt-in works', () {
      expect(_pttGlobal(_kMouse4), isFalse);
      expect(_pttGlobal(_kMouse4, mouseButtons: false), isFalse);
      expect(_pttGlobal(_kMouse4, mouseButtons: true), isTrue);
      expect(
        globalInputCanReport(
          _kMouse4,
          action: KeybindAction.voicePushToTalk,
          mouseButtons: true,
        ),
        isTrue,
      );
      // Without an action nothing is allowed on a mouse button.
      expect(globalInputCanReport(_kMouse4, mouseButtons: true), isFalse);
    });

    test('left and right are never global', () {
      for (final int button in <int>[0, 2]) {
        final StoredKeybindCombo combo = StoredKeybindCombo(
          mouseButton: button,
          global: true,
        );
        expect(_pttGlobal(combo, mouseButtons: true), isFalse);
        expect(
          windowsCanListenFor(
            _binding(KeybindAction.voicePushToTalk, button),
            mouseButtons: true,
          ),
          isFalse,
        );
      }
    });

    test('a mouse button with modifiers is allowed', () {
      expect(
        _pttGlobal(
          const StoredKeybindCombo(mouseButton: 3, ctrl: true, global: true),
          mouseButtons: true,
        ),
        isTrue,
      );
    });

    test('the voice activity toggle stays focused-only on a mouse button', () {
      expect(
        _global(KeybindAction.voiceToggleVad, _kMouse4, mouseButtons: true),
        isFalse,
      );
      expect(
        windowsCanListenFor(
          _binding(KeybindAction.voiceToggleVad, 3),
          mouseButtons: true,
        ),
        isFalse,
      );
      // The same action on a key is still global.
      expect(
        _global(KeybindAction.voiceToggleVad, _kV, mouseButtons: true),
        isTrue,
      );
    });

    test('the listener takes mouse binds only with the opt-in', () {
      final GlobalShortcutBinding mouse4 = _binding(
        KeybindAction.voicePushToTalk,
        3,
      );
      expect(windowsCanListenFor(mouse4), isFalse);
      expect(windowsCanListenFor(mouse4, mouseButtons: true), isTrue);
    });

    test('gamepad buttons are never global', () {
      expect(
        globalInputCanReport(
          const StoredKeybindCombo(gamepadButton: 0, global: true),
          action: KeybindAction.voicePushToTalk,
          mouseButtons: true,
        ),
        isFalse,
      );
    });

    test('the opt-in is off by default', () {
      expect(kPartyGlobalMouseButtons.name, 'party_global_mouse_buttons');
      expect(kPartyGlobalMouseButtons.defaultValue, isFalse);
    });
  });

  test('the platform picks its source', () {
    final GlobalInputSource other = _source();
    expect(other, isA<MacGlobalInputSource>());
    expect(other.kind, GlobalInputKind.macHook);
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final GlobalInputSource windows = _source();
    expect(windows, isA<WindowsRawInputSource>());
    expect(windows.isSupported, isTrue);
    debugDefaultTargetPlatformOverride = null;
  });
}
