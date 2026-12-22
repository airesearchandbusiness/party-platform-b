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

/// Why a key may not send a quick message.
enum QuickMessageKeyProblem {
  /// A key people type or play with, without Ctrl, Alt or Meta.
  needsModifier,

  /// Only modifier keys.
  modifierOnly,

  /// A mouse or gamepad button.
  notKeyboard,
}

final RegExp _functionKey = RegExp(r'^F([1-9]|1\d|2[0-4])$');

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
/// Ctrl, Alt or Meta, and F1 to F24 with or without Shift. An empty combo
/// has no problem; it does nothing anyway.
QuickMessageKeyProblem? quickMessageKeyProblem(StoredKeybindCombo combo) {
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
  if (combo.ctrlOrMeta || combo.ctrl || combo.alt || combo.meta) {
    return null;
  }
  return _functionKey.hasMatch(code)
      ? null
      : QuickMessageKeyProblem.needsModifier;
}

/// Whether a stored bind may run [action]. True for every action that does
/// not send a quick message.
bool partyQuickMessageBindAllowed(
  KeybindAction action,
  StoredKeybindCombo combo,
) => !isQuickMessageSendAction(action) || quickMessageKeyProblem(combo) == null;

/// Whether a quick message bind also works while a text field has focus. The
/// keys [quickMessageKeyProblem] allows type nothing, so the message box
/// loses no letter; and the message box is where the list is opened from.
bool partyQuickMessageKeyWorksWhileTyping(
  KeybindAction action,
  StoredKeybindCombo combo,
) =>
    (action == KeybindAction.partyQuickMessages ||
        isQuickMessageSendAction(action)) &&
    quickMessageKeyProblem(combo) == null;
