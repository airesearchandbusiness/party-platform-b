import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/party/global_keys/global_mouse_policy.dart';

/// Actions that stay focused-only on a mouse button, even with the opt-in.
const List<KeybindAction> _kExcluded = <KeybindAction>[
  KeybindAction.voiceToggleVad,
  KeybindAction.voiceDisconnect,
  KeybindAction.voiceSwitchChannel,
  KeybindAction.voiceToggleVideo,
  KeybindAction.systemOpenAccountSwitcher,
];

void main() {
  test('only the middle and side buttons are reportable', () {
    expect(kWindowsGlobalMouseButtons, <int>{1, 3, 4});
    expect(windowsReportableMouseButtons(<int>[4, 0, 2, 1, 4, 3, 5, -1]), <int>[
      1,
      3,
      4,
    ]);
    expect(windowsReportableMouseButtons(<int>[0, 2]), isEmpty);
    expect(windowsReportableMouseButtons(const <int>[]), isEmpty);
  });

  test('the action set is the narrower voice set', () {
    expect(kWindowsGlobalMouseActions, <KeybindAction>{
      KeybindAction.voicePushToTalk,
      KeybindAction.voicePushToTalkPriority,
      KeybindAction.voicePushToMute,
      KeybindAction.voicePriorityVad,
      KeybindAction.voiceToggleMute,
      KeybindAction.voiceToggleDeafen,
      KeybindAction.partyVoiceRejoinLast,
    });
    for (final KeybindAction action in _kExcluded) {
      expect(kWindowsGlobalMouseActions, isNot(contains(action)));
    }
  });

  group('windowsMouseButtonGlobal', () {
    // (button, action, active) -> global
    final List<(int, KeybindAction?, bool, bool)> rows =
        <(int, KeybindAction?, bool, bool)>[
          // Every button against an allowed action.
          (0, KeybindAction.voicePushToTalk, true, false),
          (1, KeybindAction.voicePushToTalk, true, true),
          (2, KeybindAction.voicePushToTalk, true, false),
          (3, KeybindAction.voicePushToTalk, true, true),
          (4, KeybindAction.voicePushToTalk, true, true),
          (5, KeybindAction.voicePushToTalk, true, false),
          // Every allowed action on Mouse 4.
          for (final KeybindAction action in kWindowsGlobalMouseActions)
            (3, action, true, true),
          // Every button against each excluded action.
          for (final KeybindAction action in _kExcluded)
            for (final int button in <int>[0, 1, 2, 3, 4])
              (button, action, true, false),
          // Inactive: nothing is global.
          for (final int button in <int>[0, 1, 2, 3, 4])
            (button, KeybindAction.voicePushToTalk, false, false),
          // No action.
          (3, null, true, false),
        ];
    for (final (int button, KeybindAction? action, bool active, bool want)
        in rows) {
      test('button $button, ${action?.name}, active $active -> $want', () {
        expect(
          windowsMouseButtonGlobal(
            button: button,
            action: action,
            mouseActive: active,
          ),
          want,
        );
      });
    }
  });
}
