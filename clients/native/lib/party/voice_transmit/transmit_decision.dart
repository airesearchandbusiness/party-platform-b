import 'package:flutter/foundation.dart';

/// How the microphone decides when to transmit.
///
/// This is the effective mode, which can differ from the stored preference:
/// push-to-talk with no usable key is [pushToTalkNoKey] (the gate stays
/// closed), and push-to-talk on a phone held as a touch device falls back to
/// [voiceActivity].
enum TransmitMode {
  /// The microphone transmits while voice activity says so.
  voiceActivity,

  /// The microphone transmits only while a push-to-talk key is held.
  pushToTalk,

  /// Push-to-talk is chosen but no key can open the gate, so the microphone
  /// stays closed (fail closed) until the player binds one.
  pushToTalkNoKey,
}

/// Whether [mode] is one of the push-to-talk modes.
bool isPushToTalkTransmitMode(TransmitMode mode) =>
    mode != TransmitMode.voiceActivity;

/// Whether this device is a touch-first device (a phone or tablet held by
/// touch), where push-to-talk falls back to voice activity.
///
/// Only a mobile OS qualifies. A touch or pen event on a Windows, macOS or
/// Linux desktop never turns push-to-talk into an open microphone.
bool isTouchPrimaryDevice({
  required TargetPlatform platform,
  required bool touchInput,
}) =>
    touchInput &&
    (platform == TargetPlatform.android || platform == TargetPlatform.iOS);

/// Whether the push-to-talk settings are shown: everywhere except on a
/// touch-first phone, so a tap on a touchscreen laptop does not hide them.
bool pushToTalkSettingsVisible({required bool touchInput}) =>
    !isTouchPrimaryDevice(
      platform: defaultTargetPlatform,
      touchInput: touchInput,
    );

/// Resolves the effective transmit mode.
///
/// [hasPttKey] and [hasPriorityKey] say whether the push-to-talk and the
/// priority push-to-talk actions have an active binding; either one counts
/// as a key.
TransmitMode resolveTransmitMode({
  required bool isPushToTalk,
  required bool hasPttKey,
  required bool hasPriorityKey,
  required bool touchPrimaryDevice,
}) {
  if (!isPushToTalk || touchPrimaryDevice) {
    return TransmitMode.voiceActivity;
  }
  if (hasPttKey || hasPriorityKey) {
    return TransmitMode.pushToTalk;
  }
  return TransmitMode.pushToTalkNoKey;
}

/// Whether the microphone gate is open.
///
/// Push-to-mute always closes it; push-to-talk with no key keeps it closed.
bool micGateOpen({
  required TransmitMode mode,
  required bool pttHeld,
  required bool pushToMuteHeld,
  required bool voiceActivityOpen,
}) {
  if (pushToMuteHeld) {
    return false;
  }
  return switch (mode) {
    TransmitMode.voiceActivity => voiceActivityOpen,
    TransmitMode.pushToTalk => pttHeld,
    TransmitMode.pushToTalkNoKey => false,
  };
}
