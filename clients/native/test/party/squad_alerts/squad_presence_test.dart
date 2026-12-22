import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/squad_alerts/squad_presence.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_dart/gateway.dart';

import 'support/squad_alert_fakes.dart';

const SquadSeat _adaSeat = SquadSeat(
  userId: kAda,
  guildId: kGuildId,
  channelId: kSquadId,
);

Set<SquadSeat> _seats(
  List<VoiceState> states, {
  SquadWatchList watch = kFriendsWatch,
}) => squadSeats(states, watch: watch, selfUserId: kSelf);

void main() {
  const SquadWatchList channelWatch = SquadWatchList(
    channels: <SquadWatchedChannel>[kSquadChannel],
  );

  test('watched people anywhere, others nowhere', () {
    expect(
      _seats(<VoiceState>[
        voiceState(kAda),
        voiceState(kStranger),
        voiceState(kSam, channelId: kOtherId),
      ]),
      <SquadSeat>{
        _adaSeat,
        const SquadSeat(userId: kSam, guildId: kGuildId, channelId: kOtherId),
      },
    );
  });

  test('everyone in a watched channel, but not elsewhere', () {
    expect(
      _seats(<VoiceState>[
        voiceState(kStranger),
        voiceState(kAda, channelId: kOtherId),
      ], watch: channelWatch).map((SquadSeat s) => s.userId),
      <String>[kStranger],
    );
  });

  test('not the player, direct calls or someone without a channel', () {
    expect(
      _seats(<VoiceState>[voiceState(kSelf)], watch: channelWatch),
      isEmpty,
    );
    expect(
      _seats(<VoiceState>[
        voiceState(kAda, guildId: null),
        voiceState(kAda, guildId: ''),
        voiceState(kSam, channelId: null),
      ]),
      isEmpty,
    );
  });

  test('not a bot', () {
    final VoiceState bot = VoiceState.fromJson(<String, dynamic>{
      'user_id': kStranger,
      'guild_id': kGuildId,
      'channel_id': kSquadId,
      'connection_id': 'c',
      'member': <String, Object?>{
        'user': <String, Object?>{
          'id': kStranger,
          'username': 'music',
          'discriminator': '0001',
          'flags': 0,
          'bot': true,
        },
        'roles': <String>[],
        'joined_at': '2020-01-01T00:00:00.000Z',
        'mute': false,
        'deaf': false,
      },
    });
    expect(bot.member?.user.bot, isTrue, reason: 'the fixture is a bot');
    expect(_seats(<VoiceState>[bot], watch: channelWatch), isEmpty);
  });

  test('two devices in one channel are one seat', () {
    expect(
      _seats(<VoiceState>[
        voiceState(kAda, connectionId: 'pc'),
        voiceState(kAda, connectionId: 'phone'),
      ]),
      <SquadSeat>{_adaSeat},
    );
  });
}
