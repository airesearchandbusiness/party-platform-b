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
import 'package:fluxer_app/core/gateway/gateway_event_handler.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/desktop_toasts/channel_toast_tracker.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_dart/export.dart'
    show UserNotificationSettings, UserPrivateResponse;
import 'package:fluxer_dart/gateway.dart' show GatewayReadState, ReadyEvent;
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/ready_guilds.dart';
import '../../helpers/test_l10n.dart';
import '../triage/support/triage_test_support.dart';
import 'support/fake_windows_notifications.dart';

final FakeWindowsNotifications _plugin = FakeWindowsNotifications();

/// Runs the real desktop message binding against an in-memory database
/// holding guild g1 with channel c1 and DM dm1.
Future<ProviderContainer> _startBinding({
  bool collapse = true,
  bool streamer = false,
}) async {
  final FluxerDatabase db = FluxerDatabase.forTesting(NativeDatabase.memory());
  await db.guildDao.upsertServer(
    ServersCompanion.insert(
      id: 'g1',
      name: 'Server',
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
      partySettingProvider(kPartyChannelToastCollapse).notifier,
    ).set(collapse)
    ..read(currentUserIdProvider.notifier).set(kTriageTestUid)
    ..read(desktopMessageNotificationBindingProvider);
  return container;
}

/// Emits [event] and waits until the fake has seen [shows] shows and
/// [updates] updates in all.
Future<void> _emit(
  ProviderContainer container,
  MessageCreated event, {
  required int shows,
  int updates = 0,
}) async {
  container.read(messageRealtimeBusProvider).emit(event);
  for (int i = 0; i < 500; i++) {
    if (_plugin.shown.length >= shows && _plugin.updates.length >= updates) {
      break;
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  expect(_plugin.shown, hasLength(shows));
  expect(_plugin.updates, hasLength(updates));
}

Future<void> _settle() async {
  for (int i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

Map<String, String> _bindingsOf(FakeShown shown) =>
    shown.details?.bindings ?? const <String, String>{};

const DesktopMessageNotificationContent _content =
    DesktopMessageNotificationContent(
      title: 'Alex (#general)',
      body: 'gg',
      guildId: 'g1',
    );

const DesktopMessageNotificationContent _redacted =
    DesktopMessageNotificationContent(
      title: 'Party',
      body: 'New mention',
      guildId: 'g1',
    );

/// [triageMessage] ("hello") in a channel set to "Only @mentions".
MessageCreated _onlyMentions(String id) {
  final MessageCreated base = triageMessage(id);
  return MessageCreated(
    event: base.event,
    snapshot: const MessagePersistSnapshot(
      mentionsCurrentUser: false,
      isDm: false,
      acknowledgedByGateway: false,
      notificationLevel: UserNotificationSettings.onlyMentions,
    ),
  );
}

/// READY with channel c1 of guild g1 read up to [readUpTo].
ReadyEvent _ready(String readUpTo) => ReadyEvent(
  sessionId: 'session',
  user: UserPrivateResponse.fromJson({
    'id': kTriageTestUid,
    'username': 'tester',
    'discriminator': '0001',
    'global_name': null,
    'avatar': null,
    'avatar_color': null,
    'bot': false,
    'system': false,
    'flags': 0,
    'is_staff': false,
    'acls': <String>[],
    'traits': <String>[],
    'email': null,
    'phone': null,
    'bio': null,
    'pronouns': null,
    'accent_color': null,
    'banner': null,
    'banner_color': null,
    'mfa_enabled': false,
    'verified': true,
    'has_verified_phone': false,
    'premium_type': null,
    'premium_since': null,
    'premium_until': null,
    'premium_will_cancel': false,
    'premium_billing_cycle': null,
    'premium_lifetime_sequence': null,
    'premium_badge_hidden': false,
    'premium_badge_masked': false,
    'premium_badge_timestamp_hidden': false,
    'premium_badge_sequence_hidden': false,
    'premium_purchase_disabled': false,
    'premium_enabled_override': false,
    'premium_discriminator': false,
    'premium_perks_disabled': false,
    'password_last_changed_at': null,
    'required_actions': <String>[],
    'nsfw_allowed': true,
    'has_dismissed_premium_onboarding': false,
    'has_ever_purchased': false,
    'has_unread_gift_inventory': false,
    'unread_gift_inventory_count': 0,
    'used_mobile_client': true,
    'pending_bulk_message_deletion': null,
  }),
  guilds: readyGuilds(<Map<String, dynamic>>[
    <String, dynamic>{
      'id': 'g1',
      'properties': <String, dynamic>{
        'id': 'g1',
        'name': 'Server',
        'splash_card_alignment': 0,
        'owner_id': '100',
        'system_channel_flags': 0,
        'afk_timeout': 300,
        'features': <String>[],
        'verification_level': 0,
        'mfa_level': 0,
        'nsfw_level': 0,
        'nsfw': false,
        'content_warning_level': 0,
        'explicit_content_filter': 0,
        'default_message_notifications': 0,
        'disabled_operations': 0,
      },
      'channels': <Map<String, dynamic>>[
        <String, dynamic>{
          'id': 'c1',
          'guild_id': 'g1',
          'name': 'general',
          'type': 0,
          'position': 0,
        },
      ],
      'members': <Map<String, Object?>>[],
      'roles': <Map<String, Object?>>[],
      'member_count': 1,
      'online_count': 1,
      'presences': <Map<String, Object?>>[],
      'voice_states': <Map<String, Object?>>[],
      'joined_at': '2026-01-01T00:00:00.000Z',
      'emojis': <Map<String, Object?>>[],
      'stickers': <Map<String, Object?>>[],
    },
  ]),
  privateChannels: const [],
  relationships: const [],
  readStates: <GatewayReadState>[
    GatewayReadState(id: 'c1', lastMessageId: readUpTo),
  ],
  presences: const [],
);

ChannelToastTracker _tracker({bool collapse = true}) => ChannelToastTracker(
  collapseSetting: () => collapse,
  moreLabel: (int count) => '+$count',
);

Future<void> _present(
  ChannelToastTracker tracker,
  String messageId, {
  DesktopMessageNotificationContent content = _content,
  bool direct = false,
  bool redacted = false,
  String channelId = 'c1',
  String? iconPath,
}) => tracker.present(
  channelId: channelId,
  messageId: messageId,
  content: content,
  payload: <String, String>{'channel_id': channelId, 'message_id': messageId},
  direct: direct,
  redacted: redacted,
  iconPath: iconPath,
);

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterLocalNotificationsPlatform.instance = _plugin;
  });
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    debugSetFluxerRuntimeMobileFormFactor(value: false);
    _plugin.reset();
  });
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    debugSetFluxerRuntimeMobileFormFactor(value: null);
  });

  group('desktop binding with one notification per channel', () {
    test('the second message updates the same notification silently', () async {
      final ProviderContainer c = await _startBinding();
      await _emit(c, triageMessage('100000000000000001'), shows: 1);
      final FakeShown first = _plugin.shown.single;
      expect(first.id, partyChannelToastId('c1'));
      // Title, body and the count line are data bindings.
      expect(first.title, '{partyTitle}');
      expect(first.body, '{partyBody}');
      expect(first.details?.subtitle, '{partyMore}');
      expect(_bindingsOf(first)['partyBody'], 'hello');
      expect(_bindingsOf(first)['partyMore'], '');
      expect(first.details?.audio?.isSilent, isTrue);

      await _emit(c, triageMessage('100000000000000002'), shows: 1, updates: 1);
      final FakeUpdate update = _plugin.updates.single;
      expect(update.id, first.id);
      expect(update.bindings['partyBody'], 'hello');
      expect(
        update.bindings['partyMore'],
        testL10n.partyDesktopAlertsMoreMessages(1),
      );
    });

    test('a mention of the player shows the banner again', () async {
      final ProviderContainer c = await _startBinding();
      await _emit(c, triageMessage('100000000000000001'), shows: 1);
      await _emit(
        c,
        triageMessage('100000000000000002', mentions: <String>['me']),
        shows: 2,
      );
      expect(_plugin.shown.last.id, partyChannelToastId('c1'));
      expect(
        _bindingsOf(_plugin.shown.last)['partyMore'],
        testL10n.partyDesktopAlertsMoreMessages(1),
      );
    });

    test('an invite link in a message is hidden in streamer mode', () async {
      final ProviderContainer c = await _startBinding(streamer: true);
      await c
          .read(streamerModeProvider.notifier)
          .setDisableNotifications(value: false);
      await _emit(
        c,
        triageMessage(
          '100000000000000001',
          content: 'join https://fluxer.gg/sEcReT42 now',
        ),
        shows: 1,
      );
      expect(
        _bindingsOf(_plugin.shown.single)['partyBody'],
        'join Invite link hidden now',
      );
    });

    test('a highlight word shows the banner again', () async {
      final ProviderContainer c = await _startBinding();
      await _emit(c, triageMessage('100000000000000001'), shows: 1);
      // The test messages say "hello".
      c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
        'hello',
      ]);
      await _emit(c, triageMessage('100000000000000002'), shows: 2);
      expect(_plugin.updates, isEmpty);
      expect(_plugin.shown.last.id, partyChannelToastId('c1'));
    });

    test(
      'a highlight word in an "Only @mentions" channel shows a toast',
      () async {
        final ProviderContainer c = await _startBinding();
        c.read(partySettingProvider(kHighlightWords).notifier).set(<String>[
          'hello',
        ]);
        await _emit(c, _onlyMentions('100000000000000001'), shows: 1);
        expect(_plugin.shown.single.id, partyChannelToastId('c1'));
      },
    );

    test('without highlight words that channel stays quiet', () async {
      final ProviderContainer c = await _startBinding();
      c
          .read(messageRealtimeBusProvider)
          .emit(_onlyMentions('100000000000000001'));
      for (int i = 0; i < 20; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(_plugin.shown, isEmpty);
    });

    test('partyToastIsDirect counts highlighted only when told', () {
      final MessageCreated plain = triageMessage('100000000000000001');
      expect(partyToastIsDirect(plain, kTriageTestUid), isFalse);
      expect(
        partyToastIsDirect(plain, kTriageTestUid, highlighted: true),
        isTrue,
      );
    });

    test('a direct message shows the banner again', () async {
      final ProviderContainer c = await _startBinding();
      await _emit(
        c,
        triageMessage('100000000000000001', channelId: 'dm1', isDm: true),
        shows: 1,
      );
      await _emit(
        c,
        triageMessage('100000000000000002', channelId: 'dm1', isDm: true),
        shows: 2,
      );
      expect(_plugin.updates, isEmpty);
      expect(_plugin.shown.map((FakeShown s) => s.id).toSet(), <int>{
        partyChannelToastId('dm1'),
      });
    });

    test('with the switch off each message has its own notification', () async {
      final ProviderContainer c = await _startBinding(collapse: false);
      await _emit(c, triageMessage('100000000000000001'), shows: 1);
      await _emit(c, triageMessage('100000000000000002'), shows: 2);
      expect(_plugin.updates, isEmpty);
      expect(_plugin.shown.map((FakeShown s) => s.id), <int>[
        pushMessageNotificationId('100000000000000001'),
        pushMessageNotificationId('100000000000000002'),
      ]);
    });

    test('a channel read elsewhere clears its notification', () async {
      final ProviderContainer c = await _startBinding();
      await _emit(c, triageMessage('100000000000000005'), shows: 1);

      // Read on another device, but only up to an older message.
      await PushNotificationClear.cancelForChannel(
        'c1',
        userId: kTriageTestUid,
        upToMessageId: '100000000000000004',
      );
      expect(_plugin.cancelled, isEmpty);

      // The gateway's message ack (MESSAGE_ACK) up to the newest message.
      await PushNotificationClear.cancelForChannel(
        'c1',
        userId: kTriageTestUid,
        upToMessageId: '100000000000000005',
      );
      expect(_plugin.cancelled, <int>[partyChannelToastId('c1')]);
      expect(c.read(channelToastTrackerProvider).takeChannel('c1'), isEmpty);
    });

    test('a channel read elsewhere during a long disconnect clears its '
        'notification, and the next message shows a banner', () async {
      final ProviderContainer c = await _startBinding();
      final GatewayEventHandler handler = GatewayEventHandler(
        database: c.read(fluxerDatabaseProvider),
        currentUserId: kTriageTestUid,
      );
      await handler.handle(_ready('100000000000000001'));
      await _emit(c, triageMessage('100000000000000005'), shows: 1);

      // The session could not be resumed: a full READY instead of the acks.
      await handler.handle(_ready('100000000000000005'));
      await _settle();
      expect(_plugin.cancelled, <int>[partyChannelToastId('c1')]);

      await _emit(c, triageMessage('100000000000000006'), shows: 2);
      expect(_plugin.updates, isEmpty);
      expect(_bindingsOf(_plugin.shown.last)['partyMore'], '');
    });
  });

  group('ChannelToastTracker', () {
    test('a redacted notification stays redacted in updates', () async {
      final ChannelToastTracker tracker = _tracker();
      await _present(tracker, '1', content: _redacted, redacted: true);
      await _present(tracker, '2');
      final FakeUpdate update = _plugin.updates.single;
      expect(update.bindings['partyTitle'], 'Party');
      expect(update.bindings['partyBody'], 'New mention');
      expect(update.bindings['partyMore'], '+1');
    });

    test('a redacted message hides an open notification', () async {
      final ChannelToastTracker tracker = _tracker();
      await _present(tracker, '1');
      await _present(tracker, '2', content: _redacted, redacted: true);
      expect(_plugin.updates.single.bindings['partyBody'], 'New mention');
    });

    test('a server notification has no avatar, since an update can change '
        'the sender but not the picture', () async {
      final ChannelToastTracker tracker = _tracker();
      await _present(tracker, '1', iconPath: '/alice.png');
      await _present(tracker, '2', iconPath: '/bob.png', direct: true);
      expect(_plugin.shown, hasLength(2));
      for (final FakeShown shown in _plugin.shown) {
        expect(shown.details?.images, isEmpty);
      }
    });

    test('a direct message keeps its avatar', () async {
      final ChannelToastTracker tracker = _tracker();
      await _present(
        tracker,
        '1',
        channelId: 'dm1',
        content: const DesktopMessageNotificationContent(
          title: 'Alice',
          body: 'gg',
          guildId: null,
        ),
        direct: true,
        iconPath: '/alice.png',
      );
      expect(_plugin.shown.single.details?.images, hasLength(1));
    });

    test('per-message notifications keep the avatar', () async {
      await _present(_tracker(collapse: false), '1', iconPath: '/alice.png');
      expect(_plugin.shown.single.details?.images, hasLength(1));
    });

    test('a dismissed notification is shown again', () async {
      final ChannelToastTracker tracker = _tracker();
      await _present(tracker, '1');
      _plugin.live.clear();
      await _present(tracker, '2');
      expect(_plugin.shown, hasLength(2));
      expect(_bindingsOf(_plugin.shown.last)['partyMore'], '+1');
    });

    test('takeChannel and takeMessages return the tracked ids', () async {
      final ChannelToastTracker tracker = _tracker();
      await _present(tracker, '1');
      await _present(tracker, '2', channelId: 'c2');
      await _present(tracker, '3', channelId: 'c2');

      expect(tracker.takeChannel('c1'), <int>[partyChannelToastId('c1')]);
      expect(tracker.takeChannel('c1'), isEmpty);
      // Deleting an earlier line keeps the notification.
      expect(tracker.takeMessages('c2', <String>['2']), isEmpty);
      // Deleting the line on screen removes it.
      expect(tracker.takeMessages('c2', <String>['3']), <int>[
        partyChannelToastId('c2'),
      ]);
    });

    test('deleting an earlier message updates the "+N more" line', () async {
      final ChannelToastTracker tracker = _tracker();
      await _present(tracker, '1');
      await _present(tracker, '2');
      await _present(tracker, '3');
      expect(_plugin.updates.last.bindings['partyMore'], '+2');

      expect(tracker.takeMessages('c1', <String>['1']), isEmpty);
      await _settle();
      expect(_plugin.updates, hasLength(3));
      expect(_plugin.updates.last.bindings['partyMore'], '+1');
      expect(_plugin.updates.last.bindings['partyBody'], 'gg');

      // Deleting the last earlier line clears the "+N more" line.
      expect(tracker.takeMessages('c1', <String>['2']), isEmpty);
      await _settle();
      expect(_plugin.updates.last.bindings['partyMore'], '');
      // Deleting a message it never showed changes nothing.
      expect(tracker.takeMessages('c1', <String>['9']), isEmpty);
      await _settle();
      expect(_plugin.updates, hasLength(4));
    });

    test('per-message mode keeps five per channel', () async {
      final ChannelToastTracker tracker = _tracker(collapse: false);
      for (int i = 1; i <= 6; i++) {
        await _present(tracker, '$i');
      }
      expect(_plugin.cancelled, <int>[pushMessageNotificationId('1')]);
      expect(tracker.takeChannel('c1', upToMessageId: '3'), <int>[
        pushMessageNotificationId('2'),
        pushMessageNotificationId('3'),
      ]);
      expect(tracker.takeChannel('c1'), hasLength(3));
    });

    test('collapses only on Windows', () {
      expect(_tracker().collapses, isTrue);
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      expect(_tracker().collapses, isFalse);
    });
  });

  test(
    'streamer mode shows a mention redacted in the bound notification',
    () async {
      final ProviderContainer c = await _startBinding(streamer: true);
      await _emit(
        c,
        triageMessage('100000000000000001', mentions: <String>['me']),
        shows: 1,
      );
      expect(
        _bindingsOf(_plugin.shown.single)['partyBody'],
        testL10n.partyStreamerMentionAlert,
      );
    },
  );
}
