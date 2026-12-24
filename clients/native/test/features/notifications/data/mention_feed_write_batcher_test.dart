import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/features/notifications/data/mention_feed_write_batcher.dart';

import '../../../helpers/open_test_database.dart';

void main() {
  test('Party: a mention that arrives during a slow write is written after '
      'it', () async {
    final FluxerDatabase db = openTestDatabase();
    final MentionFeedWriteBatcher batcher = MentionFeedWriteBatcher(
      database: db,
      window: const Duration(milliseconds: 5),
    );
    addTearDown(batcher.dispose);
    Future<int> rows() async =>
        (await db.select(db.notificationMentionFeed).get()).length;
    // Holds the database, as a slow disk behind a loading game would.
    final Completer<void> held = Completer<void>();
    final Future<void> slow = db.transaction(() => held.future);

    batcher.enqueue(messageId: '100', channelId: 'channel-1');
    await Future<void>.delayed(const Duration(milliseconds: 40));
    batcher.enqueue(messageId: '200', channelId: 'channel-1');
    await Future<void>.delayed(const Duration(milliseconds: 40));
    held.complete();
    await slow;
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(await rows(), 2);
  });
}
