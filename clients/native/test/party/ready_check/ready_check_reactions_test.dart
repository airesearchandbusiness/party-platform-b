import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_reactions.dart';
import 'package:fluxer_dart/gateway.dart';

const String _channel = 'c1';
const String _message = 'm1';

const ReadyAnswer _yes = ReadyAnswer.ready;
const ReadyAnswer _no = ReadyAnswer.notReady;

List<ReadyCheckDelta> _deltas(GatewayEvent event) =>
    readyCheckDeltas(event, channelId: _channel, messageId: _message);

GatewayEvent _add({
  String channel = _channel,
  String message = _message,
  String user = 'a',
  ReactionEmoji emoji = const ReactionEmoji(name: kReadyEmoji),
}) => MessageReactionAddEvent(
  channelId: channel,
  messageId: message,
  userId: user,
  emoji: emoji,
);

ReadyCheckVotes _apply(
  List<ReadyCheckDelta> deltas, [
  ReadyCheckVotes from = const ReadyCheckVotes(),
]) => applyReadyCheckDeltas(from, deltas);

void main() {
  group('events', () {
    test('add', () {
      expect(_deltas(_add()), <ReadyCheckDelta>[
        const ReadyCheckAdd('a', _yes),
      ]);
      expect(
        _deltas(_add(emoji: const ReactionEmoji(name: kNotReadyEmoji))),
        <ReadyCheckDelta>[const ReadyCheckAdd('a', _no)],
      );
    });

    test('other channels, messages, emoji and empty ids do nothing', () {
      expect(_deltas(_add(channel: 'c2')), isEmpty);
      expect(_deltas(_add(message: 'm2')), isEmpty);
      expect(_deltas(_add(user: '')), isEmpty);
      expect(_deltas(_add(emoji: const ReactionEmoji(name: '👍'))), isEmpty);
      expect(
        _deltas(_add(emoji: const ReactionEmoji(name: '\u2705\uFE0F'))),
        isEmpty,
      );
    });

    test('a custom emoji with our name does nothing', () {
      expect(
        _deltas(
          _add(
            emoji: const ReactionEmoji(name: kReadyEmoji, id: '7'),
          ),
        ),
        isEmpty,
      );
    });

    test('remove, remove one emoji, remove all', () {
      expect(
        _deltas(
          const MessageReactionRemoveEvent(
            channelId: _channel,
            messageId: _message,
            userId: 'a',
            emoji: ReactionEmoji(name: kNotReadyEmoji),
          ),
        ),
        <ReadyCheckDelta>[const ReadyCheckRemove('a', _no)],
      );
      expect(
        _deltas(
          const MessageReactionRemoveEmojiEvent(
            channelId: _channel,
            messageId: _message,
            emoji: ReactionEmoji(name: kReadyEmoji),
          ),
        ),
        <ReadyCheckDelta>[const ReadyCheckClearAnswer(_yes)],
      );
      expect(
        _deltas(
          const MessageReactionRemoveAllEvent(
            channelId: _channel,
            messageId: _message,
          ),
        ),
        <ReadyCheckDelta>[const ReadyCheckClearAll()],
      );
    });

    test('grouped adds keep their order and skip malformed entries', () {
      final List<Object?> raw = <Object?>[
        <String, dynamic>{
          'user_id': 'a',
          'emoji': <String, dynamic>{'name': kReadyEmoji, 'id': null},
        },
        'not a map',
        null,
        <String, dynamic>{},
        <String, dynamic>{'user_id': 5, 'emoji': kReadyEmoji},
        <String, dynamic>{
          'user_id': 'x',
          'emoji': <String, dynamic>{'name': 3},
        },
        <String, dynamic>{
          'user_id': '',
          'emoji': <String, dynamic>{'name': kReadyEmoji},
        },
        <String, dynamic>{
          'user_id': 'y',
          'emoji': <String, dynamic>{'name': kReadyEmoji, 'id': '9'},
        },
        <String, dynamic>{
          'user_id': 'a',
          'emoji': <String, dynamic>{'name': kNotReadyEmoji},
        },
      ];
      expect(
        _deltas(
          MessageReactionAddManyEvent(
            channelId: _channel,
            messageId: _message,
            // As the parser hands it over: every read of an entry casts it.
            reactions: raw.cast<Map<String, dynamic>>(),
          ),
        ),
        <ReadyCheckDelta>[
          const ReadyCheckAdd('a', _yes),
          const ReadyCheckAdd('a', _no),
        ],
      );
      expect(
        _deltas(
          MessageReactionAddManyEvent(
            channelId: _channel,
            messageId: 'm2',
            reactions: raw.cast<Map<String, dynamic>>(),
          ),
        ),
        isEmpty,
      );
    });

    test('unrelated events do nothing', () {
      expect(
        _deltas(
          const MessageDeleteEvent(channelId: _channel, messageId: _message),
        ),
        isEmpty,
      );
    });
  });

  group('votes', () {
    test('the newest add counts while both are held', () {
      final ReadyCheckVotes v = _apply(const <ReadyCheckDelta>[
        ReadyCheckAdd('a', _yes),
        ReadyCheckAdd('a', _no),
      ]);
      expect(
        v.of('a'),
        const ReadyCheckVote(ready: true, notReady: true, latest: _no),
      );
    });

    test('a late echo of the older answer does not undo the newer one', () {
      final ReadyCheckVotes v = _apply(const <ReadyCheckDelta>[
        ReadyCheckAdd('a', _yes),
        ReadyCheckAdd('a', _no),
      ]);
      expect(
        identical(
          _apply(const <ReadyCheckDelta>[ReadyCheckAdd('a', _yes)], v),
          v,
        ),
        isTrue,
      );
    });

    test('removing what counts falls back to the other one', () {
      final ReadyCheckVotes both = _apply(const <ReadyCheckDelta>[
        ReadyCheckAdd('a', _yes),
        ReadyCheckAdd('a', _no),
      ]);
      expect(
        _apply(const <ReadyCheckDelta>[
          ReadyCheckRemove('a', _no),
        ], both).of('a'),
        const ReadyCheckVote(ready: true, latest: _yes),
      );
      expect(
        _apply(const <ReadyCheckDelta>[
          ReadyCheckRemove('a', _yes),
        ], both).of('a'),
        const ReadyCheckVote(notReady: true, latest: _no),
      );
    });

    test('a remove that overtakes its add leaves the later add standing', () {
      final ReadyCheckVotes v = _apply(const <ReadyCheckDelta>[
        ReadyCheckRemove('a', _yes),
        ReadyCheckAdd('a', _no),
      ]);
      expect(v.of('a'), const ReadyCheckVote(notReady: true, latest: _no));
      expect(
        _apply(const <ReadyCheckDelta>[ReadyCheckRemove('a', _yes)]).byUser,
        isEmpty,
      );
    });

    test('clearing one answer or all', () {
      final ReadyCheckVotes v = _apply(const <ReadyCheckDelta>[
        ReadyCheckAdd('a', _yes),
        ReadyCheckAdd('b', _no),
        ReadyCheckAdd('c', _yes),
        ReadyCheckAdd('c', _no),
      ]);
      final ReadyCheckVotes cleared = _apply(const <ReadyCheckDelta>[
        ReadyCheckClearAnswer(_yes),
      ], v);
      expect(cleared.of('a').latest, isNull);
      expect(cleared.of('b').latest, _no);
      expect(cleared.of('c').latest, _no);
      expect(
        _apply(const <ReadyCheckDelta>[ReadyCheckClearAll()], v).byUser,
        isEmpty,
      );
    });

    test('new voters are capped, known ones never dropped', () {
      final ReadyCheckVotes full = _apply(<ReadyCheckDelta>[
        for (int i = 0; i < kReadyCheckMaxVoters + 5; i++)
          ReadyCheckAdd('u$i', _yes),
      ]);
      expect(full.byUser, hasLength(kReadyCheckMaxVoters));
      final ReadyCheckVotes after = _apply(const <ReadyCheckDelta>[
        ReadyCheckAdd('late', _yes),
        ReadyCheckAdd('u0', _no),
      ], full);
      expect(after.of('late').latest, isNull);
      expect(after.of('u0').latest, _no);
      expect(after.byUser, hasLength(kReadyCheckMaxVoters));
    });
  });

  group('snapshot', () {
    ReadyCheckVotes snapshot(
      List<String> ready,
      List<String> notReady, [
      ReadyCheckVotes previous = const ReadyCheckVotes(),
    ]) => votesFromSnapshot(
      readyIds: ready,
      notReadyIds: notReady,
      previous: previous,
    );

    test('one reaction is that answer; both means not ready', () {
      final ReadyCheckVotes v = snapshot(
        <String>['a', 'c', ''],
        <String>['b', 'c'],
      );
      expect(v.of('a').latest, _yes);
      expect(v.of('b').latest, _no);
      expect(v.of('c').latest, _no);
      expect(v.byUser, hasLength(3));
    });

    test('both held keeps the answer known before', () {
      final ReadyCheckVotes known = _apply(const <ReadyCheckDelta>[
        ReadyCheckAdd('c', _no),
        ReadyCheckAdd('c', _yes),
      ]);
      expect(
        snapshot(<String>['c'], <String>['c'], known).of('c').latest,
        _yes,
      );
      expect(snapshot(<String>[], <String>['c'], known).of('c').latest, _no);
    });

    test('someone missing from it has no answer any more', () {
      final ReadyCheckVotes known = _apply(const <ReadyCheckDelta>[
        ReadyCheckAdd('a', _yes),
      ]);
      expect(snapshot(<String>[], <String>[], known).byUser, isEmpty);
    });

    test('what arrived while it was fetched is replayed on top', () {
      final ReadyCheckVotes merged = mergeSnapshot(
        snapshot(<String>['a'], <String>['b']),
        const <ReadyCheckDelta>[
          ReadyCheckRemove('a', _yes),
          ReadyCheckAdd('d', _yes),
          ReadyCheckAdd('b', _no),
        ],
      );
      expect(merged.of('a').latest, isNull);
      expect(merged.of('b').latest, _no);
      expect(merged.of('d').latest, _yes);
    });

    test('is capped', () {
      final List<String> many = <String>[
        for (int i = 0; i < kReadyCheckMaxVoters * 2; i++) 'u$i',
      ];
      final String last = many.last;
      final ReadyCheckVotes v = snapshot(
        many,
        <String>[],
        _apply(<ReadyCheckDelta>[ReadyCheckAdd(last, _yes)]),
      );
      expect(v.byUser, hasLength(kReadyCheckMaxVoters));
      expect(v.of(last).latest, _yes);
    });
  });

  group('own reactions', () {
    test('the first reading adds only what is held', () {
      expect(
        ownReactionDeltas(null, (ready: false, notReady: false), 'me'),
        isEmpty,
      );
      expect(
        ownReactionDeltas(null, (ready: true, notReady: false), 'me'),
        <ReadyCheckDelta>[const ReadyCheckAdd('me', _yes)],
      );
    });

    test('later readings report only edges', () {
      expect(
        ownReactionDeltas(
          (ready: true, notReady: false),
          (ready: true, notReady: false),
          'me',
        ),
        isEmpty,
      );
      expect(
        ownReactionDeltas(
          (ready: true, notReady: false),
          (ready: false, notReady: true),
          'me',
        ),
        <ReadyCheckDelta>[
          const ReadyCheckRemove('me', _yes),
          const ReadyCheckAdd('me', _no),
        ],
      );
    });
  });
}
