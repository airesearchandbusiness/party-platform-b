import 'package:flutter/services.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/editable_focus_behavior.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_dispatch_context.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/party/keybinds/keybind_action_gate.dart';

const Set<KeybindAction> kVoiceFullscreenAllowedKeybindActions =
    <KeybindAction>{
      KeybindAction.voiceDeclineCall,
      KeybindAction.voicePushToTalkPriority,
      KeybindAction.voicePriorityVad,
    };

const Set<KeybindAction> kModalAllowedKeybindActions = <KeybindAction>{
  KeybindAction.systemToggleSettings,
  KeybindAction.systemToggleShortcutsOverlay,
  KeybindAction.systemOpenThemeStudioPopout,
  KeybindAction.systemOpenAccountSwitcher,
  KeybindAction.navQuickSwitcher,
  KeybindAction.navQuickSwitcherAccounts,
};

class KeybindDispatcher {
  KeybindDispatcher({List<DefaultKeybind>? entries})
    : entries = entries ?? buildDefaultKeybinds();

  List<DefaultKeybind> entries;
  bool globalRoutingActive = false;

  List<KeybindAction> matchHoldActions(KeyEvent event) {
    return <KeybindAction>[
      for (final DefaultKeybind entry in entries)
        if (kHoldKeybindActions.contains(entry.action) &&
            !_isGlobalHold(entry) &&
            entry.combo.hasTrigger &&
            keyboardEventTriggerMatchesCombo(entry.combo, event))
          entry.action,
    ];
  }

  List<KeybindAction> matchMouseHoldActions(int button) {
    return <KeybindAction>[
      for (final DefaultKeybind entry in entries)
        if (kHoldKeybindActions.contains(entry.action) &&
            !_isGlobalHold(entry) &&
            mouseButtonTriggerMatchesCombo(entry.combo, button))
          entry.action,
    ];
  }

  List<DefaultKeybind> matchMouseEntries({
    required int button,
    required KeybindDispatchContext context,
  }) {
    return <DefaultKeybind>[
      for (final DefaultKeybind entry in entries)
        if (mouseButtonMatchesCombo(entry.combo, button) &&
            _canDispatch(entry, context: context))
          entry,
    ]..sort(
      (DefaultKeybind a, DefaultKeybind b) =>
          b.conflictPriority.compareTo(a.conflictPriority),
    );
  }

  List<KeybindAction> matchActions({
    required KeyEvent event,
    required KeybindDispatchContext context,
  }) => matchEntries(
    event: event,
    context: context,
  ).map((DefaultKeybind entry) => entry.action).toList();

  List<DefaultKeybind> matchEntries({
    required KeyEvent event,
    required KeybindDispatchContext context,
  }) => _matchEntries(event: event, context: context);

  // Party: whether [event] presses a hold key that the system-wide listener
  // owns. The listener starts and releases the hold, but the window still
  // gets the key, and must treat it as it would without the listener.
  bool startsGlobalHold({
    required KeyEvent event,
    required KeybindDispatchContext context,
  }) {
    if (!globalRoutingActive) {
      return false;
    }
    final DefaultKeybind? first = _matchEntries(
      event: event,
      context: context,
      includeGlobalHolds: true,
    ).firstOrNull;
    return first != null && _isGlobalHold(first);
  }

  List<DefaultKeybind> _matchEntries({
    required KeyEvent event,
    required KeybindDispatchContext context,
    bool includeGlobalHolds = false,
  }) {
    final List<DefaultKeybind> matches = <DefaultKeybind>[];
    for (final DefaultKeybind entry in entries) {
      if (!entry.combo.hasTrigger) {
        continue;
      }
      if (!_canDispatch(
        entry,
        context: context,
        includeGlobalHolds: includeGlobalHolds,
      )) {
        continue;
      }
      if (entry.action == KeybindAction.chatFocusTextarea &&
          !context.keyboardModeEnabled &&
          isAnyKeyFocusTextareaTrigger(event)) {
        matches.add(entry);
        continue;
      }
      if (keyboardEventStartsComboPress(entry.combo, event)) {
        matches.add(entry);
      }
    }
    final bool shiftHeld = HardwareKeyboard.instance.isShiftPressed;
    matches.sort((DefaultKeybind a, DefaultKeybind b) {
      final int aExact = a.combo.shift == shiftHeld ? 1 : 0;
      final int bExact = b.combo.shift == shiftHeld ? 1 : 0;
      if (aExact != bExact) {
        return bExact.compareTo(aExact);
      }
      return b.conflictPriority.compareTo(a.conflictPriority);
    });
    return matches;
  }

  bool _isGlobalHold(DefaultKeybind entry) =>
      globalRoutingActive &&
      entry.global &&
      kHoldKeybindActions.contains(entry.action);

  bool _canDispatch(
    DefaultKeybind entry, {
    required KeybindDispatchContext context,
    bool includeGlobalHolds = false,
  }) {
    if (entry.informationalOnly ||
        (!includeGlobalHolds && _isGlobalHold(entry))) {
      return false;
    }
    if (entry.requiresKeyboardMode && !context.keyboardModeEnabled) {
      return false;
    }
    if (entry.requiresMessageFocus && !context.hasMessageFocus) {
      return false;
    }
    if (context.fullscreenMediaOpen &&
        entry.combo.key != 'Escape' &&
        !kVoiceFullscreenAllowedKeybindActions.contains(entry.action)) {
      return false;
    }
    if (context.modalOpen &&
        !_isAllowedInModal(entry) &&
        !kHoldKeybindActions.contains(entry.action)) {
      return false;
    }
    if (context.editableHasFocus && !_allowsWhileTyping(entry, context)) {
      return false;
    }
    if (entry.action == KeybindAction.chatMarkChannelRead &&
        !context.channelHasUnread) {
      return false;
    }
    if (!keybindActionAllowed(entry.action, context)) {
      return false;
    }
    if (entry.action == KeybindAction.chatFocusTextarea &&
        context.keyboardModeEnabled) {
      return false;
    }
    return true;
  }

  bool _allowsWhileTyping(
    DefaultKeybind entry,
    KeybindDispatchContext context,
  ) {
    if (entry.section == KeybindSection.voiceAndVideo) {
      return true;
    }
    if (context.composerHasFocus &&
        _allowsEditableFocus(entry, context.editableText)) {
      return true;
    }
    final KeybindCombo combo = entry.combo;
    final bool hasModifier =
        combo.ctrl ||
        combo.ctrlOrMeta ||
        combo.alt ||
        combo.meta ||
        combo.mouseButton != null;
    if (!hasModifier) {
      return _allowsEditableFocus(entry, context.editableText);
    }
    return !entry.ignoreWhileTyping;
  }

  bool _allowsEditableFocus(DefaultKeybind entry, String editableText) {
    switch (entry.editableFocusBehavior) {
      case EditableFocusBehavior.allow:
        return true;
      case EditableFocusBehavior.allowWhenEmpty:
        return editableText.trim().isEmpty;
      case null:
        return false;
    }
  }

  bool _isAllowedInModal(DefaultKeybind entry) {
    return entry.section == KeybindSection.voiceAndVideo ||
        kModalAllowedKeybindActions.contains(entry.action);
  }
}
