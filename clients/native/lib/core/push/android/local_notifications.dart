import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluxer_app/core/badge/push_badge_count_parser.dart';
import 'package:fluxer_app/core/desktop/windows/windows_app_identity.dart';
import 'package:fluxer_app/core/push/android/channels.dart';
import 'package:fluxer_app/core/push/android/conversation/history.dart';
import 'package:fluxer_app/core/push/android/conversation/identity.dart';
import 'package:fluxer_app/core/push/android/conversation/messaging_style.dart';
import 'package:fluxer_app/core/push/android/media/cache.dart';
import 'package:fluxer_app/core/push/android/media/instance_urls.dart';
import 'package:fluxer_app/core/push/android/notification_bridge.dart';
import 'package:fluxer_app/core/push/android/reply_bridge.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/push/notification/ids.dart'
    show
        kLocalNotificationMessageIdKey,
        pushGroupSummaryNotificationId,
        pushMessageNotificationId,
        pushNotificationCancelIds;
import 'package:fluxer_app/core/push/notification/localization.dart';
import 'package:fluxer_app/core/push/notification/mark_read.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/core/push/notification/reply.dart';
import 'package:fluxer_app/core/push/notification/reply_background.dart';
import 'package:fluxer_app/core/push/notification/sound.dart';
import 'package:fluxer_app/core/push/notification/sound_settings.dart';
import 'package:fluxer_app/core/push/notification/time.dart';
import 'package:fluxer_app/core/push/push_message.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';
import 'package:fluxer_app/party/push_sounds/party_push_android.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_policy.dart';

export 'package:fluxer_app/core/push/android/channels.dart'
    show androidPushChannelId;

const String _kReplyFailedNotificationTag = 'fluxer_reply_failed';
const int _kMarkReadFailedNotificationId = 900002;
const String _kMarkReadFailedNotificationTag = 'fluxer_mark_read_failed';
const Duration _kPushMediaWait = Duration(seconds: 4);

// Party: data-binding names in a Windows message notification.
const String _kPartyToastTitleBinding = 'partyTitle';
const String _kPartyToastBodyBinding = 'partyBody';
const String _kPartyToastMoreBinding = 'partyMore';

final class LocalPushNotifications {
  factory LocalPushNotifications() => _instance;
  LocalPushNotifications._();
  static final LocalPushNotifications _instance = LocalPushNotifications._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  bool _launchDispatched = false;
  Future<bool>? _initializing;
  Future<void> _publishTail = Future<void>.value();

  /// How often each account was removed while Party ran, so a push that was
  /// still loading then is not shown afterwards.
  final Map<String, int> _accountRemovals = <String, int>{};
  void Function(String? payloadJson)? _onNotificationTap;

  /// Party: receives Answer, Decline and clicks on a desktop call
  /// notification. Never routed through the tap handler.
  void Function(PartyCallToastResponse response)? onDesktopCallAction;

  /// Party: returns, and forgets, the ids of the desktop message
  /// notifications of a channel read up to a message (all of them when
  /// null), so [cancelForChannel] clears them on desktop too.
  List<int> Function(String channelId, {String? upToMessageId})?
  desktopChannelToastIds;

  Future<String?> peekLaunchPayload() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return null;
    }
    final bool ready = await _initializePlugin();
    if (!ready) {
      return null;
    }
    return await _readLaunchPayloadJson();
  }

  Future<bool> ensureInitialized({
    void Function(String? payloadJson)? onNotificationTap,
  }) async {
    if (onNotificationTap != null) {
      _onNotificationTap = onNotificationTap;
    }
    final bool ready = await _initializePlugin();
    if (!ready) {
      return false;
    }
    if (_launchDispatched || _onNotificationTap == null) {
      return true;
    }
    _launchDispatched = true;
    try {
      final String? payload = await _readLaunchPayloadJson();
      if (payload != null) {
        _onNotificationTap?.call(payload);
      }
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] launch payload: $e\n$st');
      }
    }
    return true;
  }

  Future<bool> _initializePlugin() {
    if (_initialized) {
      return Future<bool>.value(true);
    }
    final Future<bool>? inFlight = _initializing;
    if (inFlight != null) {
      return inFlight;
    }
    final Future<bool> run = _initializePluginOnce();
    _initializing = run;
    return run.whenComplete(() {
      if (identical(_initializing, run)) {
        _initializing = null;
      }
    });
  }

  Future<bool> _initializePluginOnce() async {
    try {
      const DarwinInitializationSettings darwin = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      final InitializationSettings settings = InitializationSettings(
        android: defaultTargetPlatform == TargetPlatform.android
            ? const AndroidInitializationSettings(kAndroidPushNotificationIcon)
            : null,
        iOS: defaultTargetPlatform == TargetPlatform.iOS ? darwin : null,
        macOS: defaultTargetPlatform == TargetPlatform.macOS ? darwin : null,
        linux: defaultTargetPlatform == TargetPlatform.linux
            ? const LinuxInitializationSettings(defaultActionName: 'Open')
            : null,
        windows: defaultTargetPlatform == TargetPlatform.windows
            ? WindowsInitializationSettings(
                appName: windowsAppDisplayName(),
                appUserModelId: windowsAppUserModelId(),
                guid: windowsNotificationActivatorGuid(),
                iconPath: windowsNotificationIconPath(),
              )
            : null,
      );
      final bool? ok = await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: _onNotificationResponse,
        onDidReceiveBackgroundNotificationResponse:
            pushNotificationReplyBackground,
      );
      _initialized = ok ?? false;
      if (!_initialized) {
        return false;
      }
      if (defaultTargetPlatform == TargetPlatform.android) {
        try {
          await _ensureAndroidChannels();
        } on Object catch (e, st) {
          if (kDebugMode) {
            debugPrint('[LocalPushNotifications] channel: $e\n$st');
          }
        }
      }
    } on Object {
      _initialized = false;
      return false;
    }
    return _initialized;
  }

  Future<void> _ensureAndroidChannels() async {
    final AndroidFlutterLocalNotificationsPlugin? android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) {
      return;
    }
    await loadPushNotificationLocale();
    final FluxerLocalizations l10n = pushNotificationLocalizations();
    await android.createNotificationChannel(
      AndroidNotificationChannel(
        kAndroidPushMessageChannelId,
        l10n.notificationChannelMessages,
        description: l10n.notificationChannelDescription,
        importance: Importance.high,
        sound: kPushNotificationMessageAndroidSound,
      ),
    );
    await android.createNotificationChannel(
      AndroidNotificationChannel(
        kAndroidPushDirectMessageChannelId,
        l10n.notificationChannelDirectMessages,
        description: l10n.notificationChannelDescription,
        importance: Importance.high,
        sound: kPushNotificationDirectMessageAndroidSound,
      ),
    );
    await android.createNotificationChannel(
      AndroidNotificationChannel(
        kAndroidPushForumThreadCreatedChannelId,
        l10n.notificationChannelForumPosts,
        description: l10n.notificationChannelDescription,
        importance: Importance.high,
        sound: kPushNotificationMessageAndroidSound,
      ),
    );
    await android.createNotificationChannel(
      AndroidNotificationChannel(
        kAndroidPushSilentMessageChannelId,
        l10n.notificationChannelMessagesSilent,
        description: l10n.notificationChannelDescription,
        importance: Importance.high,
        playSound: false,
      ),
    );
    await android.createNotificationChannel(
      AndroidNotificationChannel(
        kAndroidPushSilentDirectMessageChannelId,
        l10n.notificationChannelDirectMessagesSilent,
        description: l10n.notificationChannelDescription,
        importance: Importance.high,
        playSound: false,
      ),
    );
    // Party: the DM and mention channels with Party's sounds; never throws,
    // so it cannot hide upstream's channels.
    await setUpPartyAndroidPushChannels(android, l10n);
  }

  void _onNotificationResponse(NotificationResponse response) {
    if (isPushNotificationActionId(response.actionId)) {
      return;
    }
    final PartyCallToastResponse? call =
        parsePartyCallToastArguments(response.actionId) ??
        parsePartyCallToastArguments(response.payload);
    if (call != null) {
      onDesktopCallAction?.call(call);
      return;
    }
    _onNotificationTap?.call(response.payload);
  }

  Future<void> _attachAndroidReply({
    required int id,
    required String? tag,
    required Map<String, String> payload,
  }) async {
    final AndroidNotificationReplyTarget? target =
        androidNotificationReplyTarget(payload);
    if (target == null) {
      return;
    }
    await attachAndroidNotificationReply(
      id: id,
      tag: tag,
      channelId: target.channelId,
      messageId: target.messageId,
      userId: target.userId,
      payload: jsonEncode(payload),
      title: pushReplyActionTitle(),
      hint: pushReplyHint(),
      failureTitle: pushNotificationLocalizations().notificationChannelMessages,
      failureBody: pushReplyFailedBody(),
      markReadTitle: pushMarkReadActionTitle(),
      markReadFailureBody: pushMarkReadFailedBody(),
      replyMention: await resolvePushReplyMention(payload),
    );
  }

  /// Shows the [text] that could not be sent, so it is not lost, and opens
  /// the channel of [payload] when tapped. Each text has its own notice.
  Future<void> showReplyFailed({
    required Map<String, String> payload,
    required String text,
  }) => _showActionFailed(
    id: pushMessageNotificationId(
      'reply_failed:${resolvePushConversationTag(payload)}:$text',
    ),
    tag: _kReplyFailedNotificationTag,
    body: '${pushReplyFailedBody()}\n$text',
    payload: payload,
  );

  Future<void> showMarkReadFailed() => _showActionFailed(
    id: _kMarkReadFailedNotificationId,
    tag: _kMarkReadFailedNotificationTag,
    body: pushMarkReadFailedBody(),
  );

  Future<void> _showActionFailed({
    required int id,
    required String tag,
    required String body,
    Map<String, String>? payload,
  }) async {
    if (!_initialized) {
      final bool ready = await ensureInitialized();
      if (!ready) {
        return;
      }
    }
    final FluxerLocalizations l10n = pushNotificationLocalizations();
    try {
      await _plugin.show(
        id: id,
        title: l10n.notificationChannelMessages,
        body: body,
        payload: payload == null ? null : jsonEncode(payload),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            kAndroidPushMessageChannelId,
            l10n.notificationChannelMessages,
            channelDescription: l10n.notificationChannelDescription,
            icon: kAndroidPushNotificationIcon,
            color: kAndroidPushAccentColor,
            playSound: false,
            enableVibration: false,
            silent: true,
            tag: tag,
          ),
          iOS: const DarwinNotificationDetails(
            presentSound: false,
            presentBanner: true,
            presentList: true,
          ),
        ),
      );
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] action failed notice: $e\n$st');
      }
    }
  }

  Future<String?> _readLaunchPayloadJson() async {
    final NotificationAppLaunchDetails? details = await _plugin
        .getNotificationAppLaunchDetails();
    final NotificationResponse? response = details?.notificationResponse;
    if (details == null ||
        !details.didNotificationLaunchApp ||
        response == null ||
        isPushNotificationActionId(response.actionId) ||
        parsePartyCallToastArguments(response.actionId) != null ||
        parsePartyCallToastArguments(response.payload) != null) {
      return null;
    }
    final String? payload = response.payload;
    if (payload == null || payload.isEmpty) {
      return null;
    }
    return payload;
  }

  Future<void> showPushMessage(PushMessage message) async {
    final int? accountRemovals =
        _accountRemovals[message.payload['target_user_id']];
    if (!_initialized) {
      final bool ready = await ensureInitialized();
      if (!ready) {
        if (kDebugMode) {
          debugPrint('[LocalPushNotifications] show skipped: not initialized');
        }
        return;
      }
    }
    await loadPushNotificationLocale();
    final FluxerLocalizations l10n = pushNotificationLocalizations();
    final String title = message.title ?? l10n.notificationChannelMessages;
    final String body = (message.body != null && message.body!.isNotEmpty)
        ? message.body!
        : l10n.notificationNewMessageFallback;
    final Map<String, String> enrichedPayload = enrichPushPayload(
      message.payload,
    );
    if (defaultTargetPlatform == TargetPlatform.android) {
      await _showAndroidConversationPush(
        messageId: message.id,
        title: title,
        body: body,
        payload: enrichedPayload,
        alert: true,
        accountRemovals: accountRemovals,
      );
      return;
    }
    final int id = pushMessageNotificationId(message.id);
    final int? badgeCount = parsePushBadgeCount(message.payload);
    final NotificationDetails details = await _notificationDetailsForPlatform(
      title: title,
      body: body,
      badgeCount: badgeCount,
      payload: enrichedPayload,
    );
    final Map<String, String> payloadWithMessageId = Map<String, String>.from(
      enrichedPayload,
    );
    payloadWithMessageId[kLocalNotificationMessageIdKey] = message.id;
    final String payloadJson = jsonEncode(payloadWithMessageId);
    try {
      await _plugin.show(
        id: id,
        title: title,
        body: await _bodyForServer(body),
        notificationDetails: details,
        payload: payloadJson,
      );
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] show failed: $e\n$st');
      }
    }
  }

  Future<void> _showAndroidConversationPush({
    required String messageId,
    required String title,
    required String body,
    required Map<String, String> payload,
    required bool alert,
    required int? accountRemovals,
  }) async {
    final String? conversationTag = resolvePushConversationTag(payload);
    if (conversationTag == null || conversationTag.isEmpty) {
      return;
    }
    final String? userId = payload['target_user_id'];
    final int? badgeCount = parsePushBadgeCount(payload);
    final int? whenMillis = resolvePushNotificationWhenMillis(
      Map<String, String>.from(payload)
        ..[kLocalNotificationMessageIdKey] = messageId,
    );
    final PushConversationContext context = await loadPushConversationContext(
      payload,
      title: title,
    );
    final PushMediaInstanceUrls mediaEndpoints = context.endpoints;
    final List<String?> media = await Future.wait<String?>(<Future<String?>>[
      _downloadOptional(
        pushAuthorAvatarUrl(payload, endpoints: mediaEndpoints),
        downloadPushNotificationAvatar,
      ),
      _downloadOptional(
        pushAttachmentImageUrl(payload, endpoints: mediaEndpoints),
        downloadPushNotificationImage,
      ),
      _downloadOptional(
        pushConversationIconDownloadUrl(
          context.identity.iconUrl,
          endpoints: mediaEndpoints,
        ),
        downloadPushNotificationAvatar,
      ),
    ]);
    final String senderName = resolvePushSenderName(title);
    final PushConversationLine line = PushConversationLine(
      messageId: messageId,
      senderName: senderName,
      senderKey: resolvePushSenderKey(payload, senderName: senderName),
      body: body,
      timestampMs: whenMillis ?? DateTime.now().millisecondsSinceEpoch,
      authorId: payload['author_id'],
      avatarPath: media[0],
      imagePath: media[1],
    );
    await _serializedPublish(() async {
      if (_accountRemovals[userId] != accountRemovals) {
        return;
      }
      if (PushNotificationClear.isAckedOnAndroid(
        resolvePushChannelId(payload),
        payload['message_id'],
        userId: userId,
      )) {
        return;
      }
      final Set<String>? active = await _activeConversationTags();
      if (active != null) {
        await AndroidPushConversationHistoryStore.retainConversations(active);
      }
      final PushConversationState state =
          await AndroidPushConversationHistoryStore.appendLine(
            conversationTag: conversationTag,
            line: line,
            payload: withPushConversationIdentity(
              <String, String>{...payload, 'title': title},
              name: context.identity.name,
              iconPath: media[2],
              accountName: context.accountName,
            ),
          );
      await _publishAndroidConversationNotification(
        conversationTag: conversationTag,
        payload: state.payload,
        lines: state.lines,
        title: title,
        badgeCount: badgeCount,
        whenMillis: whenMillis,
        alert: alert,
      );
    });
  }

  Future<void> _serializedPublish(Future<void> Function() action) {
    final Future<void> run = _publishTail.then((_) => action());
    _publishTail = run.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return run;
  }

  Future<Set<String>?> _activeConversationTags() async =>
      (await _activeTaggedNotifications())
          ?.map((({int id, String tag}) posted) => posted.tag)
          .toSet();

  Future<List<({int id, String tag})>?> _activeTaggedNotifications() async {
    final AndroidFlutterLocalNotificationsPlugin? android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) {
      return null;
    }
    try {
      final List<ActiveNotification> notifications = await android
          .getActiveNotifications();
      return <({int id, String tag})>[
        for (final ActiveNotification notification in notifications)
          if ((notification.id, notification.tag) case (
            final int id,
            final String tag,
          ))
            (id: id, tag: tag),
      ];
    } on Object {
      return null;
    }
  }

  Future<Map<String, String>> _imageContentUris(
    List<PushConversationLine> lines,
  ) async {
    final Map<String, String> uris = <String, String>{};
    for (final PushConversationLine line in lines) {
      final String? path = line.imagePath;
      if (path == null || uris.containsKey(path)) {
        continue;
      }
      final String? uri = await androidPushImageContentUri(path);
      if (uri != null) {
        uris[path] = uri;
      }
    }
    return uris;
  }

  Future<void> _publishAndroidConversationNotification({
    required String conversationTag,
    required Map<String, String> payload,
    required List<PushConversationLine> lines,
    required bool alert,
    String? title,
    int? badgeCount,
    int? whenMillis,
  }) async {
    if (lines.isEmpty) {
      return;
    }
    final List<PushConversationLine> shownLines =
        pushConversationLinesWithExistingMedia(lines);
    final PushConversationLine latest = shownLines.last;
    final String displayTitle = resolvePushNotificationDisplayTitle(
      payload,
      title: title,
    );
    final int notificationId = pushGroupSummaryNotificationId(conversationTag);
    final Map<String, String> replyPayload = Map<String, String>.from(payload);
    replyPayload['message_id'] = latest.messageId;
    final String? latestAuthorId = latest.authorId;
    if (latestAuthorId == null) {
      replyPayload.remove('author_id');
    } else {
      replyPayload['author_id'] = latestAuthorId;
    }
    replyPayload[kLocalNotificationMessageIdKey] = latest.messageId;
    final String payloadJson = jsonEncode(replyPayload);
    final bool soundEnabled = await isPushNotificationSoundEnabled(payload);
    // Party: DM and mention sounds; never throws (any failure is upstream).
    final PartyPushChannelChoice partyChoice =
        await choosePartyAndroidPushChannel(
          android: _plugin
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >(),
          payload: payload,
          body: latest.body,
          soundEnabled: soundEnabled,
        );
    final String? storedIconPath = payload[kPushConversationIconPathKey];
    final String? conversationIconPath =
        storedIconPath != null && File(storedIconPath).existsSync()
        ? storedIconPath
        : null;
    final bool shortcutPublished = await publishAndroidConversationShortcut(
      id: conversationTag,
      label: displayTitle,
      iconPath: resolvePushGroupConversation(payload, title: title)
          ? conversationIconPath
          : latest.avatarPath,
    );
    final String? shortcutId = shortcutPublished ? conversationTag : null;
    final AndroidNotificationDetails androidDetails =
        buildAndroidConversationNotificationDetails(
          payload: payload,
          lines: shownLines,
          title: title,
          badgeCount: badgeCount,
          whenMillis: whenMillis,
          conversationTag: conversationTag,
          alert: alert,
          soundEnabled: soundEnabled,
          partyChoice: partyChoice,
          shortcutId: shortcutId,
          conversationIconPath: conversationIconPath,
          imageUris: await _imageContentUris(shownLines),
        );
    final bool shown = await _showAndroidConversationNotification(
      notificationId: notificationId,
      displayTitle: displayTitle,
      body: latest.body,
      androidDetails: androidDetails,
      payloadJson: payloadJson,
    );
    if (!shown) {
      final List<PushConversationLine> plainLines =
          pushConversationLinesWithoutMedia(shownLines);
      final AndroidNotificationDetails plainDetails =
          buildAndroidConversationNotificationDetails(
            payload: payload,
            lines: plainLines,
            title: title,
            badgeCount: badgeCount,
            whenMillis: whenMillis,
            conversationTag: conversationTag,
            alert: alert,
            soundEnabled: soundEnabled,
            partyChoice: partyChoice,
            shortcutId: shortcutId,
          );
      final bool retryShown = await _showAndroidConversationNotification(
        notificationId: notificationId,
        displayTitle: displayTitle,
        body: latest.body,
        androidDetails: plainDetails,
        payloadJson: payloadJson,
      );
      if (!retryShown) {
        return;
      }
    }
    await _attachAndroidReply(
      id: notificationId,
      tag: conversationTag,
      payload: replyPayload,
    );
  }

  /// Clears what the account [userId] has read of a channel. On Android that
  /// leaves the notifications of the other accounts on this phone alone.
  Future<void> cancelForChannel(
    String channelId, {
    required String? userId,
    String? upToMessageId,
  }) async {
    if (channelId.isEmpty) {
      return;
    }
    if (!_initialized) {
      final bool ready = await ensureInitialized();
      if (!ready) {
        return;
      }
    }
    if (defaultTargetPlatform != TargetPlatform.android) {
      final List<int>? desktopIds = desktopChannelToastIds?.call(
        channelId,
        upToMessageId: upToMessageId,
      );
      if (desktopIds != null && desktopIds.isNotEmpty) {
        await cancelIds(desktopIds);
      }
      return;
    }
    // Earlier versions showed every account under the channel's own tag.
    final Set<String> tags = <String>{
      buildAccountChannelTag(channelId, userId),
      buildChannelTag(channelId),
    };
    await _serializedPublish(() async {
      for (final String tag in tags) {
        await _refreshConversation(
          conversationTag: tag,
          remaining: await AndroidPushConversationHistoryStore.trimAck(
            conversationTag: tag,
            upToMessageId: upToMessageId,
          ),
        );
      }
    });
  }

  /// Takes deleted messages out of a channel's notifications, for every
  /// account on this phone.
  Future<void> removeMessagesForChannel(
    String channelId,
    Set<String> messageIds,
  ) async {
    if (channelId.isEmpty ||
        messageIds.isEmpty ||
        defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    await _serializedPublish(() async {
      final List<String> tags =
          await AndroidPushConversationHistoryStore.tagsOfChannel(channelId);
      for (final String tag in tags) {
        final ({bool changed, PushConversationState? remaining}) result =
            await AndroidPushConversationHistoryStore.removeLines(
              conversationTag: tag,
              messageIds: messageIds,
            );
        if (!result.changed) {
          continue;
        }
        if (!(_initialized || await ensureInitialized())) {
          return;
        }
        await _refreshConversation(
          conversationTag: tag,
          remaining: result.remaining,
        );
      }
    });
  }

  Future<void> _refreshConversation({
    required String conversationTag,
    required PushConversationState? remaining,
  }) async {
    if (remaining == null) {
      await _cancelTagged(
        id: pushGroupSummaryNotificationId(conversationTag),
        tag: conversationTag,
      );
      return;
    }
    final Set<String>? active = await _activeConversationTags();
    if (active != null && !active.contains(conversationTag)) {
      await AndroidPushConversationHistoryStore.retainConversations(active);
      return;
    }
    await _publishAndroidConversationNotification(
      conversationTag: conversationTag,
      payload: enrichPushPayload(remaining.payload),
      lines: remaining.lines,
      title: remaining.payload['title'] ?? remaining.lines.last.senderName,
      alert: false,
    );
  }

  Future<void> _cancelTagged({required int id, required String tag}) async {
    try {
      await _plugin.cancel(id: id, tag: tag);
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint(
          '[LocalPushNotifications] cancel conversation failed: $e\n$st',
        );
      }
    }
  }

  /// Takes everything of an account that leaves this Android phone away: its
  /// notifications, the message text kept for them and its shortcuts.
  Future<void> forgetAccount(String userId) async {
    if (userId.isEmpty || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    _accountRemovals[userId] = (_accountRemovals[userId] ?? 0) + 1;
    await _serializedPublish(() async {
      final ({Set<String> removed, Set<String> kept}) history =
          await AndroidPushConversationHistoryStore.removeAccount(userId);
      if (!(_initialized || await ensureInitialized())) {
        return;
      }
      final Set<String> keepShortcuts = history.kept;
      final Set<({int id, String tag})> gone = <({int id, String tag})>{
        for (final String tag in history.removed)
          (id: pushGroupSummaryNotificationId(tag), tag: tag),
      };
      for (final ({int id, String tag}) posted
          in await _activeTaggedNotifications() ??
              const <({int id, String tag})>[]) {
        if (isConversationTagOfAccount(posted.tag, userId)) {
          gone.add(posted);
        } else if (!history.removed.contains(posted.tag)) {
          keepShortcuts.add(posted.tag);
        }
      }
      for (final ({int id, String tag}) posted in gone) {
        await _cancelTagged(id: posted.id, tag: posted.tag);
      }
      await removeAndroidAccountShortcuts(
        userId: userId,
        keepIds: keepShortcuts,
      );
    });
  }

  Future<void> cancelAll() async {
    if (!_initialized) {
      return;
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      await AndroidPushConversationHistoryStore.clearAll();
      await clearPushNotificationMediaCache();
    }
    try {
      await _plugin.cancelAll();
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] cancelAll failed: $e\n$st');
      }
    }
  }

  Future<bool> _showAndroidConversationNotification({
    required int notificationId,
    required String displayTitle,
    required String body,
    required AndroidNotificationDetails androidDetails,
    required String payloadJson,
  }) async {
    try {
      await _plugin.show(
        id: notificationId,
        title: displayTitle,
        body: body,
        notificationDetails: NotificationDetails(android: androidDetails),
        payload: payloadJson,
      );
      return true;
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint(
          '[LocalPushNotifications] conversation show failed: $e\n$st',
        );
      }
      return false;
    }
  }

  Future<void> cancelForPayload(Map<String, String> payload) async {
    if (!_initialized) {
      final bool ready = await ensureInitialized();
      if (!ready) {
        return;
      }
    }
    final Set<String?> tags = <String?>{resolvePushDisplayTag(payload)};
    final Set<int> ids = <int>{...pushNotificationCancelIds(payload)};
    for (final int id in ids) {
      for (final String? tag in tags) {
        try {
          await _plugin.cancel(id: id, tag: tag);
        } on Object catch (e, st) {
          if (kDebugMode) {
            debugPrint(
              '[LocalPushNotifications] cancel failed id=$id: $e\n$st',
            );
          }
        }
      }
    }
  }

  /// [body] as the desktop has to receive it to show it as written. Many
  /// Linux desktops read the body, though never the title, as markup.
  /// Asked each time, since the notification server can be replaced.
  Future<String> _bodyForServer(String body) async {
    final LinuxFlutterLocalNotificationsPlugin? linux = _plugin
        .resolvePlatformSpecificImplementation<
          LinuxFlutterLocalNotificationsPlugin
        >();
    if (linux == null) {
      return body;
    }
    try {
      if (!(await linux.getCapabilities()).bodyMarkup) {
        return body;
      }
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] capabilities: $e\n$st');
      }
      return body;
    }
    return body
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;');
  }

  Future<bool> showDesktopMessage({
    required int id,
    required String title,
    required String body,
    required Map<String, String> payload,
    String? subtitle,
    String? iconPath,
    // Party: a button on the Windows notification. Its payload reaches the
    // tap handler like a click on the notification itself.
    ({String label, Map<String, String> payload})? partyAction,
  }) async {
    if (!_initialized) {
      final bool ready = await ensureInitialized();
      if (!ready) {
        return false;
      }
    }
    final NotificationDetails details = NotificationDetails(
      macOS: defaultTargetPlatform == TargetPlatform.macOS
          ? DarwinNotificationDetails(
              presentSound: false,
              subtitle: subtitle,
              threadIdentifier: payload['channel_id'],
              attachments: await _darwinAttachment(iconPath),
            )
          : null,
      linux: defaultTargetPlatform == TargetPlatform.linux
          ? LinuxNotificationDetails(
              suppressSound: true,
              category: LinuxNotificationCategory.imReceived,
              urgency: LinuxNotificationUrgency.normal,
              icon: iconPath == null ? null : FilePathLinuxIcon(iconPath),
            )
          : null,
      windows: defaultTargetPlatform == TargetPlatform.windows
          ? WindowsNotificationDetails(
              audio: WindowsNotificationAudio.silent(),
              actions: <WindowsAction>[
                if (partyAction != null)
                  WindowsAction(
                    content: partyAction.label,
                    arguments: jsonEncode(partyAction.payload),
                  ),
              ],
              images: <WindowsImage>[
                if (iconPath != null)
                  WindowsImage(
                    Uri.file(iconPath),
                    altText: title,
                    placement: WindowsImagePlacement.appLogoOverride,
                    crop: WindowsImageCrop.circle,
                  ),
              ],
            )
          : null,
    );
    try {
      await _plugin.show(
        id: id,
        title: title,
        body: await _bodyForServer(body),
        notificationDetails: details,
        payload: jsonEncode(payload),
      );
      return true;
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] desktop show failed: $e\n$st');
      }
      return false;
    }
  }

  /// Party: a message notification whose title, body and third line are
  /// data bindings, so [updateDesktopMessageBound] can change them without
  /// showing the banner again. Windows only; elsewhere it is a plain
  /// [showDesktopMessage] with [more] appended to the body.
  Future<bool> showDesktopMessageBound({
    required int id,
    required String title,
    required String body,
    required String more,
    required Map<String, String> payload,
    String? subtitle,
    String? iconPath,
  }) async {
    if (defaultTargetPlatform != TargetPlatform.windows) {
      return await showDesktopMessage(
        id: id,
        title: title,
        body: more.isEmpty ? body : '$body\n$more',
        payload: payload,
        subtitle: subtitle,
        iconPath: iconPath,
      );
    }
    if (!_initialized) {
      final bool ready = await ensureInitialized();
      if (!ready) {
        return false;
      }
    }
    try {
      await _plugin.show(
        id: id,
        title: '{$_kPartyToastTitleBinding}',
        body: '{$_kPartyToastBodyBinding}',
        notificationDetails: NotificationDetails(
          windows: WindowsNotificationDetails(
            audio: WindowsNotificationAudio.silent(),
            subtitle: '{$_kPartyToastMoreBinding}',
            bindings: _partyToastBindings(title: title, body: body, more: more),
            images: <WindowsImage>[
              if (iconPath != null)
                WindowsImage(
                  Uri.file(iconPath),
                  altText: title,
                  placement: WindowsImagePlacement.appLogoOverride,
                  crop: WindowsImageCrop.circle,
                ),
            ],
          ),
        ),
        payload: jsonEncode(payload),
      );
      return true;
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] bound show failed: $e\n$st');
      }
      return false;
    }
  }

  /// Party: changes the text of a notification shown with
  /// [showDesktopMessageBound], silently. Returns false when it is gone (the
  /// player dismissed it) or off Windows.
  Future<bool> updateDesktopMessageBound({
    required int id,
    required String title,
    required String body,
    required String more,
  }) async {
    if (!_initialized) {
      return false;
    }
    final FlutterLocalNotificationsWindows? windows = _plugin
        .resolvePlatformSpecificImplementation<
          FlutterLocalNotificationsWindows
        >();
    if (windows == null) {
      return false;
    }
    try {
      final NotificationUpdateResult result = await windows.updateBindings(
        id: id,
        bindings: _partyToastBindings(title: title, body: body, more: more),
      );
      return result == NotificationUpdateResult.success;
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] bound update failed: $e\n$st');
      }
      return false;
    }
  }

  Map<String, String> _partyToastBindings({
    required String title,
    required String body,
    required String more,
  }) => <String, String>{
    _kPartyToastTitleBinding: title,
    _kPartyToastBodyBinding: body,
    _kPartyToastMoreBinding: more,
  };

  /// Party: a Windows call notification for the call in [channelId], with
  /// Answer and Decline. Silent: Party loops its own ring. Windows only.
  Future<bool> showDesktopIncomingCall({
    required int id,
    required String channelId,
    required String title,
    required String body,
    required String answerLabel,
    required String declineLabel,
  }) async {
    if (defaultTargetPlatform != TargetPlatform.windows) {
      return false;
    }
    if (!_initialized) {
      final bool ready = await ensureInitialized();
      if (!ready) {
        return false;
      }
    }
    try {
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: NotificationDetails(
          windows: WindowsNotificationDetails(
            scenario: WindowsNotificationScenario.incomingCall,
            audio: WindowsNotificationAudio.silent(),
            actions: <WindowsAction>[
              WindowsAction(
                content: answerLabel,
                arguments: partyCallToastArguments(
                  PartyCallToastAction.answer,
                  channelId,
                ),
                buttonStyle: WindowsButtonStyle.success,
              ),
              WindowsAction(
                content: declineLabel,
                arguments: partyCallToastArguments(
                  PartyCallToastAction.decline,
                  channelId,
                ),
                buttonStyle: WindowsButtonStyle.critical,
              ),
            ],
          ),
        ),
        payload: partyCallToastArguments(PartyCallToastAction.open, channelId),
      );
      return true;
    } on Object catch (e, st) {
      if (kDebugMode) {
        debugPrint('[LocalPushNotifications] call show failed: $e\n$st');
      }
      return false;
    }
  }

  Future<List<DarwinNotificationAttachment>?> _darwinAttachment(
    String? iconPath,
  ) async {
    if (iconPath == null) {
      return null;
    }
    try {
      final Directory dir = Directory(
        '${Directory.systemTemp.path}/fluxer_notification_attachments',
      );
      await dir.create(recursive: true);
      final File copy = await File(
        iconPath,
      ).copy('${dir.path}/${DateTime.now().microsecondsSinceEpoch}.png');
      return <DarwinNotificationAttachment>[
        DarwinNotificationAttachment(copy.path),
      ];
    } on Object {
      return null;
    }
  }

  Future<void> cancelIds(Iterable<int> ids) async {
    if (!_initialized) {
      return;
    }
    for (final int id in ids) {
      try {
        await _plugin.cancel(id: id);
      } on Object catch (e, st) {
        if (kDebugMode) {
          debugPrint('[LocalPushNotifications] cancel failed id=$id: $e\n$st');
        }
      }
    }
  }

  Future<bool?> requestMacOSPermission() async {
    final bool ready = await _initializePlugin();
    if (!ready) {
      return null;
    }
    return await _plugin
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<bool?> checkMacOSPermission() async {
    final bool ready = await _initializePlugin();
    if (!ready) {
      return null;
    }
    final NotificationsEnabledOptions? options = await _plugin
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.checkPermissions();
    return options?.isEnabled;
  }

  Future<NotificationDetails> _notificationDetailsForPlatform({
    required String title,
    required String body,
    int? badgeCount,
    Map<String, String> payload = const <String, String>{},
  }) async {
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
        return NotificationDetails(
          iOS: DarwinNotificationDetails(
            sound: resolvePushNotificationDarwinSound(payload),
          ),
        );
      case TargetPlatform.macOS:
        return NotificationDetails(
          macOS: DarwinNotificationDetails(
            sound: resolvePushNotificationDarwinSound(payload),
          ),
        );
      case TargetPlatform.linux:
        return const NotificationDetails(
          linux: LinuxNotificationDetails(
            urgency: LinuxNotificationUrgency.normal,
          ),
        );
      case TargetPlatform.windows:
        return const NotificationDetails(windows: WindowsNotificationDetails());
      case TargetPlatform.fuchsia:
        return const NotificationDetails();
      case TargetPlatform.android:
        return const NotificationDetails();
    }
  }

  Future<String?> _downloadOptional(
    String? url,
    Future<String?> Function(String url) download,
  ) async {
    if (url == null) {
      return null;
    }
    return await download(url).timeout(_kPushMediaWait, onTimeout: () => null);
  }
}
