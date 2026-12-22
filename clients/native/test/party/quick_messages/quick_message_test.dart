import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';

QuickMessage _m(String id, String text, [int? slot]) =>
    QuickMessage(id: id, text: text, keySlot: slot);

QuickMessageEdit _input(
  String raw, {
  List<QuickMessage> existing = const <QuickMessage>[],
  String? editingId,
}) => normalizeQuickMessageInput(raw, existing: existing, editingId: editingId);

void main() {
  test('control characters and direction overrides are taken out', () {
    expect(
      normalizeQuickMessageInput(
        '\u0007on\u0000 my \u0001 \u202Eway\u2069',
        existing: const <QuickMessage>[],
      ),
      const QuickMessageEdit.accepted('on my way'),
    );
    expect(
      normalizeQuickMessageInput(
        '\u0007/nick me',
        existing: const <QuickMessage>[],
      ),
      const QuickMessageEdit.rejected(QuickMessageRejection.command),
    );
    expect(hasQuickMessageControls('on\tmy\nway'), isFalse);
    expect(hasQuickMessageControls('on my\u0007 way'), isTrue);
  });

  group('input', () {
    const Map<String, String> accepted = <String, String>{
      '  brb  ': 'brb',
      'on\nmy\r\n way': 'on my way',
      'one\t  two': 'one two',
      '<@7> push': '<@7> push',
      '@everyone go': '@everyone go',
      'a / b': 'a / b',
    };
    accepted.forEach((String raw, String text) {
      test('${jsonEncode(raw)} is kept as "$text"', () {
        expect(_input(raw), QuickMessageEdit.accepted(text));
      });
    });

    const Map<String, QuickMessageRejection> rejected =
        <String, QuickMessageRejection>{
          '': QuickMessageRejection.empty,
          ' \n ': QuickMessageRejection.empty,
          '\u200b\u2800': QuickMessageRejection.empty,
          '/': QuickMessageRejection.command,
          '/nick Bob': QuickMessageRejection.command,
          ' /anything': QuickMessageRejection.command,
          's/a/b': QuickMessageRejection.command,
        };
    rejected.forEach((String raw, QuickMessageRejection reason) {
      test('${jsonEncode(raw)} is refused: ${reason.name}', () {
        expect(_input(raw), QuickMessageEdit.rejected(reason));
      });
    });

    test('length counts characters, not UTF-16 units', () {
      final String wide = '\u{1F600}' * kQuickMessageMaxLength;
      expect(wide.length, kQuickMessageMaxLength * 2);
      expect(_input(wide).text, wide);
      expect(_input('$wide!').rejection, QuickMessageRejection.tooLong);
    });

    test('a duplicate ignores case; editing is not its own duplicate', () {
      final List<QuickMessage> list = <QuickMessage>[_m('a', 'Push B')];
      expect(
        _input('push  b', existing: list).rejection,
        QuickMessageRejection.duplicate,
      );
      expect(_input('PUSH B', existing: list, editingId: 'a').text, 'PUSH B');
      expect(
        _input('push b', existing: list, editingId: 'other').rejection,
        QuickMessageRejection.duplicate,
      );
    });

    test('a full list refuses a new message but not an edit', () {
      final List<QuickMessage> list = <QuickMessage>[
        for (int i = 0; i < kQuickMessagesMax; i++) _m('$i', 'text $i'),
      ];
      expect(
        _input('new', existing: list).rejection,
        QuickMessageRejection.listFull,
      );
      expect(_input('new', existing: list, editingId: '3').text, 'new');
    });
  });

  group('stored list', () {
    List<QuickMessage> read(Object? json) =>
        kQuickMessages.normalize(kQuickMessages.decode(json)!);

    test('is per device, prefixed and empty by default', () {
      expect(kQuickMessages.name, 'party_quick_messages');
      expect(kQuickMessages.defaultValue, isEmpty);
    });

    test('round-trips through JSON', () {
      final List<QuickMessage> list = <QuickMessage>[
        _m('a', 'one', 2),
        _m('b', 'two'),
      ];
      expect(read(jsonDecode(jsonEncode(kQuickMessages.encode(list)))), list);
    });

    test('only a value that is not a list is unreadable', () {
      for (final Object? json in <Object?>[null, 'x', 3, <String, Object?>{}]) {
        expect(kQuickMessages.decode(json), isNull, reason: '$json');
      }
      expect(kQuickMessages.decode(<Object?>[]), isEmpty);
    });

    test('bad items are dropped one by one', () {
      expect(
        read(<Object?>[
          null,
          7,
          <String, Object?>{'text': 'no id'},
          <String, Object?>{'id': '', 'text': 'empty id'},
          <String, Object?>{'id': 'x', 'text': 5},
          <String, Object?>{'id': 'cmd', 'text': '/kick everyone'},
          <String, Object?>{'id': 'a', 'text': ' one\n two ', 'keySlot': '1'},
          <String, Object?>{'id': 'a', 'text': 'same id'},
          <String, Object?>{'id': 'b', 'text': 'ONE TWO'},
          <String, Object?>{'id': 'c', 'text': 'three', 'keySlot': 9},
          <String, Object?>{'id': 'd', 'text': 'four', 'keySlot': 2},
          <String, Object?>{'id': 'e', 'text': 'five', 'keySlot': 2},
        ]),
        <QuickMessage>[
          _m('a', 'one two'),
          _m('c', 'three'),
          _m('d', 'four', 2),
          _m('e', 'five'),
        ],
      );
    });

    test('is capped and cannot be changed in place', () {
      final List<QuickMessage> list = sanitizeQuickMessages(<QuickMessage>[
        for (int i = 0; i < 40; i++) _m('$i', 'text $i'),
      ]);
      expect(list, hasLength(kQuickMessagesMax));
      expect(() => list.add(_m('x', 'x')), throwsUnsupportedError);
    });

    test('a dropped item gives its id and slot to nobody else first', () {
      // The command is dropped, so its slot is free for the next claim.
      expect(
        read(<Object?>[
          <String, Object?>{'id': 'a', 'text': '/x', 'keySlot': 1},
          <String, Object?>{'id': 'b', 'text': 'ok', 'keySlot': 1},
        ]),
        <QuickMessage>[_m('b', 'ok', 1)],
      );
    });
  });

  test('a log line never holds the text', () {
    expect(_m('a', 'secret', 1).toString(), isNot(contains('secret')));
  });

  group('keys', () {
    final List<QuickMessage> list = <QuickMessage>[
      _m('a', 'one', 1),
      _m('b', 'two', 2),
      _m('c', 'three'),
    ];

    test('a slot moves from the message that had it', () {
      expect(assignQuickMessageSlot(list, 1, 'c'), <QuickMessage>[
        _m('a', 'one'),
        _m('b', 'two', 2),
        _m('c', 'three', 1),
      ]);
    });

    test('a message leaves its old slot', () {
      expect(assignQuickMessageSlot(list, 5, 'b')[1].keySlot, 5);
      expect(
        quickMessageForSlot(assignQuickMessageSlot(list, 5, 'b'), 2),
        isNull,
      );
    });

    test('null empties the slot', () {
      expect(assignQuickMessageSlot(list, 2, null)[1].keySlot, isNull);
      expect(quickMessageForSlot(list, 2), _m('b', 'two', 2));
    });
  });

  test('moving stops at the ends', () {
    final List<QuickMessage> list = <QuickMessage>[
      _m('a', 'one'),
      _m('b', 'two'),
      _m('c', 'three'),
    ];
    List<String> ids(List<QuickMessage> l) => <String>[
      for (final QuickMessage m in l) m.id,
    ];
    expect(ids(moveQuickMessage(list, 'a', 1)), <String>['b', 'a', 'c']);
    expect(ids(moveQuickMessage(list, 'c', -1)), <String>['a', 'c', 'b']);
    expect(ids(moveQuickMessage(list, 'a', -1)), <String>['a', 'b', 'c']);
    expect(ids(moveQuickMessage(list, 'c', 5)), <String>['a', 'b', 'c']);
    expect(ids(moveQuickMessage(list, 'x', 1)), <String>['a', 'b', 'c']);
  });
}
