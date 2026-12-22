// One "remind me" for a time in a message, and when it fires. Pure.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';

/// The longest channel label kept with a reminder, in UTF-16 units.
const int kPlayReminderLabelMax = 100;

/// How long before the start a reminder comes.
const int kPlayReminderLeadSeconds = 10 * 60;

/// Closer than this, a reminder would come as the player presses it.
const int kPlayReminderMinimumSeconds = 60;

/// A reminder the player set on a time in a message. Holds no message text.
@immutable
class PlayReminder {
  PlayReminder({
    required this.channelId,
    required this.messageId,
    required this.targetUnix,
    required this.fireAtUnix,
    this.guildId,
    String channelLabel = '',
    this.notified = false,
  }) : channelLabel = _capLabel(channelLabel);

  /// Reads one stored entry; null when any part has the wrong shape.
  static PlayReminder? fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
    final Object? channelId = json['channelId'];
    final Object? messageId = json['messageId'];
    final Object? guildId = json['guildId'];
    final Object? channelLabel = json['channelLabel'];
    final Object? targetUnix = json['targetUnix'];
    final Object? fireAtUnix = json['fireAtUnix'];
    final Object? notified = json['notified'];
    if (channelId is! String ||
        channelId.isEmpty ||
        messageId is! String ||
        messageId.isEmpty ||
        guildId is! String? ||
        (guildId != null && guildId.isEmpty) ||
        channelLabel is! String ||
        targetUnix is! int ||
        targetUnix <= 0 ||
        fireAtUnix is! int ||
        fireAtUnix <= 0 ||
        fireAtUnix > targetUnix ||
        notified is! bool) {
      return null;
    }
    return PlayReminder(
      channelId: channelId,
      messageId: messageId,
      guildId: guildId,
      channelLabel: channelLabel,
      targetUnix: targetUnix,
      fireAtUnix: fireAtUnix,
      notified: notified,
    );
  }

  final String channelId;
  final String messageId;

  /// Null for a direct message or a group.
  final String? guildId;

  /// The channel or person as shown when the reminder was set.
  final String channelLabel;

  /// When the session starts, in Unix seconds.
  final int targetUnix;

  /// When to remind, in Unix seconds.
  final int fireAtUnix;

  /// Whether a system notification was shown for it.
  final bool notified;

  /// One reminder per time and message.
  String get id => playReminderId(messageId, targetUnix);

  PlayReminder asNotified() => PlayReminder(
    channelId: channelId,
    messageId: messageId,
    guildId: guildId,
    channelLabel: channelLabel,
    targetUnix: targetUnix,
    fireAtUnix: fireAtUnix,
    notified: true,
  );

  LocalSettingJson toJson() => <String, Object?>{
    'channelId': channelId,
    'messageId': messageId,
    'guildId': guildId,
    'channelLabel': channelLabel,
    'targetUnix': targetUnix,
    'fireAtUnix': fireAtUnix,
    'notified': notified,
  };

  @override
  bool operator ==(Object other) =>
      other is PlayReminder &&
      other.channelId == channelId &&
      other.messageId == messageId &&
      other.guildId == guildId &&
      other.channelLabel == channelLabel &&
      other.targetUnix == targetUnix &&
      other.fireAtUnix == fireAtUnix &&
      other.notified == notified;

  @override
  int get hashCode => Object.hash(
    channelId,
    messageId,
    guildId,
    channelLabel,
    targetUnix,
    fireAtUnix,
    notified,
  );

  // No ids or names: this may end up in a log.
  @override
  String toString() =>
      'PlayReminder(target: $targetUnix, fireAt: $fireAtUnix, '
      'notified: $notified)';
}

String playReminderId(String messageId, int targetUnix) =>
    '$messageId:$targetUnix';

String _capLabel(String label) {
  if (label.length <= kPlayReminderLabelMax) {
    return label;
  }
  final int last = label.codeUnitAt(kPlayReminderLabelMax - 1);
  final bool splitsPair = last >= 0xD800 && last <= 0xDBFF;
  return label.substring(
    0,
    splitsPair ? kPlayReminderLabelMax - 1 : kPlayReminderLabelMax,
  );
}

/// When a reminder for a session would come. `atStart` is true when the
/// session is too close for the usual lead.
typedef PlayReminderPlan = ({int fireAtUnix, bool atStart});

/// The plan for a session at [targetUnix], or null when it is about to start
/// or over and no reminder makes sense.
PlayReminderPlan? planReminder({
  required int targetUnix,
  required int nowUnix,
}) {
  final int left = targetUnix - nowUnix;
  if (left > kPlayReminderLeadSeconds) {
    return (fireAtUnix: targetUnix - kPlayReminderLeadSeconds, atStart: false);
  }
  if (left >= kPlayReminderMinimumSeconds) {
    return (fireAtUnix: targetUnix, atStart: true);
  }
  return null;
}
