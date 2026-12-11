import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/features/input/domain/mac_key_codes.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_macos/fluxer_macos.dart';

/// The macOS input hook behind [GlobalInputSource]. The translation is the
/// one the shortcut provider used to do itself, unchanged.
class MacGlobalInputSource implements GlobalInputSource {
  MacGlobalInputSource({MacInputHook? hook}) : _hook = hook ?? MacInputHook();

  final MacInputHook _hook;

  @override
  GlobalInputKind get kind => GlobalInputKind.macHook;

  @override
  bool get isSupported => macPermissions.isSupported;

  @override
  Future<GlobalInputStartResult> start({
    required void Function(GlobalShortcutKeyEvent event) onKey,
    required void Function(GlobalShortcutMouseEvent event) onMouse,
    required void Function() onReleaseAll,
  }) async {
    final MacInputHookStartResult result = await _hook.start(
      onEvent: (MacInputEvent event) =>
          _dispatch(event, onKey: onKey, onMouse: onMouse),
      onReleaseAll: onReleaseAll,
    );
    return switch (result) {
      MacInputHookStartResult.ok => GlobalInputStartResult.ok,
      MacInputHookStartResult.permission =>
        GlobalInputStartResult.permissionDenied,
      MacInputHookStartResult.startFailed => GlobalInputStartResult.failed,
    };
  }

  @override
  Future<void> stop() => _hook.stop();

  @override
  Future<GlobalInputFilterResult> setFilter(GlobalInputFilter filter) async {
    await _hook.setFilter(
      keycodes: <int>[
        for (final String code in filter.keyCodes) ?kMacKeyCodeForDomCode[code],
      ],
      buttons: filter.mouseButtons,
      modifiers: filter.modifiers,
    );
    return GlobalInputFilterResult.ok;
  }

  static void _dispatch(
    MacInputEvent event, {
    required void Function(GlobalShortcutKeyEvent event) onKey,
    required void Function(GlobalShortcutMouseEvent event) onMouse,
  }) {
    final Set<KeybindModifier> modifiers = <KeybindModifier>{
      if (event.ctrl) KeybindModifier.ctrl,
      if (event.alt) KeybindModifier.alt,
      if (event.shift) KeybindModifier.shift,
      if (event.meta) KeybindModifier.meta,
    };
    switch (event.type) {
      case MacInputEventType.keyDown:
      case MacInputEventType.keyUp:
        onKey(
          GlobalShortcutKeyEvent(
            down: event.type == MacInputEventType.keyDown,
            keycode: event.keycode,
            code: kMacKeyCodes[event.keycode],
            modifiers: modifiers,
          ),
        );
      case MacInputEventType.mouseDown:
      case MacInputEventType.mouseUp:
        onMouse(
          GlobalShortcutMouseEvent(
            down: event.type == MacInputEventType.mouseDown,
            button: event.button,
            modifiers: modifiers,
          ),
        );
    }
  }
}
