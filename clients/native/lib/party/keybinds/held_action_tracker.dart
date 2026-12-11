import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show PhysicalKeyboardKey;
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';

/// Voice actions whose unmodified key still types in a focused text field:
/// the holds, and the mute and deafen toggles (which play their own sound).
///
/// The transmit-mode toggle is left out on purpose: it can silently switch
/// push-to-talk to voice activity (an open mic), so its key stays consumed
/// and the missing letter shows that something happened.
final Set<KeybindAction> kPassThroughVoiceActions = <KeybindAction>{
  ...kHoldKeybindActions,
  KeybindAction.voiceToggleMute,
  KeybindAction.voiceToggleDeafen,
};

/// What the keybind scope does with a key press that starts a voice action.
enum HoldKeyDecision {
  /// Run the action and swallow the key.
  consume,

  /// Run the action and let the key reach the focused text field, so a
  /// push-to-talk key on a letter still types that letter.
  startAndPassThrough,
}

/// Decides, synchronously, whether a key press that matched an action is
/// swallowed or also reaches the focused text field.
///
/// An unmodified voice key (no Ctrl, Alt or Meta) pressed while a text field
/// has focus starts its action and passes through. Everything else is
/// consumed, as before.
HoldKeyDecision decideHoldKey({
  required bool hasCtrlAltMeta,
  required bool textFieldFocused,
  required bool isVoiceAction,
}) {
  if (isVoiceAction && textFieldFocused && !hasCtrlAltMeta) {
    return HoldKeyDecision.startAndPassThrough;
  }
  return HoldKeyDecision.consume;
}

/// One action held down by a key or a mouse button.
@immutable
class HeldAction {
  const HeldAction({
    required this.action,
    this.key,
    this.mouseButton,
    this.startedWithTextFieldFocused = false,
  });

  final KeybindAction action;

  /// The physical key that started the hold, for keyboard holds.
  final PhysicalKeyboardKey? key;

  /// The mouse button that started the hold, for mouse holds.
  final int? mouseButton;

  /// Whether a text field had focus when the hold started (its key typed).
  final bool startedWithTextFieldFocused;
}

/// Bookkeeping for held keybind actions (push-to-talk, push-to-mute and the
/// priority variants).
///
/// A hold remembers the physical key that started it, so its release does
/// not depend on the current bindings (a rebind mid-hold still releases),
/// and a watchdog can release holds whose key is no longer down
/// ([releaseMissing]) when a key-up was lost.
class HeldActionTracker {
  final Map<KeybindAction, HeldAction> _held = <KeybindAction, HeldAction>{};

  bool get isEmpty => _held.isEmpty;

  bool get isNotEmpty => _held.isNotEmpty;

  /// Whether any hold was started by a keyboard key.
  bool get hasKeyboardHold =>
      _held.values.any((HeldAction hold) => hold.key != null);

  Iterable<KeybindAction> get actions => _held.keys;

  bool isHeld(KeybindAction action) => _held.containsKey(action);

  /// Whether a hold was started by [key].
  bool isKeyHeld(PhysicalKeyboardKey key) =>
      _held.values.any((HeldAction hold) => hold.key == key);

  HeldAction? holdFor(KeybindAction action) => _held[action];

  /// Records [action] as held. A second press of the same action replaces
  /// the first.
  void press(
    KeybindAction action, {
    PhysicalKeyboardKey? key,
    int? mouseButton,
    bool textFieldFocused = false,
  }) {
    _held[action] = HeldAction(
      action: action,
      key: key,
      mouseButton: mouseButton,
      startedWithTextFieldFocused: textFieldFocused,
    );
  }

  /// Releases those of [actions] that are held; returns them.
  List<HeldAction> release(Iterable<KeybindAction> actions) {
    final List<HeldAction> released = <HeldAction>[];
    for (final KeybindAction action in actions.toList()) {
      final HeldAction? hold = _held.remove(action);
      if (hold != null) {
        released.add(hold);
      }
    }
    return released;
  }

  /// Releases every hold started by [key]; returns them.
  List<HeldAction> releaseKey(PhysicalKeyboardKey key) =>
      release(<KeybindAction>[
        for (final HeldAction hold in _held.values)
          if (hold.key == key) hold.action,
      ]);

  /// Releases every hold; returns them.
  List<HeldAction> releaseAll() => release(_held.keys);

  /// Releases every hold started by a mouse button; keyboard holds are left
  /// alone. Returns the released holds.
  List<HeldAction> releaseMouse() => release(<KeybindAction>[
    for (final HeldAction hold in _held.values)
      if (hold.mouseButton != null) hold.action,
  ]);

  /// Releases every keyboard hold whose key is not in [pressed] (a lost
  /// key-up); mouse holds are left alone. Returns the released holds.
  List<HeldAction> releaseMissing(Set<PhysicalKeyboardKey> pressed) =>
      release(<KeybindAction>[
        for (final HeldAction hold in _held.values)
          if (hold.key != null && !pressed.contains(hold.key)) hold.action,
      ]);
}
