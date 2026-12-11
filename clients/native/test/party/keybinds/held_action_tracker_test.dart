import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/party/keybinds/held_action_tracker.dart';

void main() {
  group('HeldActionTracker', () {
    test('press and release', () {
      final HeldActionTracker tracker = HeldActionTracker();
      expect(tracker.isEmpty, isTrue);

      tracker.press(
        KeybindAction.voicePushToTalk,
        key: PhysicalKeyboardKey.keyV,
      );
      expect(tracker.isHeld(KeybindAction.voicePushToTalk), isTrue);
      expect(tracker.isKeyHeld(PhysicalKeyboardKey.keyV), isTrue);
      expect(tracker.hasKeyboardHold, isTrue);

      final List<HeldAction> released = tracker.release(<KeybindAction>[
        KeybindAction.voicePushToTalk,
        KeybindAction.voicePushToMute,
      ]);
      expect(released.map((HeldAction hold) => hold.action), <KeybindAction>[
        KeybindAction.voicePushToTalk,
      ]);
      expect(tracker.isEmpty, isTrue);
      expect(
        tracker.release(<KeybindAction>[KeybindAction.voicePushToTalk]),
        isEmpty,
      );
    });

    test('releaseKey releases by the key that started the hold', () {
      final HeldActionTracker tracker = HeldActionTracker()
        ..press(KeybindAction.voicePushToTalk, key: PhysicalKeyboardKey.keyV)
        ..press(KeybindAction.voicePushToMute, key: PhysicalKeyboardKey.keyB);

      expect(
        tracker
            .releaseKey(PhysicalKeyboardKey.keyV)
            .map((HeldAction hold) => hold.action),
        <KeybindAction>[KeybindAction.voicePushToTalk],
      );
      expect(tracker.isHeld(KeybindAction.voicePushToMute), isTrue);
    });

    test('releaseAll', () {
      final HeldActionTracker tracker = HeldActionTracker()
        ..press(KeybindAction.voicePushToTalk, key: PhysicalKeyboardKey.keyV)
        ..press(KeybindAction.voicePriorityVad, mouseButton: 4);

      expect(tracker.releaseAll(), hasLength(2));
      expect(tracker.isEmpty, isTrue);
      expect(tracker.releaseAll(), isEmpty);
    });

    test('releaseMissing releases keyboard holds whose key is up', () {
      final HeldActionTracker tracker = HeldActionTracker()
        ..press(KeybindAction.voicePushToTalk, key: PhysicalKeyboardKey.keyV)
        ..press(KeybindAction.voicePushToMute, key: PhysicalKeyboardKey.keyB)
        ..press(KeybindAction.voicePriorityVad, mouseButton: 4);

      final List<HeldAction> released = tracker.releaseMissing(
        <PhysicalKeyboardKey>{PhysicalKeyboardKey.keyB},
      );

      expect(released.map((HeldAction hold) => hold.action), <KeybindAction>[
        KeybindAction.voicePushToTalk,
      ]);
      expect(tracker.isHeld(KeybindAction.voicePushToMute), isTrue);
      expect(
        tracker.isHeld(KeybindAction.voicePriorityVad),
        isTrue,
        reason: 'mouse holds are not checked against the keyboard',
      );
      expect(tracker.releaseMissing(<PhysicalKeyboardKey>{}), hasLength(1));
      expect(tracker.hasKeyboardHold, isFalse);
    });

    test('records whether a hold started in a text field', () {
      final HeldActionTracker tracker = HeldActionTracker()
        ..press(
          KeybindAction.voicePushToTalk,
          key: PhysicalKeyboardKey.keyV,
          textFieldFocused: true,
        );
      expect(
        tracker
            .holdFor(KeybindAction.voicePushToTalk)!
            .startedWithTextFieldFocused,
        isTrue,
      );
    });
  });

  group('decideHoldKey', () {
    HoldKeyDecision decide({
      bool hasCtrlAltMeta = false,
      bool textFieldFocused = false,
      bool isVoiceAction = true,
    }) => decideHoldKey(
      hasCtrlAltMeta: hasCtrlAltMeta,
      textFieldFocused: textFieldFocused,
      isVoiceAction: isVoiceAction,
    );

    test('an unmodified voice key in a text field passes through', () {
      expect(
        decide(textFieldFocused: true),
        HoldKeyDecision.startAndPassThrough,
      );
    });

    test('everything else is consumed', () {
      expect(decide(), HoldKeyDecision.consume);
      expect(
        decide(textFieldFocused: true, hasCtrlAltMeta: true),
        HoldKeyDecision.consume,
      );
      expect(
        decide(textFieldFocused: true, isVoiceAction: false),
        HoldKeyDecision.consume,
      );
    });

    test('pass-through voice actions are the holds and voice toggles', () {
      expect(
        kPassThroughVoiceActions,
        containsAll(<KeybindAction>[
          KeybindAction.voicePushToTalk,
          KeybindAction.voicePushToTalkPriority,
          KeybindAction.voicePushToMute,
          KeybindAction.voiceToggleMute,
          KeybindAction.voiceToggleDeafen,
        ]),
      );
      expect(
        kPassThroughVoiceActions,
        isNot(contains(KeybindAction.voiceDeclineCall)),
      );
    });

    test('the transmit-mode toggle is not a pass-through action', () {
      // It can switch push-to-talk to an open mic, so its key stays
      // consumed in a text field.
      expect(
        kPassThroughVoiceActions,
        isNot(contains(KeybindAction.voiceToggleVad)),
      );
    });
  });

  test('releaseMouse releases mouse holds and keeps keyboard holds', () {
    final HeldActionTracker tracker = HeldActionTracker()
      ..press(KeybindAction.voicePushToTalk, mouseButton: 4)
      ..press(KeybindAction.voicePushToMute, key: PhysicalKeyboardKey.keyV);

    final List<HeldAction> released = tracker.releaseMouse();

    expect(released.map((HeldAction hold) => hold.action), <KeybindAction>[
      KeybindAction.voicePushToTalk,
    ]);
    expect(tracker.isHeld(KeybindAction.voicePushToMute), isTrue);
    expect(tracker.releaseMouse(), isEmpty);
  });
}
