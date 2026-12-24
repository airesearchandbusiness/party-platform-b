import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';

/// At most this many message reminders per account.
const int kMessageRemindersMax = 25;

/// How long a reminder the player was told about stays in the list, counted
/// from its due time.
const Duration kMessageReminderKeepShown = Duration(days: 7);

const int _kVersion = 1;

/// The largest time a [DateTime] can hold, in milliseconds.
const int _kMaxEpochMs = 8640000000000000;

/// What makes a reminder due.
enum MessageReminderTrigger {
  /// A moment the player chose.
  time,

  /// A detected full-screen game is no longer in front.
  afterGame,
}

/// How far a reminder has come. Only ever moves forward.
enum MessageReminderStage {
  /// Not told yet.
  waiting,

  /// A system notification was shown. The player may not have seen it:
  /// Windows can hold one back during a game.
  notified,

  /// Told inside Party. Stays listed until it is opened or removed.
  shown,
}

/// One message to come back to. Holds ids and times only: no text, author or
/// channel name is stored.
@immutable
final class MessageReminder {
  const MessageReminder({
    required this.channelId,
    required this.messageId,
    required this.guildId,
    required this.trigger,
    required this.dueAtMs,
    required this.createdAtMs,
    this.stage = MessageReminderStage.waiting,
  });

  /// Reads one stored item; null when anything about it does not fit.
  static MessageReminder? fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
    final String? channelId = _id(json['channelId']);
    final String? messageId = _id(json['messageId']);
    final Object? guild = json['guildId'];
    final String? guildId = _id(guild);
    final MessageReminderTrigger? trigger = MessageReminderTrigger.values
        .asNameMap()[json['trigger']];
    final MessageReminderStage? stage = MessageReminderStage.values
        .asNameMap()[json['stage']];
    final int? dueAtMs = _time(json['dueAtMs']);
    final int? createdAtMs = _time(json['createdAtMs']);
    if (channelId == null ||
        messageId == null ||
        (guild != null && guildId == null) ||
        trigger == null ||
        stage == null ||
        dueAtMs == null ||
        createdAtMs == null) {
      return null;
    }
    return MessageReminder(
      channelId: channelId,
      messageId: messageId,
      guildId: guildId,
      trigger: trigger,
      dueAtMs: dueAtMs,
      createdAtMs: createdAtMs,
      stage: stage,
    );
  }

  static String? _id(Object? value) =>
      value is String && isMessageReminderId(value) ? value : null;

  static int? _time(Object? value) =>
      value is int && value > 0 && value <= _kMaxEpochMs ? value : null;

  final String channelId;

  /// Also the reminder's own key: a message has at most one.
  final String messageId;

  /// Null for a direct message.
  final String? guildId;
  final MessageReminderTrigger trigger;

  /// When it is due. For [MessageReminderTrigger.afterGame], when it is due
  /// even if no end of a game was seen.
  final int dueAtMs;
  final int createdAtMs;
  final MessageReminderStage stage;

  /// Tells this reminder from an earlier or later one on the same message.
  String get instanceKey => '$messageId|$createdAtMs';

  MessageReminder copyWith({MessageReminderStage? stage}) => MessageReminder(
    channelId: channelId,
    messageId: messageId,
    guildId: guildId,
    trigger: trigger,
    dueAtMs: dueAtMs,
    createdAtMs: createdAtMs,
    stage: stage ?? this.stage,
  );

  LocalSettingJson toJson() => <String, Object?>{
    'channelId': channelId,
    'messageId': messageId,
    'guildId': ?guildId,
    'trigger': trigger.name,
    'dueAtMs': dueAtMs,
    'createdAtMs': createdAtMs,
    'stage': stage.name,
  };

  @override
  bool operator ==(Object other) =>
      other is MessageReminder &&
      other.channelId == channelId &&
      other.messageId == messageId &&
      other.guildId == guildId &&
      other.trigger == trigger &&
      other.dueAtMs == dueAtMs &&
      other.createdAtMs == createdAtMs &&
      other.stage == stage;

  @override
  int get hashCode => Object.hash(
    channelId,
    messageId,
    guildId,
    trigger,
    dueAtMs,
    createdAtMs,
    stage,
  );

  // Without the ids, which must not reach a log.
  @override
  String toString() =>
      'MessageReminder(${trigger.name}, ${stage.name}, $dueAtMs)';
}

final RegExp _idPattern = RegExp(r'^[0-9]{1,20}$');

/// Whether [value] looks like a message, channel, server or user id.
bool isMessageReminderId(String value) => _idPattern.hasMatch(value);

/// The reminders of one account on this device:
/// `{"v": 1, "items": [...]}`.
const AccountSettingKey<LocalSettingJson> kPartyMessageRemindersKey =
    AccountSettingKey<LocalSettingJson>(
      'party_message_reminders',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

/// Reads a stored list, the earliest first. Items that do not fit, and
/// further items for the same message, are dropped one by one; a version
/// this build does not know reads as empty.
List<MessageReminder> decodeMessageReminders(LocalSettingJson json) {
  final Object? items = json['items'];
  if (json['v'] != _kVersion || items is! List<Object?>) {
    return const <MessageReminder>[];
  }
  final Map<String, MessageReminder> byId = <String, MessageReminder>{};
  for (final Object? item in items) {
    final MessageReminder? reminder = MessageReminder.fromJson(item);
    if (reminder != null) {
      byId.putIfAbsent(reminder.messageId, () => reminder);
    }
  }
  return sortMessageReminders(byId.values.take(kMessageRemindersMax));
}

LocalSettingJson encodeMessageReminders(Iterable<MessageReminder> reminders) =>
    <String, Object?>{
      'v': _kVersion,
      'items': <Object?>[
        for (final MessageReminder reminder in reminders) reminder.toJson(),
      ],
    };

/// [reminders] by due time.
List<MessageReminder> sortMessageReminders(
  Iterable<MessageReminder> reminders,
) => List<MessageReminder>.unmodifiable(
  reminders.toList()..sort((MessageReminder a, MessageReminder b) {
    final int byDue = a.dueAtMs.compareTo(b.dueAtMs);
    return byDue != 0 ? byDue : a.messageId.compareTo(b.messageId);
  }),
);

/// [reminders] without those the player was told about long ago. One the
/// player was not surely told about is never dropped.
List<MessageReminder> pruneMessageReminders(
  List<MessageReminder> reminders, {
  required int nowMs,
}) => List<MessageReminder>.unmodifiable(
  reminders.where(
    (MessageReminder reminder) =>
        reminder.stage != MessageReminderStage.shown ||
        nowMs - reminder.dueAtMs < kMessageReminderKeepShown.inMilliseconds,
  ),
);
