import 'package:fluxer_app/features/input/domain/keybind_action.dart';

/// Mouse buttons the Windows listener may report while a game is focused,
/// in DOM numbering (`StoredKeybindCombo.mouseButton`): the middle button
/// (1) and the two side buttons, back (3) and forward (4). Left (0) and
/// right (2) are never reported; the runner enforces the same set.
const Set<int> kWindowsGlobalMouseButtons = <int>{1, 3, 4};

/// Actions that may work in games on a mouse button (Windows). Narrower than
/// the keyboard set: a stray middle click must not open the microphone
/// (voice activity toggle) or leave, switch channel, start video or open the
/// account switcher. On a mouse button those stay focused-only.
const Set<KeybindAction> kWindowsGlobalMouseActions = <KeybindAction>{
  KeybindAction.voicePushToTalk,
  KeybindAction.voicePushToTalkPriority,
  KeybindAction.voicePushToMute,
  KeybindAction.voicePriorityVad,
  KeybindAction.voiceToggleMute,
  KeybindAction.voiceToggleDeafen,
  KeybindAction.partyVoiceRejoinLast,
};

/// The buttons of [buttons] the Windows listener may report: sorted,
/// without duplicates, only [kWindowsGlobalMouseButtons].
List<int> windowsReportableMouseButtons(Iterable<int> buttons) =>
    buttons.where(kWindowsGlobalMouseButtons.contains).toSet().toList()..sort();

/// Whether a bind of [action] on mouse [button] works while a game is
/// focused on Windows. [mouseActive] is whether the mouse listener can work
/// at all: the opt-in and the voice keys switch are on and Windows did not
/// refuse it. Modifiers held with the button do not matter here; the
/// matcher compares them.
bool windowsMouseButtonGlobal({
  required int button,
  required KeybindAction? action,
  required bool mouseActive,
}) =>
    mouseActive &&
    kWindowsGlobalMouseButtons.contains(button) &&
    action != null &&
    kWindowsGlobalMouseActions.contains(action);
