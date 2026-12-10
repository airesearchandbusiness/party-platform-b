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
  Map<String, String> guildNicknames = const <String, String>{'g1': 'Chosen'},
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
}) => resolvePartyPushChannel(
  payload: payload,
  body: body,
  soundEnabled: soundEnabled,
  snapshot: noSnapshot ? null : snapshot ?? _snapshot(),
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
        _resolve(_guild, body: '@Chosen look'),
        PartyPushChannelChoice.partyMention,
      );
      expect(
        _resolve(const <String, String>{
          'guild_id': 'g2',
          'target_user_id': _me,
        }, body: '@Chosen look'),
        PartyPushChannelChoice.upstream,
      );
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
      final PartyPushCueSnapshot snapshot = _snapshot();
      final List<String> forG1 = partyPushNamesFor(snapshot, 'g1');
      expect(forG1, <String>['neo', 'Thomas', 'Chosen']);
      expect(pushBodyMentionsPlayer('@Thomas push', forG1), isTrue);
      expect(pushBodyMentionsPlayer('@Chosen push', forG1), isTrue);
      expect(partyPushNamesFor(snapshot, null), <String>['neo', 'Thomas']);
    });

    test('drops repeated names', () {
      expect(
        partyPushNamesFor(
          _snapshot(
            globalName: 'neo',
            guildNicknames: const <String, String>{'g1': 'neo'},
          ),
          'g1',
        ),
        <String>['neo'],
      );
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
