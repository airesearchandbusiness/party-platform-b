import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_binding.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_content.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_notification_tracker.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _messageId = '1234567890123456789';

UserPartialResponse _user(String id) => UserPartialResponse(
  id: id,
  username: 'user-$id',
  discriminator: '0001',
  globalName: null,
  avatar: null,
  avatarColor: null,
  flags: 0,
);

MessageResponseSchema _message({
  String channelId = 'c1',
  String authorId = 'other',
  List<UserPartialResponse> mentions = const [],
  MessageType type = MessageType.valueDefault,
  int flags = 0,
  String content = 'hello',
  List<MessageAttachmentResponse> attachments = const [],
}) => MessageResponseSchema(
  id: _messageId,
  channelId: channelId,
  author: _user(authorId),
  type: type,
  flags: flags,
  content: content,
  timestamp: dateTimeFromUserSnowflakeOrNull(_messageId)!,
  pinned: false,
  mentionEveryone: false,
  tts: false,
  mentions: mentions,
  mentionRoles: const [],
  attachments: attachments,
);

const MessagePersistSnapshot _all = MessagePersistSnapshot(
  mentionsCurrentUser: false,
  isDm: false,
  acknowledgedByGateway: false,
  notificationLevel: UserNotificationSettings.allMessages,
);

bool _should({
  MessageResponseSchema? message,
  MessagePersistSnapshot snapshot = _all,
  Set<String> blocked = const {},
  bool dnd = false,
  bool popupsEnabled = true,
  bool focused = false,
  String? activeChannelId,
}) {
  return shouldShowDesktopMessageNotification(
    message: message ?? _message(),
    snapshot: snapshot,
    currentUserId: 'me',
    blockedUserIds: blocked,
    selfIsDnd: dnd,
    popupsEnabled: popupsEnabled,
    windowFocused: focused,
    activeChannelId: activeChannelId,
  );
}

/// What the desktop binding decides for [event] with streamer mode on (its
/// defaults hide notifications and mute sounds): whether a toast shows, and
/// the content and payload it shows.
Future<
  ({
    bool shown,
    DesktopMessageNotificationContent? content,
    Map<String, String> payload,
  })
>
_streamerToast(
  MessageCreated event, {
  bool breakthrough = true,
  bool gameMode = false,
}) async {
  final FluxerDatabase db = FluxerDatabase.forTesting(NativeDatabase.memory());
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      blockedUserIdsProvider.overrideWithValue(const <String>{}),
    ],
  );
  addTearDown(() async {
    container.dispose();
    await db.close();
  });
  await container.read(localSettingsStoreProvider).load();
  await container
      .read(streamerModeProvider.notifier)
      .setManualEnabled(value: true);
  container
    ..read(
      partySettingProvider(kStreamerBreakthrough).notifier,
    ).set(breakthrough)
    ..read(partySettingProvider(kGameModeManual).notifier).set(gameMode);
  final Provider<TriageDecision> decision = Provider<TriageDecision>(
    (Ref ref) => partyTriageDecide(ref, evt: event, uid: 'me'),
  );
  final TriageDecision triage = container.read(decision);
  final bool shown = shouldShowDesktopMessageNotification(
    message: event.event.message,
    snapshot: event.snapshot,
    currentUserId: 'me',
    blockedUserIds: const <String>{},
    selfIsDnd: false,
    popupsEnabled: partyDesktopPopupsEnabled(
      notificationsEnabled: true,
      streamerDisablesNotifications: container
          .read(streamerModeProvider)
          .shouldDisableNotifications,
      triage: triage,
    ),
    windowFocused: false,
    activeChannelId: null,
  );
  const DesktopMessageNotificationContent full =
      DesktopMessageNotificationContent(
        title: 'Alice (#general)',
        subtitle: 'Secret Server',
        body: 'meet at my place, 12 Some Street',
        guildId: 'g1',
        avatarUrl: 'https://example.invalid/alice.png',
      );
  final DesktopMessageNotificationContent content = triage.redactToast
      ? partyRedactedToastContent(
          full,
          l10n: lookupFluxerLocalizations(const ui.Locale('en')),
          productName: 'Party',
          isDm: event.snapshot.isDm,
        )
      : full;
  return (
    shown: shown,
    content: shown ? content : null,
    payload: buildDesktopNotificationPayload(
      channelId: event.event.message.channelId,
      messageId: event.event.message.id,
      guildId: content.guildId,
      currentUserId: 'me',
    ),
  );
}

void main() {
  final FluxerLocalizations l10n = lookupFluxerLocalizations(
    const ui.Locale('en'),
  );

  group('shouldShowDesktopMessageNotification', () {
    test('notifies for an allowed message in a background channel', () {
      expect(_should(), isTrue);
    });

    test('skips own and blocked authors', () {
      expect(_should(message: _message(authorId: 'me')), isFalse);
      expect(_should(blocked: {'other'}), isFalse);
    });

    test('skips when popups are disabled or in DND', () {
      expect(_should(popupsEnabled: false), isFalse);
      expect(_should(dnd: true), isFalse);
    });

    test('skips when focused on the same channel', () {
      expect(_should(focused: true, activeChannelId: 'c1'), isFalse);
    });

    test('notifies when unfocused on the same channel', () {
      expect(_should(activeChannelId: 'c1'), isTrue);
    });

    test('notifies when focused on another channel', () {
      expect(_should(focused: true, activeChannelId: 'c2'), isTrue);
    });

    test('skips suppressed, muted and system messages', () {
      expect(
        _should(message: _message(flags: messageFlagSuppressNotifications)),
        isFalse,
      );
      expect(
        _should(
          snapshot: const MessagePersistSnapshot(
            mentionsCurrentUser: true,
            isDm: false,
            acknowledgedByGateway: false,
            notificationLevel: UserNotificationSettings.allMessages,
            isChannelMuted: true,
          ),
        ),
        isFalse,
      );
      expect(_should(message: _message(type: MessageType.userJoin)), isFalse);
    });

    test('only mentions requires a mention unless it is a DM', () {
      const MessagePersistSnapshot onlyMentions = MessagePersistSnapshot(
        mentionsCurrentUser: false,
        isDm: false,
        acknowledgedByGateway: false,
        notificationLevel: UserNotificationSettings.onlyMentions,
      );
      expect(_should(snapshot: onlyMentions), isFalse);
      expect(
        _should(
          snapshot: const MessagePersistSnapshot(
            mentionsCurrentUser: true,
            isDm: false,
            acknowledgedByGateway: false,
            notificationLevel: UserNotificationSettings.onlyMentions,
          ),
        ),
        isTrue,
      );
      expect(
        _should(
          snapshot: const MessagePersistSnapshot(
            mentionsCurrentUser: false,
            isDm: true,
            acknowledgedByGateway: false,
            notificationLevel: UserNotificationSettings.onlyMentions,
          ),
        ),
        isTrue,
      );
    });
  });

  group('buildDesktopNotificationTitle', () {
    test('DM uses the author name', () {
      expect(
        buildDesktopNotificationTitle(
          authorName: 'Ann',
          channel: const DesktopNotificationChannelContext(),
          useSubtitle: false,
        ).title,
        'Ann',
      );
    });

    test('group DM appends the group name', () {
      const DesktopNotificationChannelContext group =
          DesktopNotificationChannelContext(
            isGroupDm: true,
            groupDmName: 'Friends',
          );
      expect(
        buildDesktopNotificationTitle(
          authorName: 'Ann',
          channel: group,
          useSubtitle: false,
        ).title,
        'Ann (Friends)',
      );
      final DesktopNotificationTitle mac = buildDesktopNotificationTitle(
        authorName: 'Ann',
        channel: group,
        useSubtitle: true,
      );
      expect(mac.title, 'Ann');
      expect(mac.subtitle, 'Friends');
    });

    test('guild channel uses channel suffix or guild subtitle', () {
      const DesktopNotificationChannelContext channel =
          DesktopNotificationChannelContext(
            guildId: 'g1',
            guildName: 'Guild',
            channelName: 'general',
          );
      expect(
        buildDesktopNotificationTitle(
          authorName: 'Ann',
          channel: channel,
          useSubtitle: false,
        ).title,
        'Ann (#general)',
      );
      final DesktopNotificationTitle mac = buildDesktopNotificationTitle(
        authorName: 'Ann',
        channel: channel,
        useSubtitle: true,
      );
      expect(mac.title, 'Ann');
      expect(mac.subtitle, 'Guild #general');
    });

    test('voice channel has no hash and thread includes parent and guild', () {
      expect(
        buildDesktopNotificationTitle(
          authorName: 'Ann',
          channel: const DesktopNotificationChannelContext(
            guildId: 'g1',
            channelName: 'Lounge',
            isVoice: true,
          ),
          useSubtitle: false,
        ).title,
        'Ann (Lounge)',
      );
      expect(
        buildDesktopNotificationTitle(
          authorName: 'Ann',
          channel: const DesktopNotificationChannelContext(
            guildId: 'g1',
            guildName: 'Guild',
            channelName: 'bugs',
            parentName: 'support',
            isThread: true,
          ),
          useSubtitle: false,
        ).title,
        'Ann (#bugs, #support, Guild)',
      );
    });
    test('unnamed group DM falls back to the generic group name', () {
      expect(
        buildDesktopNotificationTitle(
          authorName: 'Ann',
          channel: const DesktopNotificationChannelContext(isGroupDm: true),
          useSubtitle: false,
          groupDmFallbackName: 'Group DM',
        ).title,
        'Ann (Group DM)',
      );
    });
  });

  group('buildDesktopNotificationBody', () {
    test('renders mentions and custom emoji', () {
      expect(
        renderDesktopNotificationText(
          'hi <@1> <@&2> <#3> <:wave:44> <@9> <#8>',
          userNames: const {'1': 'Ann'},
          roleNames: const {'2': 'mods'},
          channelNames: const {'3': 'general'},
        ),
        'hi @Ann @mods #general :wave: @9 #unknown-channel',
      );
    });

    test('falls back to attachment and generic text', () {
      final Message withAttachment = Message.fromSdk(
        _message(
          content: '',
          attachments: [
            const MessageAttachmentResponse(
              id: 'a',
              filename: 'cat.png',
              size: 1,
              flags: 0,
              url: 'https://x/cat.png',
            ),
          ],
        ),
      );
      expect(
        buildDesktopNotificationBody(message: withAttachment, l10n: l10n),
        'Attachment: cat.png',
      );
      expect(
        buildDesktopNotificationBody(
          message: Message.fromSdk(_message(content: '')),
          l10n: l10n,
        ),
        l10n.notificationNewMessageFallback,
      );
    });

    test('truncates long content', () {
      final String body = buildDesktopNotificationBody(
        message: Message.fromSdk(_message(content: 'a' * 500)),
        l10n: l10n,
      );
      expect(body.length, kDesktopNotificationBodyMaxLength);
    });

    test('truncation keeps emoji intact', () {
      final String body = buildDesktopNotificationBody(
        message: Message.fromSdk(_message(content: '😀' * 400)),
        l10n: l10n,
      );
      expect(body, '${'😀' * (kDesktopNotificationBodyMaxLength - 1)}…');
    });
  });

  group('buildDesktopNotificationPayload', () {
    test('resolves guild and DM paths', () {
      expect(
        resolvePushNotificationPath(
          buildDesktopNotificationPayload(
            channelId: 'c1',
            messageId: 'm1',
            guildId: 'g1',
            currentUserId: 'me',
          ),
        ),
        contains('g1'),
      );
      expect(
        resolvePushNotificationPath(
          buildDesktopNotificationPayload(
            channelId: 'c1',
            messageId: 'm1',
            guildId: null,
            currentUserId: 'me',
          ),
        ),
        isNotNull,
      );
    });
  });

  group('DesktopNotificationTracker', () {
    test('evicts beyond the per-channel cap', () {
      final DesktopNotificationTracker tracker = DesktopNotificationTracker(
        perChannel: 2,
      );
      expect(tracker.track(channelId: 'c', messageId: 'm1', id: 1), isEmpty);
      expect(tracker.track(channelId: 'c', messageId: 'm2', id: 2), isEmpty);
      expect(tracker.track(channelId: 'c', messageId: 'm3', id: 3), [1]);
      expect(tracker.takeMessages('c', ['m2']), [2]);
      expect(tracker.takeChannel('c'), [3]);
      expect(tracker.takeChannel('c'), isEmpty);
    });
  });

  group('streamer mode breakthrough', () {
    setUpAll(TestWidgetsFlutterBinding.ensureInitialized);
    setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

    MessageCreated mention() => MessageCreated(
      event: MessageCreateEvent(
        message: _message(mentions: <UserPartialResponse>[_user('me')]),
      ),
      snapshot: const MessagePersistSnapshot(
        mentionsCurrentUser: true,
        isDm: false,
        acknowledgedByGateway: false,
        notificationLevel: UserNotificationSettings.allMessages,
      ),
    );

    test('by default a direct mention shows a redacted toast', () async {
      final result = await _streamerToast(mention());
      expect(result.shown, isTrue);
      expect(result.content!.title, 'Party');
      expect(result.content!.body, l10n.partyStreamerMentionAlert);
      expect(result.content!.subtitle, isNull);
      expect(result.content!.avatarUrl, isNull);
      // A click still opens the right channel.
      expect(result.payload['guild_id'], 'g1');
      expect(result.payload['channel_id'], 'c1');
    });

    test('a normal message shows nothing', () async {
      final result = await _streamerToast(
        MessageCreated(
          event: MessageCreateEvent(message: _message()),
          snapshot: _all,
        ),
      );
      expect(result.shown, isFalse);
    });

    test('with the breakthrough off a mention shows nothing', () async {
      final result = await _streamerToast(mention(), breakthrough: false);
      expect(result.shown, isFalse);
    });

    test('Game mode holds a normal message even without streamer', () {
      final TriageDecision held = decideTriage(
        PartyUrgency.normal,
        const TriageContext(gameMode: true),
      );
      expect(
        partyDesktopPopupsEnabled(
          notificationsEnabled: true,
          streamerDisablesNotifications: false,
          triage: held,
        ),
        isFalse,
      );
      expect(
        partyDesktopPopupsEnabled(
          notificationsEnabled: true,
          streamerDisablesNotifications: false,
          triage: TriageDecision.allowAll,
        ),
        isTrue,
      );
    });
  });
}
