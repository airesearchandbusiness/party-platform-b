import 'dart:convert';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    hide Message;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_binding.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_content.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_notification_tracker.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/instance_runtime_config_override.dart';
import '../../../party/triage/support/triage_test_support.dart';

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

/// One toast the desktop binding showed.
typedef _Shown = ({String? title, String? body, Map<String, Object?> payload});

/// Stands in for the Linux notification server (tests run on Linux, where
/// the binding is active) and records what the binding shows.
class _FakeLinuxNotifications extends LinuxFlutterLocalNotificationsPlugin {
  final List<_Shown> shown = <_Shown>[];

  @override
  Future<bool?> initialize({
    required LinuxInitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
  }) async => true;

  @override
  Future<NotificationAppLaunchDetails?>
  getNotificationAppLaunchDetails() async => null;

  @override
  Future<void> show({
    required int id,
    String? title,
    String? body,
    LinuxNotificationDetails? notificationDetails,
    String? payload,
  }) async {
    shown.add((
      title: title,
      body: body,
      payload: jsonDecode(payload ?? '{}') as Map<String, Object?>,
    ));
  }

  @override
  Future<void> cancel({required int id}) async {}
}

/// Runs the real [desktopMessageNotificationBinding] against an in-memory
/// database holding guild g1 with channel c1 and DM dm1.
Future<ProviderContainer> _startBinding({
  bool streamer = false,
  bool breakthrough = true,
  bool gameMode = false,
}) async {
  final FluxerDatabase db = FluxerDatabase.forTesting(NativeDatabase.memory());
  await db.guildDao.upsertServer(
    ServersCompanion.insert(
      id: 'g1',
      name: 'Secret Server',
      ownerId: const Value('owner'),
    ),
  );
  await db.channelDao.upsertChannel(
    ChannelsCompanion.insert(id: 'c1', guildId: 'g1', name: 'general'),
  );
  await db.dmChannelDao.upsertDmChannels(<DmChannelsCompanion>[
    DmChannelsCompanion.insert(id: 'dm1', recipientId: 'other'),
  ]);
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      blockedUserIdsProvider.overrideWithValue(const <String>{}),
      voiceSessionProvider.overrideWith(FakeVoiceSession.new),
      instanceRuntimeConfigOverride(),
    ],
  );
  addTearDown(() async {
    container.dispose();
    await db.close();
  });
  await container.read(localSettingsStoreProvider).load();
  if (streamer) {
    await container
        .read(streamerModeProvider.notifier)
        .setManualEnabled(value: true);
  }
  container
    ..read(
      partySettingProvider(kStreamerBreakthrough).notifier,
    ).set(breakthrough)
    ..read(partySettingProvider(kGameModeManual).notifier).set(gameMode)
    ..read(currentUserIdProvider.notifier).set('me')
    ..read(desktopMessageNotificationBindingProvider);
  return container;
}

/// Emits [events] and waits until [fake] has shown [count] toasts.
Future<void> _emitAndWait(
  ProviderContainer container,
  _FakeLinuxNotifications fake,
  List<MessageCreated> events, {
  required int count,
}) async {
  events.forEach(container.read(messageRealtimeBusProvider).emit);
  for (int i = 0; i < 500 && fake.shown.length < count; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  expect(fake.shown, hasLength(count));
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

  group('desktop binding under streamer and Game mode', () {
    final _FakeLinuxNotifications fake = _FakeLinuxNotifications();
    final String product = InstanceRuntimeConfig.defaults.productName;

    setUpAll(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      FlutterLocalNotificationsPlatform.instance = fake;
    });
    setUp(() {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      debugSetFluxerRuntimeMobileFormFactor(value: false);
      fake.shown.clear();
    });
    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      debugSetFluxerRuntimeMobileFormFactor(value: null);
    });

    // A message that always alerts under streamer defaults, sent after a
    // message expected to show nothing: once it has shown, the earlier one
    // has been handled.
    MessageCreated sentinelMention() =>
        triageMessage('100000000000000099', mentions: <String>['me']);

    test('streamer defaults show a redacted toast for a mention', () async {
      expect(isFluxerDesktopOs, isTrue);
      final ProviderContainer c = await _startBinding(streamer: true);
      await _emitAndWait(c, fake, <MessageCreated>[
        triageMessage('100000000000000001', mentions: <String>['me']),
      ], count: 1);
      final _Shown toast = fake.shown.single;
      expect(toast.title, product);
      expect(toast.body, l10n.partyStreamerMentionAlert);
      expect(toast.title, isNot(contains('general')));
      expect(toast.body, isNot(contains('hello')));
      // A click still opens the right channel.
      expect(toast.payload['guild_id'], 'g1');
      expect(toast.payload['channel_id'], 'c1');
    });

    test('streamer defaults show a redacted toast for a DM', () async {
      final ProviderContainer c = await _startBinding(streamer: true);
      await _emitAndWait(c, fake, <MessageCreated>[
        triageMessage('100000000000000002', channelId: 'dm1', isDm: true),
      ], count: 1);
      expect(fake.shown.single.title, product);
      expect(fake.shown.single.body, l10n.partyStreamerDmAlert);
      expect(fake.shown.single.payload['channel_id'], 'dm1');
      expect(fake.shown.single.payload.containsKey('guild_id'), isFalse);
    });

    test('streamer mode shows nothing for a normal message', () async {
      final ProviderContainer c = await _startBinding(streamer: true);
      await _emitAndWait(c, fake, <MessageCreated>[
        triageMessage('100000000000000003'),
        sentinelMention(),
      ], count: 1);
      expect(
        fake.shown.single.payload['message_id'],
        sentinelMention().event.message.id,
      );
    });

    test('with the breakthrough off a mention shows nothing', () async {
      final ProviderContainer c = await _startBinding(
        streamer: true,
        breakthrough: false,
      );
      c.read(messageRealtimeBusProvider).emit(sentinelMention());
      await Future<void>.delayed(const Duration(milliseconds: 300));
      expect(fake.shown, isEmpty);
    });

    test('Game mode holds a server message and lets a DM through', () async {
      final ProviderContainer c = await _startBinding(gameMode: true);
      await _emitAndWait(c, fake, <MessageCreated>[
        triageMessage('100000000000000004'),
        triageMessage('100000000000000005', channelId: 'dm1', isDm: true),
      ], count: 1);
      expect(fake.shown.single.payload['channel_id'], 'dm1');
    });
  });
}
