import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_overlay.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/mention_catchup/mention_badge.dart';

import '../../features/chat/presentation/widgets/messages/message_list_test_harness.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

/// The real message list, fed by the real view-model jump and read-state
/// stream: a loaded unread mention makes the new-messages bar offer the jump,
/// the jump lands on that message, and the jump-to-bottom badge stops
/// counting a mention the player has jumped to.
void main() {
  const int ackIndex = 5;
  const int mentionIndex = ackIndex + 3;

  Future<AroundAckMessageListHarness> harnessWithMention() async {
    final AroundAckMessageListHarness base =
        await createAroundAckMessageListHarness(
          ackIndex: ackIndex,
          messageCount: 20,
        );
    final List<Message> messages = <Message>[
      for (int i = 0; i < base.messages.length; i += 1)
        if (i == mentionIndex)
          base.messages[i].copyWith(isMentioned: true)
        else
          base.messages[i],
    ];
    await base.database.readStateDao.upsertReadState(
      db.ReadStatesCompanion(
        channelId: const Value<String>(messageListChannelId),
        lastMessageId: Value<String?>(base.ackId),
        mentionCount: const Value<int>(1),
      ),
    );
    return AroundAckMessageListHarness(
      database: base.database,
      chatViewModel: InstrumentedChatViewModel(
        ChatViewState(
          channelId: messageListChannelId,
          messages: messages,
          replyingTo: null,
          replyMentioning: false,
          editingMessage: null,
          messageText: '',
          scrollToBottomSignal: 0,
          isLoading: false,
          isSyncingMessages: false,
          isLoadingMore: false,
          isLoadingNewer: false,
          hasMoreMessages: true,
          hasMoreNewerMessages: true,
          errorMessage: null,
        ),
      ),
      messages: messages,
      olderReadId: base.olderReadId,
      ackId: base.ackId,
      firstUnreadId: base.firstUnreadId,
      newestLoadedId: base.newestLoadedId,
    );
  }

  Widget body() => Column(
    children: <Widget>[
      Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? child) => Text(
          'badge ${watchJumpToBottomMentionCount(ref, messageListChannelId)}',
        ),
      ),
      const Expanded(
        child: MessageList(expectedChannelId: messageListChannelId),
      ),
    ],
  );

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 6; i += 1) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets('a loaded unread mention makes the chip jump to it, and the '
      'badge stops counting it after the jump', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(420, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final AroundAckMessageListHarness harness = await harnessWithMention();
    final String mentionId = harness.messages[mentionIndex].id;
    await tester.pumpWidget(
      messageListApp(
        database: harness.database,
        chatViewModel: harness.chatViewModel,
        body: body(),
      ),
    );
    addTearDown(() async {
      await disposeMessageList(tester);
      await pumpFluxerFrames(tester);
    });
    await settle(tester);

    expect(find.text('badge 1'), findsOneWidget);
    final Finder chip = find.byType(MessageListMentionChip);
    expect(chip, findsOneWidget);
    expect(
      find.bySemanticsLabel(testL10n.partyMentionChipSemantics(1)),
      findsOneWidget,
    );

    await tester.tap(
      find.byKey(const ValueKey<String>('message-list-mention-chip')),
    );
    await tester.pump();
    expect(harness.chatViewModel.testState.highlightedMessageId, mentionId);
    expect(
      harness.chatViewModel.testState.scrollToMessageSignal?.$1,
      mentionId,
    );
    await settle(tester);
    expect(
      find.text('badge 0'),
      findsOneWidget,
      reason: 'the only unread mention is where the player now is',
    );

    harness.chatViewModel.scrollToBottom();
    await tester.pump();
    expect(
      find.text('badge 1'),
      findsOneWidget,
      reason: 'back at the present, the unread mention counts again',
    );
    // Let the jump highlight and the pending scroll target run out.
    for (int i = 0; i < 4; i += 1) {
      await tester.pump(const Duration(seconds: 3));
    }
    await disposeMessageList(tester);
  });

  testWidgets('a mention the list has not loaded only counts: the chip '
      'offers no jump', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(420, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final AroundAckMessageListHarness harness =
        await createAroundAckMessageListHarness(
          ackIndex: ackIndex,
          messageCount: 20,
        );
    await harness.database.readStateDao.upsertReadState(
      db.ReadStatesCompanion(
        channelId: const Value<String>(messageListChannelId),
        lastMessageId: Value<String?>(harness.ackId),
        mentionCount: const Value<int>(2),
      ),
    );
    await tester.pumpWidget(
      messageListApp(
        database: harness.database,
        chatViewModel: harness.chatViewModel,
      ),
    );
    addTearDown(() async {
      await disposeMessageList(tester);
      await pumpFluxerFrames(tester);
    });
    await settle(tester);

    expect(find.byType(MessageListMentionChip), findsOneWidget);
    expect(
      find.bySemanticsLabel(testL10n.partyMentionChipCountOnlySemantics(2)),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('message-list-mention-chip')),
      findsNothing,
    );
    await disposeMessageList(tester);
  });
}
