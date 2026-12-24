import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list_row_motion.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/material_ui.dart';

import 'message_list_test_harness.dart';

void main() {
  Future<InstrumentedChatViewModel> pumpList(WidgetTester tester) =>
      pumpBottomList(
        tester,
        hasMoreNewer: false,
        disableMessageListAnimations: false,
      );

  void deleteNewest(InstrumentedChatViewModel chat) {
    final List<Message> messages = chat.testState.messages;
    chat.testState = chat.testState.copyWith(
      write: (
        messages: messages.sublist(0, messages.length - 1),
        origin: MessagesOrigin.realtimeEvent,
      ),
    );
  }

  testWidgets('Party: a message deleted in view still collapses', (
    WidgetTester tester,
  ) async {
    final InstrumentedChatViewModel chat = await pumpList(tester);

    deleteNewest(chat);
    await tester.pump();

    expect(find.byType(MessageListLiveRemoval), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(MessageListLiveRemoval), findsNothing);
    await disposeMessageList(tester);
  });

  testWidgets('Party: messages deleted while hidden do not come back', (
    WidgetTester tester,
  ) async {
    final InstrumentedChatViewModel chat = await pumpList(tester);
    addTearDown(
      () => tester.binding.handleAppLifecycleStateChanged(
        AppLifecycleState.resumed,
      ),
    );

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    for (int i = 0; i < 5; i++) {
      deleteNewest(chat);
      // Lets the list's listener run; no frame is drawn while hidden.
      await tester.idle();
    }
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();

    expect(find.byType(MessageListLiveRemoval), findsNothing);
    await disposeMessageList(tester);
  });
}
