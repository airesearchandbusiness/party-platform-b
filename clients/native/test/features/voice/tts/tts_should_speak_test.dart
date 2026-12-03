import 'dart:ui' as ui;

import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/voice/tts/tts_incoming_message_handler.dart';
import 'package:fluxer_app/features/voice/tts/tts_rate_utils.dart';
import 'package:fluxer_app/features/voice/tts/tts_should_speak.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_dart/export.dart';
import 'package:test/test.dart';

bool _speaks(
  TtsNotificationMode mode, {
  bool isUrgent = false,
  bool isExplicitTts = false,
}) => shouldSpeakIncomingMessage(
  mode: mode,
  enableTtsCommand: true,
  isExplicitTts: isExplicitTts,
  isSelf: false,
  isSystemMessage: false,
  messageChannelId: '1',
  activeChannelId: '2',
  isUrgent: isUrgent,
);

Message _message({List<String> mentions = const <String>[]}) => Message.fromSdk(
  MessageResponseSchema.fromJson(<String, Object?>{
    'id': '10',
    'channel_id': '1',
    'author': <String, Object?>{
      'id': 'other',
      'username': 'user',
      'discriminator': '0001',
      'flags': 0,
    },
    'content': 'hello',
    'timestamp': '2020-01-01T00:00:00.000Z',
    'type': 0,
    'flags': 0,
    'pinned': false,
    'mention_everyone': false,
    'tts': false,
    'mentions': <Object?>[
      for (final String id in mentions)
        <String, Object?>{
          'id': id,
          'username': 'u$id',
          'discriminator': '0001',
          'flags': 0,
        },
    ],
    'mention_roles': <Object?>[],
  }),
  currentUserId: 'me',
);

bool _passesGate({required Message message, bool isDm = false}) =>
    passesIncomingTtsCheapGate(
      TtsIncomingMessageContext(
        message: message,
        currentUserId: 'me',
        blockedUserIds: const <String>{},
        activeChannelId: '2',
        enableTtsCommand: false,
        ttsRate: 1,
        ttsNotificationMode: TtsNotificationMode.directMessagesAndMentions,
        locale: null,
        l10n: lookupFluxerLocalizations(const ui.Locale('en')),
        deduper: TtsRecentMessageDeduper(),
        isDm: isDm,
      ),
    );

void main() {
  group('tts_rate_utils', () {
    test('clampTtsRate bounds values', () {
      expect(clampTtsRate(0), kMinTtsRate);
      expect(clampTtsRate(5), kMaxTtsRate);
      expect(clampTtsRate(1.2), 1.2);
    });

    test('nearestTtsRate picks closest option', () {
      expect(nearestTtsRate(0.12), 0.1);
      expect(nearestTtsRate(0.8), 1.0);
      expect(nearestTtsRate(1.4), 1.5);
    });
  });

  group('shouldSpeakIncomingMessage', () {
    test('never mode only speaks explicit tts when enabled', () {
      expect(
        shouldSpeakIncomingMessage(
          mode: TtsNotificationMode.never,
          enableTtsCommand: true,
          isExplicitTts: true,
          isSelf: false,
          isSystemMessage: false,
          messageChannelId: '1',
          activeChannelId: '2',
        ),
        isTrue,
      );
      expect(
        shouldSpeakIncomingMessage(
          mode: TtsNotificationMode.never,
          enableTtsCommand: true,
          isExplicitTts: false,
          isSelf: false,
          isSystemMessage: false,
          messageChannelId: '1',
          activeChannelId: '1',
        ),
        isFalse,
      );
      expect(
        shouldSpeakIncomingMessage(
          mode: TtsNotificationMode.never,
          enableTtsCommand: false,
          isExplicitTts: true,
          isSelf: false,
          isSystemMessage: false,
          messageChannelId: '1',
          activeChannelId: '1',
        ),
        isFalse,
      );
    });

    test('all channels mode speaks when /tts command is disabled', () {
      expect(
        shouldSpeakIncomingMessage(
          mode: TtsNotificationMode.forAllChannels,
          enableTtsCommand: false,
          isExplicitTts: false,
          isSelf: false,
          isSystemMessage: false,
          messageChannelId: '1',
          activeChannelId: '2',
        ),
        isTrue,
      );
    });

    test('skips own non-system messages', () {
      expect(
        shouldSpeakIncomingMessage(
          mode: TtsNotificationMode.forAllChannels,
          enableTtsCommand: true,
          isExplicitTts: false,
          isSelf: true,
          isSystemMessage: false,
          messageChannelId: '1',
          activeChannelId: '1',
        ),
        isFalse,
      );
    });

    test('current channel mode requires active channel match', () {
      expect(
        shouldSpeakIncomingMessage(
          mode: TtsNotificationMode.forCurrentChannel,
          enableTtsCommand: true,
          isExplicitTts: false,
          isSelf: false,
          isSystemMessage: false,
          messageChannelId: '1',
          activeChannelId: '2',
        ),
        isFalse,
      );
      expect(
        shouldSpeakIncomingMessage(
          mode: TtsNotificationMode.forCurrentChannel,
          enableTtsCommand: true,
          isExplicitTts: false,
          isSelf: false,
          isSystemMessage: false,
          messageChannelId: '1',
          activeChannelId: '1',
        ),
        isTrue,
      );
    });
  });

  group('DMs and mentions only', () {
    test('stored indexes of the upstream modes do not move', () {
      expect(TtsNotificationMode.forAllChannels.index, 0);
      expect(TtsNotificationMode.forCurrentChannel.index, 1);
      expect(TtsNotificationMode.never.index, 2);
      expect(TtsNotificationMode.directMessagesAndMentions.index, 3);
      expect(
        TtsNotificationMode.values.last,
        TtsNotificationMode.directMessagesAndMentions,
      );
    });

    test('speaks urgent messages in any channel and nothing else', () {
      expect(
        _speaks(TtsNotificationMode.directMessagesAndMentions, isUrgent: true),
        isTrue,
      );
      expect(_speaks(TtsNotificationMode.directMessagesAndMentions), isFalse);
      expect(
        _speaks(
          TtsNotificationMode.directMessagesAndMentions,
          isExplicitTts: true,
        ),
        isTrue,
      );
      // Urgency does not change the other modes.
      expect(_speaks(TtsNotificationMode.never, isUrgent: true), isFalse);
      expect(_speaks(TtsNotificationMode.forAllChannels), isTrue);
    });

    test('the handler treats a DM or a mention of me as urgent', () {
      expect(_passesGate(message: _message(), isDm: true), isTrue);
      expect(_passesGate(message: _message(mentions: <String>['me'])), isTrue);
      expect(_passesGate(message: _message()), isFalse);
      expect(
        _passesGate(message: _message(mentions: <String>['someone'])),
        isFalse,
      );
    });
  });

  group('triage for speech', () {
    test('streamer mode muting sounds blocks speech for a DM', () {
      expect(
        decideTriage(
          PartyUrgency.direct,
          const TriageContext(streamerDisablesSounds: true),
        ).tts,
        isFalse,
      );
    });

    test('Game mode keeps speech for the voice channel only', () {
      const TriageContext game = TriageContext(gameMode: true);
      expect(decideTriage(PartyUrgency.team, game).tts, isTrue);
      expect(decideTriage(PartyUrgency.normal, game).tts, isFalse);
    });

    test('DND turns speech off', () {
      expect(
        decideTriage(
          PartyUrgency.direct,
          const TriageContext(selfDnd: true),
        ).tts,
        isFalse,
      );
    });
  });
}
