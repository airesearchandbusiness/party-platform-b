import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/party/mention_catchup/mention_navigation.dart';

const String _me = 'me';

Message _message(
  String id, {
  bool mention = false,
  String author = 'other',
  MessageDeliveryState delivery = MessageDeliveryState.sent,
}) => Message(
  id: id,
  channelId: 'channel-1',
  authorId: author,
  authorName: author,
  content: 'message $id',
  timestamp: DateTime.utc(2026),
  isMentioned: mention,
  deliveryState: delivery,
);

void main() {
  final List<Message> messages = <Message>[
    _message('100'),
    _message('110', mention: true),
    _message('120'),
    _message('130', mention: true, author: _me),
    _message('140', mention: true, delivery: MessageDeliveryState.sending),
    _message('150', mention: true),
    _message('160'),
    _message('170', mention: true),
  ];

  String? adjacent(
    String? anchor, {
    required bool older,
    bool include = false,
  }) => adjacentMentionId(
    messages: messages,
    anchorId: anchor,
    older: older,
    includeAnchor: include,
    currentUserId: _me,
  );

  group('adjacentMentionId', () {
    test('steps older and newer from the anchor', () {
      expect(adjacent('150', older: true), '110');
      expect(adjacent('150', older: false), '170');
      expect(adjacent('120', older: false), '150');
      expect(adjacent('160', older: true), '150');
    });

    test('skips own and local-only messages', () {
      expect(adjacent('150', older: true), '110', reason: '130 is mine');
      expect(adjacent('120', older: false), '150', reason: '140 is sending');
      expect(
        isNavigableMention(
          _message('1', mention: true, delivery: MessageDeliveryState.failed),
          currentUserId: _me,
        ),
        isFalse,
      );
    });

    test('returns null at the loaded edge', () {
      expect(adjacent('110', older: true), isNull);
      expect(adjacent('170', older: false), isNull);
      expect(adjacent('100', older: true), isNull);
    });

    test('a first press can land on the anchor itself', () {
      expect(adjacent('170', older: true), '150');
      expect(adjacent('170', older: true, include: true), '170');
    });

    test('a null anchor gives the newest mention going older', () {
      expect(adjacent(null, older: true), '170');
      expect(adjacent(null, older: false), isNull);
    });

    test('order of the input does not matter', () {
      expect(
        adjacentMentionId(
          messages: messages.reversed,
          anchorId: '160',
          older: true,
          currentUserId: _me,
        ),
        '150',
      );
    });
  });

  group('unreadMentionsNewerThan', () {
    int count(String anchor, String? ack) => unreadMentionsNewerThan(
      messages: messages,
      anchorId: anchor,
      ackLastMessageId: ack,
      currentUserId: _me,
    );

    test('counts unread mentions below the anchor only', () {
      expect(count('110', '100'), 2, reason: '150 and 170');
      expect(count('150', '100'), 1, reason: 'the anchor itself is not below');
      expect(count('170', '100'), 0);
    });

    test('skips mentions at or before the read boundary', () {
      expect(count('110', '150'), 1);
      expect(count('110', '170'), 0);
    });

    test('with no read boundary every mention below the anchor counts', () {
      expect(count('100', null), 3);
    });
  });
}
