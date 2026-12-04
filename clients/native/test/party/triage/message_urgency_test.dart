import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/message_urgency_sdk.dart';
import 'package:fluxer_dart/export.dart';

MessageResponseSchema _message({
  List<String> mentions = const <String>[],
  List<String> mentionRoles = const <String>[],
  bool mentionEveryone = false,
}) => MessageResponseSchema.fromJson(<String, Object?>{
  'id': '1',
  'channel_id': 'c1',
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
  'mention_everyone': mentionEveryone,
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
  'mention_roles': mentionRoles,
});

PartyUrgency _classify(
  MessageResponseSchema message, {
  bool isDm = false,
  bool viewing = false,
  bool team = false,
}) => classifyMessageUrgency(
  isDm: isDm,
  mentionsMeDirectly: mentionsUserDirectly(message, 'me'),
  viewingChannel: viewing,
  isTeamChannel: team,
);

void main() {
  test('a role or @everyone mention is normal', () {
    expect(
      _classify(_message(mentionRoles: <String>['role1'])),
      PartyUrgency.normal,
    );
    expect(_classify(_message(mentionEveryone: true)), PartyUrgency.normal);
    expect(
      _classify(_message(mentions: <String>['someone-else'])),
      PartyUrgency.normal,
    );
  });

  test('a direct @mention of me or a DM is direct', () {
    expect(_classify(_message(mentions: <String>['me'])), PartyUrgency.direct);
    expect(_classify(_message(), isDm: true), PartyUrgency.direct);
    // A direct mention outranks the voice channel.
    expect(
      _classify(_message(mentions: <String>['me']), team: true),
      PartyUrgency.direct,
    );
  });

  test('a message in the connected voice channel is team', () {
    expect(_classify(_message(), team: true), PartyUrgency.team);
  });

  test('the channel being viewed is ambient, whatever else applies', () {
    expect(_classify(_message(), viewing: true), PartyUrgency.ambient);
    expect(
      _classify(_message(mentions: <String>['me']), isDm: true, viewing: true),
      PartyUrgency.ambient,
    );
  });
}
