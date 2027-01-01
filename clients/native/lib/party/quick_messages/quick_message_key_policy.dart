import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';

/// The key actions that send a quick message, slot 1 first.
const List<KeybindAction> kQuickMessageSendActions = <KeybindAction>[
  KeybindAction.partyQuickMessage1,
  KeybindAction.partyQuickMessage2,
  KeybindAction.partyQuickMessage3,
  KeybindAction.partyQuickMessage4,
  KeybindAction.partyQuickMessage5,
];

/// Whether [action] sends a quick message.
bool isQuickMessageSendAction(KeybindAction action) =>
    kQuickMessageSendActions.contains(action);

/// Whether the key for [action] posts to other people: a quick message or a
/// ready check. In a game it fires only with exactly the modifiers it is
/// bound with.
bool partyKeyPostsToOthers(KeybindAction action) =>
    action == KeybindAction.partyReadyCheck || isQuickMessageSendAction(action);

/// Whether [event] typed a character through Ctrl+Alt, which is how Windows
/// reports AltGr: AltGr+Q is "@" on a German layout. On a layout without
/// such characters Ctrl+Alt types nothing.
///
/// Windows only. On Linux AltGr is a key of its own, and the events of real
/// Ctrl+Alt keys carry the plain letter although they type nothing; on
/// macOS [quickMessageKeyProblem] refuses the keys that type.
bool partyKeyTypesWithCtrlAlt(KeyEvent event) {
  if (defaultTargetPlatform != TargetPlatform.windows) {
    return false;
  }
  final HardwareKeyboard keyboard = HardwareKeyboard.instance;
  final int? first = event.character?.runes.firstOrNull;
  return keyboard.isControlPressed &&
      keyboard.isAltPressed &&
      !keyboard.isMetaPressed &&
      first != null &&
      first >= 32 &&
      first != 127;
}

/// Whether [event] typed a character with AltGr itself, not with Ctrl and
/// the left Alt key.
bool partyKeyTypesWithAltGr(KeyEvent event) =>
    partyKeyTypesWithCtrlAlt(event) &&
    HardwareKeyboard.instance.physicalKeysPressed.contains(
      PhysicalKeyboardKey.altRight,
    );

/// Why a key may not send a quick message.
enum QuickMessageKeyProblem {
  /// A key people type or play with, without Ctrl, Alt or Meta.
  needsModifier,

  /// A Mac key that types a character with Option, such as Option+L.
  typesCharacter,

  /// Only modifier keys.
  modifierOnly,

  /// A mouse or gamepad button.
  notKeyboard,
}

final RegExp _functionKey = RegExp(r'^F([1-9]|1\d|2[0-4])$');

// The keys that type a character, by W3C code; a key without a known code
// is stored as the character itself.
final RegExp _characterKey = RegExp(
  r'^(.|Key[A-Z]|Digit\d|Numpad(?!Enter).+|Intl.+|Minus|Equal|Backquote|'
  r'Bracket(Left|Right)|Backslash|Semicolon|Quote|Comma|Period|Slash|Space)$',
  unicode: true,
);

const Set<String> _modifierKeyNames = <String>{
  'Control',
  'Shift',
  'Alt',
  'AltGraph',
  'Meta',
  'OS',
};

/// Why [combo] may not send a quick message, or null when it may.
///
/// These binds post to other people, also while a game has focus, so a key
/// that is pressed by accident is refused: allowed are a keyboard key with
/// Ctrl, Alt or Meta, and F1 to F24 with or without Shift. On macOS a
/// character key with only Option (and Shift) types, so it is refused. An
/// empty combo has no problem; it does nothing anyway.
///
/// [isMacOS] is the platform this runs on unless given.
QuickMessageKeyProblem? quickMessageKeyProblem(
  StoredKeybindCombo combo, {
  bool? isMacOS,
}) {
  if (!combo.hasTriggerInput) {
    return null;
  }
  if (combo.mouseButton != null || combo.gamepadButton != null) {
    return QuickMessageKeyProblem.notKeyboard;
  }
  final String? stored = combo.code;
  final String code = stored != null && stored.isNotEmpty
      ? stored
      : usLayoutKeyToDomCode(combo.key) ?? combo.key;
  if (combo.modifierOnly ||
      modifierForDomCode(code) != null ||
      _modifierKeyNames.contains(code)) {
    return QuickMessageKeyProblem.modifierOnly;
  }
  if (combo.ctrlOrMeta || combo.ctrl || combo.meta) {
    return null;
  }
  if (combo.alt) {
    return (isMacOS ?? defaultTargetPlatform == TargetPlatform.macOS) &&
            _characterKey.hasMatch(code)
        ? QuickMessageKeyProblem.typesCharacter
        : null;
  }
  return _functionKey.hasMatch(code)
      ? null
      : QuickMessageKeyProblem.needsModifier;
}

/// Whether a stored bind may run [action]. A ready check also posts to
/// others, but the player may put it on any key that types nothing with
/// Option. True for every other action.
bool partyQuickMessageBindAllowed(
  KeybindAction action,
  StoredKeybindCombo combo, {
  bool? isMacOS,
}) {
  if (!partyKeyPostsToOthers(action)) {
    return true;
  }
  final QuickMessageKeyProblem? problem = quickMessageKeyProblem(
    combo,
    isMacOS: isMacOS,
  );
  return problem == null ||
      (!isQuickMessageSendAction(action) &&
          problem != QuickMessageKeyProblem.typesCharacter);
}

/// Whether a quick message bind also works while a text field has focus:
/// the message box is where the list is opened from. Most keys
/// [quickMessageKeyProblem] allows type nothing; `KeybindScope` leaves a
/// press that did type ([partyKeyTypesWithCtrlAlt]) to the field instead of
/// sending.
bool partyQuickMessageKeyWorksWhileTyping(
  KeybindAction action,
  StoredKeybindCombo combo,
) =>
    (action == KeybindAction.partyQuickMessages ||
        isQuickMessageSendAction(action)) &&
    quickMessageKeyProblem(combo) == null;
