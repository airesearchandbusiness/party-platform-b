import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/editable_focus_behavior.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/domain/keybind_dispatch_context.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/services/keybind_dispatcher.dart';
import 'package:fluxer_app/party/keybinds/keybind_action_gate.dart';

KeybindDispatchContext _context({
  bool pushToTalkActive = false,
  bool inVoice = false,
  bool hasIncomingCall = false,
}) => KeybindDispatchContext(
  keyboardModeEnabled: false,
  hasMessageFocus: false,
  editableHasFocus: false,
  editableText: '',
  modalOpen: false,
  fullscreenMediaOpen: false,
  hasIncomingCall: hasIncomingCall,
  channelHasUnread: false,
  pushToTalkActive: pushToTalkActive,
  inVoice: inVoice,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('keybindActionAllowed', () {
    test('mute and deafen are allowed outside voice', () {
      final KeybindDispatchContext outside = _context();
      expect(
        keybindActionAllowed(KeybindAction.voiceToggleMute, outside),
        isTrue,
      );
      expect(
        keybindActionAllowed(KeybindAction.voiceToggleDeafen, outside),
        isTrue,
      );
    });

    test('push-to-talk needs push-to-talk to be active', () {
      for (final KeybindAction action in <KeybindAction>[
        KeybindAction.voicePushToTalk,
        KeybindAction.voicePushToTalkPriority,
      ]) {
        expect(
          keybindActionAllowed(action, _context(inVoice: true)),
          isFalse,
          reason: action.name,
        );
        expect(
          keybindActionAllowed(
            action,
            _context(inVoice: true, pushToTalkActive: true),
          ),
          isTrue,
          reason: action.name,
        );
      }
    });

    test('push-to-mute and disconnect need voice', () {
      for (final KeybindAction action in <KeybindAction>[
        KeybindAction.voicePushToMute,
        KeybindAction.voiceDisconnect,
      ]) {
        expect(
          keybindActionAllowed(action, _context()),
          isFalse,
          reason: action.name,
        );
        expect(
          keybindActionAllowed(action, _context(inVoice: true)),
          isTrue,
          reason: action.name,
        );
      }
    });

    test('answer and decline still need an incoming call', () {
      for (final KeybindAction action in <KeybindAction>[
        KeybindAction.voiceAnswerCall,
        KeybindAction.voiceDeclineCall,
      ]) {
        expect(keybindActionAllowed(action, _context()), isFalse);
        expect(
          keybindActionAllowed(action, _context(hasIncomingCall: true)),
          isTrue,
        );
      }
    });

    test('other actions are not affected', () {
      expect(
        keybindActionAllowed(KeybindAction.navQuickSwitcher, _context()),
        isTrue,
      );
    });
  });

  group('the dispatcher applies the gate', () {
    final KeybindDispatcher dispatcher = KeybindDispatcher(
      entries: const <DefaultKeybind>[
        DefaultKeybind(
          action: KeybindAction.voicePushToTalk,
          combo: KeybindCombo(key: 'v', code: 'KeyV'),
          section: KeybindSection.voiceAndVideo,
          editableFocusBehavior: EditableFocusBehavior.allow,
        ),
      ],
    );
    const KeyEvent press = KeyDownEvent(
      physicalKey: PhysicalKeyboardKey.keyV,
      logicalKey: LogicalKeyboardKey.keyV,
      character: 'v',
      timeStamp: Duration.zero,
    );

    test('a push-to-talk key does not match while push-to-talk is off', () {
      expect(
        dispatcher.matchActions(event: press, context: _context(inVoice: true)),
        isEmpty,
      );
    });

    test('it matches while push-to-talk is active', () {
      expect(
        dispatcher.matchActions(
          event: press,
          context: _context(inVoice: true, pushToTalkActive: true),
        ),
        <KeybindAction>[KeybindAction.voicePushToTalk],
      );
    });
  });
}
