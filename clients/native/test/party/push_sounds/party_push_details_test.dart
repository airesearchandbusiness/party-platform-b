import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/channels.dart';
import 'package:fluxer_app/core/push/android/conversation/history.dart';
import 'package:fluxer_app/core/push/android/conversation/messaging_style.dart';
import 'package:fluxer_app/party/push_sounds/party_push_channels.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_policy.dart';

import '../../helpers/test_l10n.dart';

const Map<String, String> _guild = <String, String>{'guild_id': 'g1'};
const Map<String, String> _dm = <String, String>{'guild_id': '@me'};
const Map<String, String> _forum = <String, String>{
  'guild_id': 'g1',
  'notif_type_id': '9',
  'parent_id': 'forum-1',
};

AndroidNotificationDetails _details(
  Map<String, String> payload, {
  bool soundEnabled = true,
  bool alert = true,
  PartyPushChannelChoice? partyChoice,
}) {
  const List<PushConversationLine> lines = <PushConversationLine>[
    PushConversationLine(
      messageId: '1',
      senderName: 'Alice',
      senderKey: 'a',
      body: 'hey @neo',
      timestampMs: 1000,
    ),
  ];
  if (partyChoice == null) {
    return buildAndroidConversationNotificationDetails(
      payload: payload,
      lines: lines,
      conversationTag: 'channel:1',
      alert: alert,
      soundEnabled: soundEnabled,
    );
  }
  return buildAndroidConversationNotificationDetails(
    payload: payload,
    lines: lines,
    conversationTag: 'channel:1',
    alert: alert,
    soundEnabled: soundEnabled,
    partyChoice: partyChoice,
  );
}

List<Object?> _shape(AndroidNotificationDetails d) => <Object?>[
  d.channelId,
  d.channelName,
  d.channelDescription,
  d.sound?.sound,
  d.playSound,
  d.onlyAlertOnce,
  d.enableVibration,
  d.importance,
  d.priority,
];

void main() {
  test('upstream: no parameter and an explicit upstream are identical', () {
    for (final Map<String, String> payload in <Map<String, String>>[
      _dm,
      _guild,
      _forum,
    ]) {
      for (final bool soundEnabled in <bool>[true, false]) {
        for (final bool alert in <bool>[true, false]) {
          expect(
            _shape(
              _details(
                payload,
                soundEnabled: soundEnabled,
                alert: alert,
                partyChoice: PartyPushChannelChoice.upstream,
              ),
            ),
            _shape(_details(payload, soundEnabled: soundEnabled, alert: alert)),
            reason: '$payload sound=$soundEnabled alert=$alert',
          );
        }
      }
    }
  });

  test('the Party DM choice uses the Party DM channel and sound', () {
    final AndroidNotificationDetails d = _details(
      _dm,
      partyChoice: PartyPushChannelChoice.partyDirectMessage,
    );
    expect(d.channelId, kPartyPushDirectMessageChannelId);
    expect(d.channelName, partyPushDirectMessageChannelName(testL10n));
    expect(d.channelDescription, partyPushChannelDescription(testL10n));
    expect(d.sound?.sound, kPartyPushDirectMessageSoundRaw);
    expect(d.playSound, isTrue);
    expect(d.importance, Importance.high);
    expect(d.priority, Priority.high);
    expect(d.enableVibration, isTrue);
    expect(d.onlyAlertOnce, isFalse);
    expect(d.styleInformation, isA<MessagingStyleInformation>());
  });

  test('the Party mention choice uses the Party mention channel and sound', () {
    final AndroidNotificationDetails d = _details(
      _guild,
      partyChoice: PartyPushChannelChoice.partyMention,
    );
    expect(d.channelId, kPartyPushMentionChannelId);
    expect(d.channelName, partyPushMentionChannelName(testL10n));
    expect(d.sound?.sound, kPartyPushMentionSoundRaw);
    expect(d.playSound, isTrue);
  });

  test('the silent choices use upstream silent channels with no sound', () {
    final AndroidNotificationDetails dm = _details(
      _dm,
      partyChoice: PartyPushChannelChoice.silentDirectMessage,
    );
    expect(dm.channelId, kAndroidPushSilentDirectMessageChannelId);
    expect(dm.channelName, testL10n.notificationChannelDirectMessagesSilent);
    expect(dm.channelDescription, testL10n.notificationChannelDescription);
    expect(dm.sound, isNull);
    expect(dm.playSound, isFalse);
    expect(dm.enableVibration, isTrue);

    final AndroidNotificationDetails guild = _details(
      _guild,
      partyChoice: PartyPushChannelChoice.silentMessage,
    );
    expect(guild.channelId, kAndroidPushSilentMessageChannelId);
    expect(guild.channelName, testL10n.notificationChannelMessagesSilent);
    expect(guild.sound, isNull);
    expect(guild.playSound, isFalse);
  });

  test('a non-alerting update keeps the Party channel but plays nothing', () {
    for (final PartyPushChannelChoice choice in <PartyPushChannelChoice>[
      PartyPushChannelChoice.partyDirectMessage,
      PartyPushChannelChoice.partyMention,
    ]) {
      final AndroidNotificationDetails d = _details(
        _guild,
        alert: false,
        partyChoice: choice,
      );
      expect(d.channelId, startsWith('party_'), reason: '$choice');
      expect(d.sound, isNull);
      expect(d.playSound, isFalse);
      expect(d.onlyAlertOnce, isTrue);
      expect(d.enableVibration, isFalse);
    }
  });

  test('the created channels match what the notifications carry', () {
    final List<AndroidNotificationChannel> channels = partyAndroidPushChannels(
      testL10n,
    );
    expect(channels.map((AndroidNotificationChannel c) => c.id), <String>[
      kPartyPushDirectMessageChannelId,
      kPartyPushMentionChannelId,
    ]);
    final Map<String, AndroidNotificationDetails> posted =
        <String, AndroidNotificationDetails>{
          kPartyPushDirectMessageChannelId: _details(
            _dm,
            partyChoice: PartyPushChannelChoice.partyDirectMessage,
          ),
          kPartyPushMentionChannelId: _details(
            _guild,
            partyChoice: PartyPushChannelChoice.partyMention,
          ),
        };
    for (final AndroidNotificationChannel channel in channels) {
      final AndroidNotificationDetails details = posted[channel.id]!;
      expect(channel.name, details.channelName);
      expect(channel.description, details.channelDescription);
      expect(channel.importance, details.importance);
      expect(channel.sound?.sound, details.sound?.sound);
      expect(channel.playSound, isTrue);
    }
  });
}
