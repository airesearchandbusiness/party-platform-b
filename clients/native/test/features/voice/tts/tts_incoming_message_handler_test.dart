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
  TtsNotificationMode mode = TtsNotificationMode.directMessagesAndMentions,
  bool isDm = false,
  int flags = 0,
  bool explicitTts = false,
  bool enableTtsCommand = true,
  String content = 'tank?',
  String? hiddenInviteLabel,
}) => TtsIncomingMessageContext(
  message: Message(
    id: '1',
    channelId: 'channel-1',
    authorId: 'other',
    authorName: 'Other',
    content: content,
    timestamp: DateTime.utc(2026),
    flags: flags,
    tts: explicitTts,
  ),
  currentUserId: 'me',
  blockedUserIds: blocked,
  activeChannelId: mode == TtsNotificationMode.forCurrentChannel
      ? 'channel-1'
      : 'channel-2',
  enableTtsCommand: enableTtsCommand,
  ttsRate: 1,
  ttsNotificationMode: mode,
  locale: null,
  l10n: testL10n,
  deduper: TtsRecentMessageDeduper(),
  highlighted: highlighted,
  hiddenInviteLabel: hiddenInviteLabel,
  isDm: isDm,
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

  // Party: a ready check is such a message.
  group('passesIncomingTtsCheapGate with a silent message', () {
    bool speaks(
      TtsNotificationMode mode, {
      bool explicitTts = false,
      bool enableTtsCommand = true,
      int flags = messageFlagSuppressNotifications,
    }) => passesIncomingTtsCheapGate(
      _ttsContext(
        highlighted: false,
        mode: mode,
        isDm: true,
        flags: flags,
        explicitTts: explicitTts,
        enableTtsCommand: enableTtsCommand,
      ),
    );

    test('it is not read by the modes that alert', () {
      for (final TtsNotificationMode mode in <TtsNotificationMode>[
        TtsNotificationMode.directMessagesAndMentions,
        TtsNotificationMode.forAllChannels,
      ]) {
        expect(speaks(mode, flags: 0), isTrue, reason: '$mode, ordinary');
        expect(speaks(mode), isFalse, reason: '$mode, silent');
      }
    });

    test('the open chat is still read in full when the player chose that', () {
      expect(speaks(TtsNotificationMode.forCurrentChannel), isTrue);
    });

    test('a /tts message is still spoken unless /tts is off', () {
      for (final TtsNotificationMode mode in TtsNotificationMode.values) {
        expect(speaks(mode, explicitTts: true), isTrue, reason: '$mode');
      }
      expect(
        speaks(
          TtsNotificationMode.forAllChannels,
          explicitTts: true,
          enableTtsCommand: false,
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

  test('an invite link is not read out in streamer mode', () async {
    final FluxerDatabase db = await _guildDb();
    Future<String?> spoken(String? hiddenInviteLabel) => buildIncomingTtsText(
      context: _ttsContext(
        highlighted: false,
        content: 'join https://fluxer.gg/sEcReT42',
        hiddenInviteLabel: hiddenInviteLabel,
      ),
      database: db,
    );
    expect(await spoken(null), contains('sEcReT42'));
    final String? hidden = await spoken('Invite link hidden');
    expect(hidden, isNot(contains('sEcReT42')));
    expect(hidden, contains('Invite link hidden'));
  });
}
