import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_content.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_notification_tracker.dart'
    show kDesktopNotificationsPerChannel;
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/message_urgency_sdk.dart';

/// The stable notification id of the one notification kept for
/// [channelId].
int partyChannelToastId(String channelId) =>
    pushMessageNotificationId('party_channel_toast:$channelId');

/// Whether [event] is a direct message or names the player [uid]: the
/// [PartyUrgency.direct] tier, which pops the banner again. [highlighted]
/// is true when the message holds one of the player's highlight words
/// (lib/party/highlight_words), which counts as naming them.
bool partyToastIsDirect(
  MessageCreated event,
  String uid, {
  bool highlighted = false,
}) =>
    event.snapshot.isDm ||
    mentionsUserDirectly(event.event.message, uid) ||
    highlighted;

/// Whether snowflake [a] is at or before snowflake [b].
bool _snowflakeAtOrBefore(String a, String b) {
  if (a.length != b.length) {
    return a.length < b.length;
  }
  return a.compareTo(b) <= 0;
}

/// The one live notification of a channel.
class _LiveChannelToast {
  _LiveChannelToast({
    required this.id,
    required this.latestMessageId,
    required this.title,
    required this.body,
    required this.redacted,
  }) : messageIds = <String>{latestMessageId};

  final int id;
  final Set<String> messageIds;
  String latestMessageId;
  String title;
  String body;
  bool redacted;
}

/// Desktop message notifications, by channel.
///
/// With the collapse setting on (Windows), a channel has at most one notification,
/// under a stable id. The next ordinary message updates its text and count
/// in place, without a new banner; a direct message or @mention of the
/// player shows it again. An update cannot change the picture, so a server
/// channel's notification has no avatar: it would stay the first sender's
/// beside a later sender's name.
///
/// Otherwise each message has its own notification, at most
/// [kDesktopNotificationsPerChannel] per channel, as upstream.
///
/// One shared instance ([channelToastTrackerProvider]) serves the message
/// binding and the read-state clear ([LocalPushNotifications.cancelForChannel]).
class ChannelToastTracker {
  ChannelToastTracker({
    required this.collapseSetting,
    required this.moreLabel,
    LocalPushNotifications? notifications,
    this.perChannel = kDesktopNotificationsPerChannel,
  }) : _notifications = notifications ?? LocalPushNotifications();

  /// Reads the "One notification per channel" setting.
  final bool Function() collapseSetting;

  /// The third line for a number of earlier messages ("+2 more messages").
  final String Function(int count) moreLabel;

  final LocalPushNotifications _notifications;

  /// Per-message notifications kept per channel when not collapsing.
  final int perChannel;

  final Map<String, _LiveChannelToast> _live = <String, _LiveChannelToast>{};
  final Map<String, List<({String messageId, int id})>> _single =
      <String, List<({String messageId, int id})>>{};

  /// Whether new notifications are collapsed per channel: the setting is on
  /// and the platform can update a notification silently (Windows).
  bool get collapses =>
      defaultTargetPlatform == TargetPlatform.windows && collapseSetting();

  /// Shows the notification for [messageId] in [channelId], or folds it into
  /// the channel's live notification. [direct] pops the banner again;
  /// [redacted] content hides the sender and text, and a redacted
  /// notification stays redacted while it lives.
  Future<void> present({
    required String channelId,
    required String messageId,
    required DesktopMessageNotificationContent content,
    required Map<String, String> payload,
    required bool direct,
    required bool redacted,
    String? iconPath,
  }) async {
    if (!collapses) {
      await _presentSingle(
        channelId: channelId,
        messageId: messageId,
        content: content,
        payload: payload,
        iconPath: iconPath,
      );
      return;
    }
    // Direct messages are always shown again, with the right avatar.
    final String? avatarPath = content.guildId == null ? iconPath : null;
    final _LiveChannelToast? live = _live[channelId];
    if (live == null) {
      final _LiveChannelToast fresh = _LiveChannelToast(
        id: partyChannelToastId(channelId),
        latestMessageId: messageId,
        title: content.title,
        body: content.body,
        redacted: redacted,
      );
      // Claimed before the show is awaited, so a message arriving meanwhile
      // folds into it instead of showing a second banner.
      _live[channelId] = fresh;
      final bool shown = await _showBound(
        fresh,
        content: content,
        payload: payload,
        iconPath: avatarPath,
      );
      if (!shown && identical(_live[channelId], fresh)) {
        _live.remove(channelId);
      }
      return;
    }
    live
      ..messageIds.add(messageId)
      ..latestMessageId = messageId;
    if (!live.redacted || redacted) {
      live
        ..title = content.title
        ..body = content.body
        ..redacted = redacted;
    }
    if (!direct &&
        await _notifications.updateDesktopMessageBound(
          id: live.id,
          title: live.title,
          body: live.body,
          more: _more(live),
        )) {
      return;
    }
    // A direct message, or the notification is gone (the player dismissed
    // it): show it again, with the banner.
    await _showBound(
      live,
      content: content,
      payload: payload,
      iconPath: live.redacted ? null : avatarPath,
    );
  }

  String _more(_LiveChannelToast live) {
    final int earlier = live.messageIds.length - 1;
    return earlier > 0 ? moreLabel(earlier) : '';
  }

  Future<bool> _showBound(
    _LiveChannelToast live, {
    required DesktopMessageNotificationContent content,
    required Map<String, String> payload,
    String? iconPath,
  }) => _notifications.showDesktopMessageBound(
    id: live.id,
    title: live.title,
    subtitle: live.redacted ? null : content.subtitle,
    body: live.body,
    more: _more(live),
    payload: payload,
    iconPath: iconPath,
  );

  Future<void> _presentSingle({
    required String channelId,
    required String messageId,
    required DesktopMessageNotificationContent content,
    required Map<String, String> payload,
    String? iconPath,
  }) async {
    final int id = pushMessageNotificationId(messageId);
    final bool shown = await _notifications.showDesktopMessage(
      id: id,
      title: content.title,
      subtitle: content.subtitle,
      body: content.body,
      iconPath: iconPath,
      payload: payload,
    );
    if (!shown) {
      return;
    }
    final List<({String messageId, int id})> entries = _single.putIfAbsent(
      channelId,
      () => <({String messageId, int id})>[],
    )..add((messageId: messageId, id: id));
    final List<int> evicted = <int>[];
    while (entries.length > perChannel) {
      evicted.add(entries.removeAt(0).id);
    }
    if (evicted.isNotEmpty) {
      unawaited(_notifications.cancelIds(evicted));
    }
  }

  /// Forgets and returns the notification ids of [channelId]: all of them,
  /// or with [upToMessageId] those for messages read up to it (the live
  /// notification only when its newest message is read).
  List<int> takeChannel(String channelId, {String? upToMessageId}) {
    final List<int> ids = <int>[];
    final _LiveChannelToast? live = _live[channelId];
    if (live != null &&
        (upToMessageId == null ||
            _snowflakeAtOrBefore(live.latestMessageId, upToMessageId))) {
      _live.remove(channelId);
      ids.add(live.id);
    }
    final List<({String messageId, int id})>? entries = _single[channelId];
    if (entries != null) {
      entries.removeWhere((({String messageId, int id}) entry) {
        if (upToMessageId != null &&
            !_snowflakeAtOrBefore(entry.messageId, upToMessageId)) {
          return false;
        }
        ids.add(entry.id);
        return true;
      });
      if (entries.isEmpty) {
        _single.remove(channelId);
      }
    }
    return ids;
  }

  /// Forgets and returns the ids of notifications showing deleted
  /// [messageIds]. A live notification whose newest line was deleted, or
  /// whose messages are all gone, is removed; one that only lost earlier
  /// messages is updated silently so its "+N more" line stays true.
  List<int> takeMessages(String channelId, Iterable<String> messageIds) {
    final Set<String> deleted = messageIds.toSet();
    final List<int> ids = <int>[];
    final _LiveChannelToast? live = _live[channelId];
    if (live != null) {
      final int before = live.messageIds.length;
      live.messageIds.removeAll(deleted);
      if (live.messageIds.isEmpty || deleted.contains(live.latestMessageId)) {
        _live.remove(channelId);
        ids.add(live.id);
      } else if (live.messageIds.length != before) {
        unawaited(
          _notifications.updateDesktopMessageBound(
            id: live.id,
            title: live.title,
            body: live.body,
            more: _more(live),
          ),
        );
      }
    }
    final List<({String messageId, int id})>? entries = _single[channelId];
    if (entries != null) {
      entries.removeWhere((({String messageId, int id}) entry) {
        if (!deleted.contains(entry.messageId)) {
          return false;
        }
        ids.add(entry.id);
        return true;
      });
      if (entries.isEmpty) {
        _single.remove(channelId);
      }
    }
    return ids;
  }
}

/// The shared [ChannelToastTracker]. Building it also lets
/// [LocalPushNotifications.cancelForChannel] clear desktop notifications of
/// a channel read elsewhere (for example on the phone).
final Provider<ChannelToastTracker> channelToastTrackerProvider =
    Provider<ChannelToastTracker>((Ref ref) {
      final ChannelToastTracker tracker = ChannelToastTracker(
        collapseSetting: () =>
            ref.read(partySettingProvider(kPartyChannelToastCollapse)),
        moreLabel: (int count) => ref
            .read(appLocalizationsProvider)
            .partyDesktopAlertsMoreMessages(count),
      );
      final LocalPushNotifications notifications = LocalPushNotifications();
      final List<int> Function(String, {String? upToMessageId}) take =
          tracker.takeChannel;
      notifications.desktopChannelToastIds = take;
      ref.onDispose(() {
        if (identical(notifications.desktopChannelToastIds, take)) {
          notifications.desktopChannelToastIds = null;
        }
      });
      return tracker;
    }, name: 'channelToastTracker');
