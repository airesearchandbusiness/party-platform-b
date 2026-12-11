import 'package:flutter/services.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';

/// What a key press in the quick switcher's search field does on top of
/// upstream's keys.
enum PartySwitcherKeyAction {
  /// Not a Party key; upstream handles it as before.
  none,

  /// Ctrl+Enter on a voice row: join that voice channel.
  joinVoice,

  /// Ctrl+Enter on the voice channel the player is already in: open it.
  openOnly,

  /// A held Ctrl+Enter repeating: consumed so it neither joins twice nor
  /// reaches the field's plain Enter.
  swallow,
}

/// Decides the Party action for one key event. Only Ctrl+Enter (or
/// Ctrl+numpad Enter) with no Shift, Alt or Meta on a voice row counts, so
/// plain Enter, AltGr layouts (which report Ctrl+Alt) and other chords keep
/// upstream's behaviour.
PartySwitcherKeyAction partySwitcherKeyAction({
  required LogicalKeyboardKey key,
  required bool isRepeat,
  required bool ctrl,
  required bool shift,
  required bool alt,
  required bool meta,
  required QuickSwitcherResult? selected,
  required bool inThatVoiceChannel,
}) {
  final bool isEnter =
      key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.numpadEnter;
  if (!isEnter || !ctrl || shift || alt || meta) {
    return PartySwitcherKeyAction.none;
  }
  if (selected is! QuickSwitcherVoiceChannelResult) {
    return PartySwitcherKeyAction.none;
  }
  if (isRepeat) {
    return PartySwitcherKeyAction.swallow;
  }
  return inThatVoiceChannel
      ? PartySwitcherKeyAction.openOnly
      : PartySwitcherKeyAction.joinVoice;
}
