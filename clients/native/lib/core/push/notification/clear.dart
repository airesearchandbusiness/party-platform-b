import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_service.dart';
import 'package:fluxer_app/core/badge/push_badge_count_parser.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';

final class PushNotificationClear {
  PushNotificationClear._();

  static const MethodChannel _androidChannel = MethodChannel(
    'fluxer_app/android_notifications',
  );
  static const MethodChannel _appleChannel = MethodChannel(
    'fluxer_app/apple_push',
  );

  /// The message each account has read each channel up to, by its tag.
  static final Map<String, String> _androidClearedThrough = <String, String>{};

  /// Set by tests to take the Android path on another system.
  @visibleForTesting
  static bool? debugIsAndroid;

  static bool get _isAndroid => debugIsAndroid ?? Platform.isAndroid;

  static Future<void> handleClearPayload(Map<String, String> payload) async {
    final String? channelId = resolvePushChannelId(payload);
    if (channelId != null) {
      await cancelForChannel(
        channelId,
        userId: payload['target_user_id'],
        upToMessageId: _nonEmpty(payload['message_id']),
      );
    }
    final int? badgeCount = parsePushBadgeCount(payload);
    if (badgeCount != null) {
      await AppIconBadgeService.update(badgeCount);
    }
  }

  /// Clears a channel's notifications, up to a message when one is given.
  /// [userId] is the account that read or lost the channel: another account
  /// on the same Android phone keeps its own notification.
  static Future<void> cancelForChannel(
    String channelId, {
    required String? userId,
    String? upToMessageId,
  }) async {
    if (channelId.isEmpty) {
      return;
    }
    final String? readThrough = _nonEmpty(upToMessageId);
    if (_isAndroid) {
      final String tag = buildAccountChannelTag(channelId, userId);
      if (readThrough == null) {
        _androidClearedThrough.remove(tag);
      } else if (_androidClearIsCovered(tag, readThrough)) {
        return;
      } else {
        _androidClearedThrough[tag] = readThrough;
      }
    }
    await LocalPushNotifications().cancelForChannel(
      channelId,
      userId: userId,
      upToMessageId: readThrough,
    );
    if (_isAndroid) {
      await _cancelAndroidSystemNotifications(
        channelId,
        userId: userId,
        upToMessageId: readThrough,
      );
    }
    if (Platform.isIOS) {
      await _cancelIosDeliveredNotifications(
        channelId,
        upToMessageId: readThrough,
      );
    }
  }

  static Future<void> removeMessages(
    String channelId,
    List<String> messageIds,
  ) async {
    if (channelId.isEmpty || messageIds.isEmpty) {
      return;
    }
    if (_isAndroid) {
      await LocalPushNotifications().removeMessagesForChannel(
        channelId,
        messageIds.toSet(),
      );
      await _invokeNotificationMethod(
        _androidChannel,
        'cancelMessages',
        channelId,
        messageIds,
      );
    }
    if (Platform.isIOS) {
      await _invokeNotificationMethod(
        _appleChannel,
        'removeDeliveredNotificationsForMessages',
        channelId,
        messageIds,
      );
    }
  }

  static Future<void> _invokeNotificationMethod(
    MethodChannel channel,
    String method,
    String channelId,
    List<String> messageIds,
  ) async {
    try {
      await channel.invokeMethod<Object?>(method, <String, Object>{
        'channelId': channelId,
        'messageIds': messageIds,
      });
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] $method failed: $e\n$st');
      }
    }
  }

  static bool _androidClearIsCovered(String tag, String readThrough) {
    final String? cleared = _androidClearedThrough[tag];
    return cleared != null && pushMessageIsCoveredByAck(readThrough, cleared);
  }

  static bool isAckedOnAndroid(
    String? channelId,
    String? messageId, {
    required String? userId,
  }) {
    final String? cleared = channelId == null
        ? null
        : _androidClearedThrough[buildAccountChannelTag(channelId, userId)];
    return cleared != null &&
        messageId != null &&
        pushMessageIsCoveredByAck(messageId, cleared);
  }

  /// Takes the notifications of a removed account off an Android phone.
  static Future<void> forgetAccount(String userId) async {
    _androidClearedThrough.removeWhere(
      (String tag, _) => isConversationTagOfAccount(tag, userId),
    );
    await LocalPushNotifications().forgetAccount(userId);
  }

  static Future<void> clearAllDelivered() async {
    _androidClearedThrough.clear();
    await LocalPushNotifications().cancelAll();
    if (_isAndroid) {
      await _cancelAllAndroidSystemNotifications();
    }
    if (Platform.isIOS) {
      await _removeAllIosDeliveredNotifications();
    }
  }

  static Future<void> _cancelAllAndroidSystemNotifications() async {
    try {
      await _androidChannel.invokeMethod<Object?>('cancelAll');
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] Android cancelAll failed: $e\n$st');
      }
    }
  }

  static Future<void> _removeAllIosDeliveredNotifications() async {
    try {
      await _appleChannel.invokeMethod<Object?>(
        'removeAllDeliveredNotifications',
      );
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint(
          '[PushNotificationClear] iOS removeAllDelivered failed: $e\n$st',
        );
      }
    }
  }

  static Future<void> cancelForPayload(Map<String, String> payload) async {
    final String? channelId = resolvePushChannelId(payload);
    if (channelId != null) {
      await cancelForChannel(
        channelId,
        userId: payload['target_user_id'],
        upToMessageId: _nonEmpty(payload['message_id']),
      );
      return;
    }
    await LocalPushNotifications().cancelForPayload(payload);
  }

  static Future<void> _cancelAndroidSystemNotifications(
    String channelId, {
    required String? userId,
    String? upToMessageId,
  }) async {
    try {
      await _androidChannel.invokeMethod<Object?>(
        'cancelForChannel',
        <String, String>{
          'channelId': channelId,
          'messageId': ?upToMessageId,
          'userId': ?userId,
        },
      );
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] Android cancel failed: $e\n$st');
      }
    }
  }

  static Future<void> _cancelIosDeliveredNotifications(
    String channelId, {
    String? upToMessageId,
  }) async {
    try {
      await _appleChannel.invokeMethod<Object?>(
        'removeDeliveredNotificationsForChannel',
        <String, String>{'channelId': channelId, 'messageId': ?upToMessageId},
      );
    } on MissingPluginException {
      return;
    } on PlatformException catch (e, st) {
      if (kDebugMode) {
        debugPrint('[PushNotificationClear] iOS cancel failed: $e\n$st');
      }
    }
  }
}

String? _nonEmpty(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return value;
}
