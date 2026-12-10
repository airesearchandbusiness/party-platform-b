import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/channels.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/core/push/notification/sound.dart';
import 'package:fluxer_app/party/push_sounds/party_push_channels.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_policy.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_snapshot.dart';

import '../../helpers/test_l10n.dart';

const String _me = 'u1';

const Map<String, String> _dm = <String, String>{
  'guild_id': '@me',
  'target_user_id': _me,
};
const Map<String, String> _guild = <String, String>{
  'guild_id': 'g1',
  'target_user_id': _me,
};
const Map<String, String> _forum = <String, String>{
  'guild_id': 'g1',
  'notif_type_id': '9',
  'parent_id': 'forum-1',
  'target_user_id': _me,
};
const Map<String, String> _clear = <String, String>{
  'guild_id': 'g1',
  'type': kPushNotificationClearType,
  'target_user_id': _me,
};

PartyPushCueSnapshot _snapshot({
  String userId = _me,
  bool partySounds = true,
  bool mentionSound = true,
  bool streamerMutesSounds = false,
  String username = 'neo',
  String? globalName = 'Thomas',
  Map<String, String> guildNicknames = const <String, String>{},
}) => PartyPushCueSnapshot(
  userId: userId,
  partySounds: partySounds,
  mentionSound: mentionSound,
  streamerMutesSounds: streamerMutesSounds,
  username: username,
  globalName: globalName,
  guildNicknames: guildNicknames,
);

PartyPushChannelChoice _resolve(
  Map<String, String> payload, {
  String? body = 'hey @neo',
  bool soundEnabled = true,
  PartyPushCueSnapshot? snapshot,
  bool noSnapshot = false,
  Map<String, PartyUpstreamChannelState> upstreamChannels =
      const <String, PartyUpstreamChannelState>{},
}) => resolvePartyPushChannel(
  payload: payload,
  body: body,
  soundEnabled: soundEnabled,
  snapshot: noSnapshot ? null : snapshot ?? _snapshot(),
  upstreamChannels: upstreamChannels,
);

const PartyPushCueSnapshot _nicknamed = PartyPushCueSnapshot(
  userId: _me,
  partySounds: true,
  mentionSound: true,
  streamerMutesSounds: false,
  username: 'neo',
  globalName: 'Thomas',
  guildNicknames: <String, String>{'g1': 'Chosen'},
);

AndroidNotificationChannel _channel(
  String id, {
  Importance importance = Importance.high,
  bool playSound = true,
  AndroidNotificationSound? sound,
  bool enableVibration = true,
}) => AndroidNotificationChannel(
  id,
  id,
  importance: importance,
  playSound: playSound,
  sound: sound,
  enableVibration: enableVibration,
);

void main() {
  group('resolvePartyPushChannel (a) defers to upstream', () {
    test('for a clear payload', () {
      expect(_resolve(_clear), PartyPushChannelChoice.upstream);
    });

    test('when upstream mutes the type (soundEnabled false)', () {
      expect(
        _resolve(_dm, soundEnabled: false),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(_guild, soundEnabled: false),
        PartyPushChannelChoice.upstream,
      );
    });

    test('without a snapshot', () {
      expect(_resolve(_dm, noSnapshot: true), PartyPushChannelChoice.upstream);
    });

    test('when Party sounds are off', () {
      expect(
        _resolve(_dm, snapshot: _snapshot(partySounds: false)),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(_guild, snapshot: _snapshot(partySounds: false)),
        PartyPushChannelChoice.upstream,
      );
    });

    test('when the snapshot belongs to another account', () {
      expect(
        _resolve(_dm, snapshot: _snapshot(userId: 'other')),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(const <String, String>{'guild_id': '@me'}),
        PartyPushChannelChoice.upstream,
      );
    });
  });

  group('resolvePartyPushChannel', () {
    test('(b) streamer mode keeps the notification but silences it', () {
      final PartyPushCueSnapshot muted = _snapshot(streamerMutesSounds: true);
      expect(
        _resolve(_dm, snapshot: muted),
        PartyPushChannelChoice.silentDirectMessage,
      );
      expect(
        _resolve(_guild, snapshot: muted),
        PartyPushChannelChoice.silentMessage,
      );
      expect(
        _resolve(_guild, body: 'no mention', snapshot: muted),
        PartyPushChannelChoice.silentMessage,
      );
    });

    test('(c) a DM uses the Party DM channel', () {
      expect(
        _resolve(_dm, body: 'hi'),
        PartyPushChannelChoice.partyDirectMessage,
      );
      expect(
        _resolve(const <String, String>{'target_user_id': _me}, body: 'hi'),
        PartyPushChannelChoice.partyDirectMessage,
      );
    });

    test('(d) a new forum post stays upstream, even naming the player', () {
      expect(_resolve(_forum), PartyPushChannelChoice.upstream);
    });

    test('(e) a guild message naming the player uses the mention channel', () {
      expect(_resolve(_guild), PartyPushChannelChoice.partyMention);
    });

    test('(e) with the Mention sound off it is silent, as on desktop', () {
      expect(
        _resolve(_guild, snapshot: _snapshot(mentionSound: false)),
        PartyPushChannelChoice.silentMessage,
      );
    });

    test('(f) any other guild message stays upstream', () {
      expect(
        _resolve(_guild, body: 'gg everyone'),
        PartyPushChannelChoice.upstream,
      );
    });

    test('a null, empty or hidden-preview body stays upstream', () {
      for (final String? body in <String?>[null, '', 'New message']) {
        expect(
          _resolve(_guild, body: body),
          PartyPushChannelChoice.upstream,
          reason: '$body',
        );
      }
    });

    test('the nickname counts only in its own guild', () {
      expect(
        _resolve(_guild, body: '@Chosen look', snapshot: _nicknamed),
        PartyPushChannelChoice.partyMention,
      );
      expect(
        _resolve(
          const <String, String>{'guild_id': 'g2', 'target_user_id': _me},
          body: '@Chosen look',
          snapshot: _nicknamed,
        ),
        PartyPushChannelChoice.upstream,
      );
    });

    test('with a nickname, the username and global name are someone else', () {
      expect(
        _resolve(_guild, body: '@Thomas look', snapshot: _nicknamed),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(_guild, body: '@neo look', snapshot: _nicknamed),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(
          const <String, String>{'guild_id': 'g2', 'target_user_id': _me},
          body: '@Thomas look',
          snapshot: _nicknamed,
        ),
        PartyPushChannelChoice.partyMention,
      );
    });

    test('streamer muting does not depend on the Party sounds setting', () {
      final PartyPushCueSnapshot offMuted = _snapshot(
        partySounds: false,
        streamerMutesSounds: true,
      );
      expect(
        _resolve(_dm, snapshot: offMuted),
        PartyPushChannelChoice.silentDirectMessage,
      );
      expect(
        _resolve(_guild, snapshot: offMuted),
        PartyPushChannelChoice.silentMessage,
      );
    });
  });

  group('resolvePartyPushChannel respects the upstream channels', () {
    const Map<String, PartyUpstreamChannelState> quietDm =
        <String, PartyUpstreamChannelState>{
          kAndroidPushDirectMessageChannelId:
              PartyUpstreamChannelState.quietened,
        };
    const Map<String, PartyUpstreamChannelState> quietMessages =
        <String, PartyUpstreamChannelState>{
          kAndroidPushMessageChannelId: PartyUpstreamChannelState.quietened,
        };
    const Map<String, PartyUpstreamChannelState> customDm =
        <String, PartyUpstreamChannelState>{
          kAndroidPushDirectMessageChannelId:
              PartyUpstreamChannelState.customised,
        };
    const Map<String, PartyUpstreamChannelState> customMessages =
        <String, PartyUpstreamChannelState>{
          kAndroidPushMessageChannelId: PartyUpstreamChannelState.customised,
        };
    final PartyPushCueSnapshot muted = _snapshot(streamerMutesSounds: true);

    test('a blocked or silenced DM channel keeps DMs upstream', () {
      expect(
        _resolve(_dm, upstreamChannels: quietDm),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(_dm, upstreamChannels: quietDm, snapshot: muted),
        PartyPushChannelChoice.upstream,
      );
      // Only the DM channel was touched: mentions still get Party's sound.
      expect(
        _resolve(_guild, upstreamChannels: quietDm),
        PartyPushChannelChoice.partyMention,
      );
    });

    test('a blocked or silenced Messages channel keeps mentions upstream', () {
      expect(
        _resolve(_guild, upstreamChannels: quietMessages),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(
          _guild,
          upstreamChannels: quietMessages,
          snapshot: _snapshot(mentionSound: false),
        ),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(_guild, upstreamChannels: quietMessages, snapshot: muted),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(_dm, upstreamChannels: quietMessages),
        PartyPushChannelChoice.partyDirectMessage,
      );
    });

    test('another sound or no vibration keeps the channel upstream', () {
      expect(
        _resolve(_dm, upstreamChannels: customDm),
        PartyPushChannelChoice.upstream,
      );
      expect(
        _resolve(_guild, upstreamChannels: customMessages),
        PartyPushChannelChoice.upstream,
      );
    });

    test('streamer mode still silences a customised channel', () {
      expect(
        _resolve(_dm, upstreamChannels: customDm, snapshot: muted),
        PartyPushChannelChoice.silentDirectMessage,
      );
      expect(
        _resolve(_guild, upstreamChannels: customMessages, snapshot: muted),
        PartyPushChannelChoice.silentMessage,
      );
    });

    test('standard channels change nothing', () {
      const Map<String, PartyUpstreamChannelState> standard =
          <String, PartyUpstreamChannelState>{
            kAndroidPushDirectMessageChannelId:
                PartyUpstreamChannelState.standard,
            kAndroidPushMessageChannelId: PartyUpstreamChannelState.standard,
          };
      expect(
        _resolve(_dm, upstreamChannels: standard),
        PartyPushChannelChoice.partyDirectMessage,
      );
      expect(
        _resolve(_guild, upstreamChannels: standard),
        PartyPushChannelChoice.partyMention,
      );
    });
  });

  group('partyUpstreamChannelStates', () {
    test('reads each upstream sounding channel', () {
      final Map<String, PartyUpstreamChannelState> states =
          partyUpstreamChannelStates(<AndroidNotificationChannel>[
            _channel(
              kAndroidPushMessageChannelId,
              sound: kPushNotificationMessageAndroidSound,
            ),
            _channel(
              kAndroidPushDirectMessageChannelId,
              sound: kPushNotificationDirectMessageAndroidSound,
            ),
            _channel(
              kAndroidPushForumThreadCreatedChannelId,
              importance: Importance.none,
              sound: kPushNotificationMessageAndroidSound,
            ),
            _channel(kAndroidPushSilentMessageChannelId, playSound: false),
            _channel(kPartyPushDirectMessageChannelId, playSound: false),
          ]);
      expect(states, <String, PartyUpstreamChannelState>{
        kAndroidPushMessageChannelId: PartyUpstreamChannelState.standard,
        kAndroidPushDirectMessageChannelId: PartyUpstreamChannelState.standard,
        kAndroidPushForumThreadCreatedChannelId:
            PartyUpstreamChannelState.quietened,
      });
    });

    test('blocked, lowered or soundless is quietened', () {
      for (final AndroidNotificationChannel channel
          in <AndroidNotificationChannel>[
            _channel(
              kAndroidPushDirectMessageChannelId,
              importance: Importance.none,
              sound: kPushNotificationDirectMessageAndroidSound,
            ),
            _channel(
              kAndroidPushDirectMessageChannelId,
              importance: Importance.min,
              sound: kPushNotificationDirectMessageAndroidSound,
            ),
            _channel(
              kAndroidPushDirectMessageChannelId,
              importance: Importance.low,
              sound: kPushNotificationDirectMessageAndroidSound,
            ),
            _channel(kAndroidPushDirectMessageChannelId, playSound: false),
          ]) {
        expect(
          partyUpstreamChannelStates(<AndroidNotificationChannel>[channel]),
          <String, PartyUpstreamChannelState>{
            kAndroidPushDirectMessageChannelId:
                PartyUpstreamChannelState.quietened,
          },
          reason: '${channel.importance} ${channel.playSound}',
        );
      }
    });

    test('default importance is not lowered', () {
      expect(
        partyUpstreamChannelStates(<AndroidNotificationChannel>[
          _channel(
            kAndroidPushMessageChannelId,
            importance: Importance.defaultImportance,
            sound: kPushNotificationMessageAndroidSound,
          ),
        ]),
        <String, PartyUpstreamChannelState>{
          kAndroidPushMessageChannelId: PartyUpstreamChannelState.standard,
        },
      );
    });

    test('another sound or no vibration is customised', () {
      for (final AndroidNotificationChannel channel
          in <AndroidNotificationChannel>[
            _channel(
              kAndroidPushMessageChannelId,
              sound: kPushNotificationDirectMessageAndroidSound,
            ),
            _channel(
              kAndroidPushMessageChannelId,
              sound: const UriAndroidNotificationSound(
                'content://media/internal/audio/media/42',
              ),
            ),
            _channel(kAndroidPushMessageChannelId),
            _channel(
              kAndroidPushMessageChannelId,
              sound: kPushNotificationMessageAndroidSound,
              enableVibration: false,
            ),
          ]) {
        expect(
          partyUpstreamChannelStates(<AndroidNotificationChannel>[channel]),
          <String, PartyUpstreamChannelState>{
            kAndroidPushMessageChannelId: PartyUpstreamChannelState.customised,
          },
          reason: '${channel.sound?.sound} ${channel.enableVibration}',
        );
      }
    });
  });

  group('pushBodyMentionsPlayer', () {
    const List<String> names = <String>['Name'];

    test('needs the whole name', () {
      expect(pushBodyMentionsPlayer('hi @NameX', names), isFalse);
      expect(pushBodyMentionsPlayer('hi @Name_2', names), isFalse);
      expect(pushBodyMentionsPlayer('hi @Name.x', names), isFalse);
      expect(pushBodyMentionsPlayer('hi Name', names), isFalse);
    });

    test('allows punctuation and the end of the text after the name', () {
      expect(pushBodyMentionsPlayer('hi @Name', names), isTrue);
      expect(pushBodyMentionsPlayer('hi @Name.', names), isTrue);
      expect(pushBodyMentionsPlayer('hi @Name,', names), isTrue);
      expect(pushBodyMentionsPlayer('@Name, come', names), isTrue);
      expect(pushBodyMentionsPlayer('@Name... ok', names), isTrue);
    });

    test('finds a later occurrence after a partial one', () {
      expect(pushBodyMentionsPlayer('@NameX and @Name', names), isTrue);
    });

    test('ignores case', () {
      expect(pushBodyMentionsPlayer('yo @nAmE!', names), isTrue);
    });

    test('matches a global name and a nickname', () {
      final List<String> forG1 = partyPushNamesFor(_nicknamed, 'g1');
      expect(forG1, <String>['Chosen']);
      expect(pushBodyMentionsPlayer('@Chosen push', forG1), isTrue);
      final List<String> elsewhere = partyPushNamesFor(_nicknamed, null);
      expect(elsewhere, <String>['neo', 'Thomas']);
      expect(pushBodyMentionsPlayer('@Thomas push', elsewhere), isTrue);
      expect(partyPushNamesFor(_nicknamed, 'g2'), <String>['neo', 'Thomas']);
    });

    test('drops repeated names', () {
      expect(partyPushNamesFor(_snapshot(globalName: 'neo'), 'g1'), <String>[
        'neo',
      ]);
    });

    test('treats regex characters in a name literally', () {
      expect(pushBodyMentionsPlayer('@a.b+c', <String>['a.b+c']), isTrue);
      expect(pushBodyMentionsPlayer('@axb+c', <String>['a.b+c']), isFalse);
      expect(pushBodyMentionsPlayer('@[x](y)', <String>['[x](y)']), isTrue);
      expect(pushBodyMentionsPlayer(r'@a\d', <String>[r'a\d']), isTrue);
      expect(pushBodyMentionsPlayer('@a1', <String>[r'a\d']), isFalse);
    });

    test('ignores blank names, @everyone and @here', () {
      expect(pushBodyMentionsPlayer('@ hi', <String>['', ' ']), isFalse);
      expect(
        pushBodyMentionsPlayer('@everyone @here', <String>['everyone', 'here']),
        isFalse,
      );
      expect(pushBodyMentionsPlayer('@everyone', <String>['Name']), isFalse);
    });

    test('known false positive: a role named like the player matches', () {
      expect(pushBodyMentionsPlayer('ping @Name', <String>['name']), isTrue);
    });

    test('a null or empty body never matches', () {
      expect(pushBodyMentionsPlayer(null, names), isFalse);
      expect(pushBodyMentionsPlayer('', names), isFalse);
    });
  });

  group('partyAndroidPushChannelFor', () {
    test('maps every choice', () {
      for (final PartyPushChannelChoice choice
          in PartyPushChannelChoice.values) {
        final PartyAndroidPushChannel channel = partyAndroidPushChannelFor(
          choice,
          _dm,
        );
        final PartyAndroidPushChannel expected = switch (choice) {
          PartyPushChannelChoice.upstream => (
            id: kAndroidPushDirectMessageChannelId,
            name: testL10n.notificationChannelDirectMessages,
            description: testL10n.notificationChannelDescription,
            sound: kPushNotificationDirectMessageAndroidSound,
          ),
          PartyPushChannelChoice.silentDirectMessage => (
            id: kAndroidPushSilentDirectMessageChannelId,
            name: testL10n.notificationChannelDirectMessagesSilent,
            description: testL10n.notificationChannelDescription,
            sound: null,
          ),
          PartyPushChannelChoice.silentMessage => (
            id: kAndroidPushSilentMessageChannelId,
            name: testL10n.notificationChannelMessagesSilent,
            description: testL10n.notificationChannelDescription,
            sound: null,
          ),
          PartyPushChannelChoice.partyDirectMessage => (
            id: kPartyPushDirectMessageChannelId,
            name: testL10n.partyNotificationChannelDirectMessages(
              kPartyPushChannelProductName,
            ),
            description: testL10n.partyNotificationChannelDescription(
              kPartyPushChannelProductName,
            ),
            sound: kPartyPushDirectMessageAndroidSound,
          ),
          PartyPushChannelChoice.partyMention => (
            id: kPartyPushMentionChannelId,
            name: testL10n.partyNotificationChannelMentions(
              kPartyPushChannelProductName,
            ),
            description: testL10n.partyNotificationChannelDescription(
              kPartyPushChannelProductName,
            ),
            sound: kPartyPushMentionAndroidSound,
          ),
        };
        expect(channel.id, expected.id, reason: '$choice');
        expect(channel.name, expected.name, reason: '$choice');
        expect(channel.description, expected.description, reason: '$choice');
        expect(_soundName(channel.sound), _soundName(expected.sound));
      }
    });

    test('upstream follows the payload type', () {
      final PartyAndroidPushChannel guild = partyAndroidPushChannelFor(
        PartyPushChannelChoice.upstream,
        _guild,
      );
      expect(guild.id, kAndroidPushMessageChannelId);
      expect(_soundName(guild.sound), kPushNotificationMessageSoundRaw);
      final PartyAndroidPushChannel forum = partyAndroidPushChannelFor(
        PartyPushChannelChoice.upstream,
        _forum,
      );
      expect(forum.id, kAndroidPushForumThreadCreatedChannelId);
    });
  });
}

String? _soundName(AndroidNotificationSound? sound) => sound?.sound;
