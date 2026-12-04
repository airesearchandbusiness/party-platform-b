import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dispatch_context.dart';

/// Whether action [a] may run in context [c], decided synchronously before a
/// key or mouse press is consumed.
///
/// Used by the in-window dispatcher and by the system-wide shortcut path,
/// so both follow the same rules:
/// - push-to-talk (and its priority variant) only while push-to-talk is the
///   active transmit mode;
/// - push-to-mute and disconnect only in voice;
/// - mute and deafen always, so they still toggle before joining voice;
/// - answer and decline only with an incoming call.
bool keybindActionAllowed(KeybindAction a, KeybindDispatchContext c) {
  if (a == KeybindAction.voicePushToTalk ||
      a == KeybindAction.voicePushToTalkPriority) {
    return c.pushToTalkActive;
  }
  if (a == KeybindAction.voicePushToMute ||
      a == KeybindAction.voiceDisconnect) {
    return c.inVoice;
  }
  if (a == KeybindAction.voiceAnswerCall ||
      a == KeybindAction.voiceDeclineCall) {
    return c.hasIncomingCall;
  }
  return true;
}
