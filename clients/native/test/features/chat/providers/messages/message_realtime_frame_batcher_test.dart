import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_frame_batcher.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../../helpers/message_realtime_test_helpers.dart';

MessageCreateEvent _createEvent(String id) {
  return MessageCreateEvent(
    message: MessageResponseSchema.fromJson(<String, dynamic>{
      'id': id,
      'channel_id': 'c1',
      'author': <String, dynamic>{
        'id': 'u1',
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
      'mentions': <dynamic>[],
      'mention_roles': <dynamic>[],
    }),
  );
}

MessageCreated _created(String id) => testMessageCreated(
  _createEvent(id),
  snapshot: const MessagePersistSnapshot(
    mentionsCurrentUser: false,
    isDm: false,
    acknowledgedByGateway: false,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('batches multiple MessageCreated events into one flush per frame', () {
    final List<List<MessageRealtimeEvent>> flushes =
        <List<MessageRealtimeEvent>>[];
    final MessageRealtimeFrameBatcher batcher = MessageRealtimeFrameBatcher(
      onFlush: flushes.add,
    );
    const MessagePersistSnapshot snapshot = MessagePersistSnapshot(
      mentionsCurrentUser: false,
      isDm: false,
      acknowledgedByGateway: false,
    );
    batcher
      ..onEvent(testMessageCreated(_createEvent('1'), snapshot: snapshot))
      ..onEvent(testMessageCreated(_createEvent('2'), snapshot: snapshot));
    expect(flushes, isEmpty);
    SchedulerBinding.instance.handleBeginFrame(Duration.zero);
    SchedulerBinding.instance.handleDrawFrame();
    expect(flushes.length, 1);
    expect(flushes.first.length, 2);
    batcher.dispose();
  });

  test('non-create events flush immediately', () {
    final List<List<MessageRealtimeEvent>> flushes =
        <List<MessageRealtimeEvent>>[];
    final MessageRealtimeFrameBatcher batcher = MessageRealtimeFrameBatcher(
      onFlush: flushes.add,
    );
    const MessagePersistSnapshot snapshot = MessagePersistSnapshot(
      mentionsCurrentUser: false,
      isDm: false,
      acknowledgedByGateway: false,
    );
    batcher
      ..onEvent(testMessageCreated(_createEvent('1'), snapshot: snapshot))
      ..onEvent(
        const MessageDeleted(
          MessageDeleteEvent(channelId: 'c1', messageId: '1'),
        ),
      );
    expect(flushes.length, 2);
    expect(flushes.first.length, 1);
    expect(flushes.last.single, isA<MessageDeleted>());
    batcher.dispose();
  });

  testWidgets('Party: hidden, where no frame comes, nothing piles up', (
    WidgetTester tester,
  ) async {
    final List<List<MessageRealtimeEvent>> flushes =
        <List<MessageRealtimeEvent>>[];
    final MessageRealtimeFrameBatcher batcher = MessageRealtimeFrameBatcher(
      onFlush: flushes.add,
    );
    addTearDown(batcher.dispose);
    addTearDown(tester.binding.resetInternalState);

    // One still waits for its frame when the window goes away.
    batcher.onEvent(_created('1'));
    expect(flushes, isEmpty);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    batcher
      ..onEvent(_created('2'))
      ..onEvent(_created('3'));
    expect(flushes.map((List<MessageRealtimeEvent> f) => f.length), <int>[
      2,
      1,
    ]);

    // Back in view, a frame gathers them again, and nothing comes twice.
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    batcher
      ..onEvent(_created('4'))
      ..onEvent(_created('5'));
    expect(flushes, hasLength(2));
    await tester.pump();
    expect(flushes, hasLength(3));
    expect(flushes.last, hasLength(2));
  });
}
