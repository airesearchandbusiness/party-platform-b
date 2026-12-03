import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

TransmitMode _mode({
  bool isPushToTalk = true,
  bool hasPttKey = false,
  bool hasPriorityKey = false,
  bool touchPrimaryDevice = false,
}) => resolveTransmitMode(
  isPushToTalk: isPushToTalk,
  hasPttKey: hasPttKey,
  hasPriorityKey: hasPriorityKey,
  touchPrimaryDevice: touchPrimaryDevice,
);

bool _gate(
  TransmitMode mode, {
  bool pttHeld = false,
  bool pushToMuteHeld = false,
  bool voiceActivityOpen = true,
}) => micGateOpen(
  mode: mode,
  pttHeld: pttHeld,
  pushToMuteHeld: pushToMuteHeld,
  voiceActivityOpen: voiceActivityOpen,
);

void main() {
  group('resolveTransmitMode', () {
    test('voice activity when push-to-talk is off', () {
      expect(
        _mode(isPushToTalk: false, hasPttKey: true),
        TransmitMode.voiceActivity,
      );
    });

    test('push-to-talk with no key fails closed', () {
      final TransmitMode mode = _mode();
      expect(mode, TransmitMode.pushToTalkNoKey);
      expect(_gate(mode), isFalse);
      expect(_gate(mode, pttHeld: true), isFalse);
    });

    test('a priority key alone counts as a key', () {
      expect(_mode(hasPriorityKey: true), TransmitMode.pushToTalk);
    });

    test('a push-to-talk key gives push-to-talk', () {
      expect(_mode(hasPttKey: true), TransmitMode.pushToTalk);
    });

    test('a touch event on a desktop keeps push-to-talk', () {
      final bool touchPrimary = isTouchPrimaryDevice(
        platform: TargetPlatform.windows,
        touchInput: true,
      );
      expect(touchPrimary, isFalse);
      expect(
        _mode(hasPttKey: true, touchPrimaryDevice: touchPrimary),
        TransmitMode.pushToTalk,
      );
    });

    test('a touch-primary phone falls back to voice activity', () {
      for (final TargetPlatform platform in <TargetPlatform>[
        TargetPlatform.android,
        TargetPlatform.iOS,
      ]) {
        final bool touchPrimary = isTouchPrimaryDevice(
          platform: platform,
          touchInput: true,
        );
        expect(touchPrimary, isTrue, reason: platform.name);
        expect(
          _mode(hasPttKey: true, touchPrimaryDevice: touchPrimary),
          TransmitMode.voiceActivity,
          reason: platform.name,
        );
      }
    });

    test('a phone used with a keyboard and mouse keeps push-to-talk', () {
      expect(
        isTouchPrimaryDevice(
          platform: TargetPlatform.android,
          touchInput: false,
        ),
        isFalse,
      );
    });
  });

  group('micGateOpen', () {
    test('push-to-talk opens only while held', () {
      expect(_gate(TransmitMode.pushToTalk), isFalse);
      expect(_gate(TransmitMode.pushToTalk, pttHeld: true), isTrue);
    });

    test('voice activity follows the activity gate', () {
      expect(_gate(TransmitMode.voiceActivity), isTrue);
      expect(
        _gate(TransmitMode.voiceActivity, voiceActivityOpen: false),
        isFalse,
      );
    });

    test('push-to-mute held closes every mode', () {
      for (final TransmitMode mode in TransmitMode.values) {
        expect(
          _gate(mode, pttHeld: true, pushToMuteHeld: true),
          isFalse,
          reason: mode.name,
        );
      }
    });
  });

  test('isPushToTalkTransmitMode', () {
    expect(isPushToTalkTransmitMode(TransmitMode.voiceActivity), isFalse);
    expect(isPushToTalkTransmitMode(TransmitMode.pushToTalk), isTrue);
    expect(isPushToTalkTransmitMode(TransmitMode.pushToTalkNoKey), isTrue);
  });
}
