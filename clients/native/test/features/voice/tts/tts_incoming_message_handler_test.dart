import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/voice/tts/tts_incoming_message_handler.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

Future<FluxerDatabase> _guildDb({
  UserNotificationSettings guildLevel = UserNotificationSettings.noMessages,
  bool muted = false,
}) async {
  final FluxerDatabase db = openTestDatabase();
  await db.channelDao.upsertChannel(
    ChannelsCompanion.insert(
      id: 'channel-1',
      guildId: 'guild-1',
      name: 'general',
    ),
  );
  await db.userGuildSettingsDao.upsert(
    UserGuildSettingsTableCompanion.insert(
      guildId: 'guild-1',
      data: jsonEncode(
        UserGuildSettingsResponse(
          guildId: 'guild-1',
          messageNotifications: guildLevel,
          muted: muted,
          muteConfig: null,
          mobilePush: true,
          suppressEveryone: false,
          suppressRoles: false,
          hideMutedChannels: false,
          channelOverrides: const {},
          version: 1,
        ).toJson(),
      ),
    ),
  );
  return db;
}

Future<FluxerDatabase> _dmDb({
  UserNotificationSettings dmLevel = UserNotificationSettings.noMessages,
  bool muted = false,
}) async {
  final FluxerDatabase db = openTestDatabase();
  await db.dmChannelDao.upsertDmChannels([
    DmChannelsCompanion.insert(id: 'dm-1', recipientId: 'other'),
  ]);
  await db.userGuildSettingsDao.upsert(
    UserGuildSettingsTableCompanion.insert(
      guildId: '@me',
      data: jsonEncode(
        UserGuildSettingsResponse(
          guildId: null,
          messageNotifications: dmLevel,
          muted: false,
          muteConfig: null,
          mobilePush: true,
          suppressEveryone: false,
          suppressRoles: false,
          hideMutedChannels: false,
          channelOverrides: muted
              ? {
                  'dm-1': const ChannelOverrides(
                    collapsed: false,
                    muted: true,
                    messageNotifications: UserNotificationSettingsInput.inherit,
                  ),
                }
              : null,
          version: 1,
        ).toJson(),
      ),
    ),
  );
  return db;
}

TtsIncomingMessageContext _ttsContext({
  required bool highlighted,
  Set<String> blocked = const <String>{},
}) => TtsIncomingMessageContext(
  message: Message(
    id: '1',
    channelId: 'channel-1',
    authorId: 'other',
    authorName: 'Other',
    content: 'tank?',
    timestamp: DateTime.utc(2026),
  ),
  currentUserId: 'me',
  blockedUserIds: blocked,
  activeChannelId: 'channel-2',
  enableTtsCommand: true,
  ttsRate: 1,
  ttsNotificationMode: TtsNotificationMode.directMessagesAndMentions,
  locale: null,
  l10n: testL10n,
  deduper: TtsRecentMessageDeduper(),
  highlighted: highlighted,
);

void main() {
  // Party: a highlight word (lib/party/highlight_words) counts as a
  // mention for "DMs and mentions only".
  group('passesIncomingTtsCheapGate with highlight words', () {
    test('a highlighted guild message is spoken', () {
      expect(
        passesIncomingTtsCheapGate(_ttsContext(highlighted: true)),
        isTrue,
      );
    });

    test('without the highlight it stays silent', () {
      expect(
        passesIncomingTtsCheapGate(_ttsContext(highlighted: false)),
        isFalse,
      );
    });

    test('a blocked author stays silent', () {
      expect(
        passesIncomingTtsCheapGate(
          _ttsContext(highlighted: true, blocked: const <String>{'other'}),
        ),
        isFalse,
      );
    });
  });

  group('isIncomingTtsMuted', () {
    test('guild no_messages without mute still speaks', () async {
      final FluxerDatabase db = await _guildDb();
      expect(
        await isIncomingTtsMuted(database: db, channelId: 'channel-1'),
        isFalse,
      );
    });

    test('guild mute blocks tts', () async {
      final FluxerDatabase db = await _guildDb(
        guildLevel: UserNotificationSettings.allMessages,
        muted: true,
      );
      expect(
        await isIncomingTtsMuted(database: db, channelId: 'channel-1'),
        isTrue,
      );
    });

    test('dm no_messages without mute still speaks', () async {
      final FluxerDatabase db = await _dmDb();
      expect(
        await isIncomingTtsMuted(database: db, channelId: 'dm-1'),
        isFalse,
      );
    });

    test('muted dm blocks tts', () async {
      final FluxerDatabase db = await _dmDb(
        dmLevel: UserNotificationSettings.allMessages,
        muted: true,
      );
      expect(await isIncomingTtsMuted(database: db, channelId: 'dm-1'), isTrue);
    });

    test('unknown channel is treated as muted', () async {
      final FluxerDatabase db = openTestDatabase();
      expect(
        await isIncomingTtsMuted(database: db, channelId: 'missing'),
        isTrue,
      );
    });
  });
}
