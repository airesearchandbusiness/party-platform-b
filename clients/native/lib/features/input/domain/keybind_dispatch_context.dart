class KeybindDispatchContext {
  const KeybindDispatchContext({
    required this.keyboardModeEnabled,
    required this.hasMessageFocus,
    required this.editableHasFocus,
    required this.editableText,
    required this.modalOpen,
    required this.fullscreenMediaOpen,
    required this.hasIncomingCall,
    required this.channelHasUnread,
    this.composerHasFocus = false,
    this.pushToTalkActive = true,
    this.inVoice = true,
  });

  // Party: read by keybindActionAllowed. They default to true (no
  // restriction) for callers that do not know the voice state; the
  // keybind scope always passes the real values.
  final bool pushToTalkActive;
  final bool inVoice;

  final bool keyboardModeEnabled;
  final bool hasMessageFocus;
  final bool editableHasFocus;
  final String editableText;
  final bool modalOpen;
  final bool fullscreenMediaOpen;
  final bool hasIncomingCall;
  final bool channelHasUnread;
  final bool composerHasFocus;
}
