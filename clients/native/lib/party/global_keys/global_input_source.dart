import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';

/// Which native backend a [GlobalInputSource] talks to. The shortcut
/// provider uses it for the rules that differ per platform: macOS needs the
/// Input Monitoring permission; on Windows the upstream default chords need
/// the player's consent and the Party kill switch applies.
enum GlobalInputKind {
  /// The macOS input hook (Input Monitoring permission).
  macHook,

  /// Windows Raw Input, registered for the main window.
  windowsRawInput,
}

/// How a start request ended.
enum GlobalInputStartResult {
  /// Keys bound to global actions now reach the app while it is unfocused.
  ok,

  /// The platform refused to register the listener.
  failed,

  /// The user has not granted the permission the platform requires.
  permissionDenied,
}

/// What the native side may report. Everything else is dropped natively, so
/// the app never sees keys the player has not bound.
@immutable
class GlobalInputFilter {
  const GlobalInputFilter({
    this.keyCodes = const <String>[],
    this.mouseButtons = const <int>[],
    this.modifiers = false,
  });

  /// W3C `code` values (physical keys) of the bound keys.
  final List<String> keyCodes;

  /// Mouse buttons of the bound mouse triggers (macOS only).
  final List<int> mouseButtons;

  /// Whether modifier keys are reported on their own; true only when a
  /// binding is a modifier on its own (for example right Ctrl as
  /// push-to-talk).
  final bool modifiers;

  @override
  bool operator ==(Object other) =>
      other is GlobalInputFilter &&
      listEquals(other.keyCodes, keyCodes) &&
      listEquals(other.mouseButtons, mouseButtons) &&
      other.modifiers == modifiers;

  @override
  int get hashCode => Object.hash(
    Object.hashAll(keyCodes),
    Object.hashAll(mouseButtons),
    modifiers,
  );

  @override
  String toString() =>
      'GlobalInputFilter(keys: $keyCodes, buttons: $mouseButtons, '
      'modifiers: $modifiers)';
}

/// A system-wide key listener: reports the bound keys while another window,
/// such as a game, has focus. Never consumes keys; the focused app still
/// receives them.
abstract interface class GlobalInputSource {
  GlobalInputKind get kind;

  /// Whether this device can listen system-wide at all.
  bool get isSupported;

  /// Starts listening. Events arrive already translated to the matcher's
  /// key and mouse events. [onReleaseAll] fires when the platform can no
  /// longer tell which keys are down (lock screen, keyboard unplugged,
  /// secure desktop, sleep); every held action must be released then.
  Future<GlobalInputStartResult> start({
    required void Function(GlobalShortcutKeyEvent event) onKey,
    required void Function(GlobalShortcutMouseEvent event) onMouse,
    required void Function() onReleaseAll,
  });

  Future<void> stop();

  Future<void> setFilter(GlobalInputFilter filter);
}
