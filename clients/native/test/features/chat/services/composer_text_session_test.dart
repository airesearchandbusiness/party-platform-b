import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/composer_mention_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_text_session.dart';
import 'package:material_ui/material_ui.dart';

Future<
  ({
    ProviderContainer container,
    ComposerMentionController controller,
    ComposerTextSession session,
    FocusNode focusNode,
  })
>
_pumpSession(
  WidgetTester tester, {
  ChatViewModel Function() chat = ChatViewModel.new,
}) async {
  late ProviderContainer container;
  ComposerMentionController? controller;
  ComposerTextSession? session;
  final FocusNode focusNode = FocusNode();
  addTearDown(focusNode.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container = ProviderContainer(
        overrides: [chatViewModelProvider.overrideWith(chat)],
      ),
      child: MaterialApp(
        home: Scaffold(
          body: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? _) {
              controller ??= ComposerMentionController(ref: ref);
              session ??= ComposerTextSession(
                ref: ref,
                controller: controller!,
                focusNode: focusNode,
              );
              return TextField(controller: controller, focusNode: focusNode);
            },
          ),
        ),
      ),
    ),
  );
  addTearDown(container.dispose);
  await tester.pumpAndSettle();
  return (
    container: container,
    controller: controller!,
    session: session!,
    focusNode: focusNode,
  );
}

class _TextBoxChatViewModel extends ChatViewModel {
  final List<String> textBox = <String>[];

  @override
  void noteTextBox(String text) => textBox.add(text);
}

class _ReturningChatViewModel extends ChatViewModel {
  String? _returned;

  void giveBack(String text) {
    _returned = text;
    state = state.copyWith(messageText: text);
  }

  @override
  bool takeReturnedText(String text) {
    if (_returned != text) {
      return false;
    }
    _returned = null;
    return true;
  }
}

void main() {
  testWidgets('pushes controller wire text into chat view model', (
    tester,
  ) async {
    final setup = await _pumpSession(tester);
    setup.controller.text = 'hello';
    setup.session.onControllerChanged();
    await tester.pump();

    expect(setup.container.read(chatViewModelProvider).messageText, 'hello');
  });

  testWidgets('tells the chat about a word the keyboard is composing', (
    tester,
  ) async {
    final setup = await _pumpSession(tester, chat: _TextBoxChatViewModel.new);
    setup.controller.value = const TextEditingValue(
      text: 'hel',
      selection: TextSelection.collapsed(offset: 3),
      composing: TextRange(start: 0, end: 3),
    );
    setup.session.onControllerChanged();

    final ChatViewModel chat = setup.container.read(
      chatViewModelProvider.notifier,
    );
    expect((chat as _TextBoxChatViewModel).textBox, <String>['hel']);
    expect(chat.state.messageText, isEmpty);
  });

  testWidgets('tells the chat when a composed word is deleted again', (
    tester,
  ) async {
    final setup = await _pumpSession(tester, chat: _TextBoxChatViewModel.new);
    setup.controller.addListener(setup.session.onControllerChanged);
    setup.session.resetAfterSend();
    setup.controller.value = const TextEditingValue(
      text: 'any',
      selection: TextSelection.collapsed(offset: 3),
      composing: TextRange(start: 0, end: 3),
    );
    setup.controller.value = TextEditingValue.empty;

    final ChatViewModel chat = setup.container.read(
      chatViewModelProvider.notifier,
    );
    expect((chat as _TextBoxChatViewModel).textBox.last, isEmpty);
  });

  testWidgets('tells the chat when sending empties the text box', (
    tester,
  ) async {
    final setup = await _pumpSession(tester, chat: _TextBoxChatViewModel.new);
    setup.controller.addListener(setup.session.onControllerChanged);
    setup.controller.text = 'second';
    setup.session.resetAfterSend();
    await tester.pump();

    final ChatViewModel chat = setup.container.read(
      chatViewModelProvider.notifier,
    );
    expect(chat.state.messageText, 'second', reason: 'kept until it is sent');
    expect(setup.controller.text, isEmpty);
    expect((chat as _TextBoxChatViewModel).textBox, <String>['']);
  });

  testWidgets('onChannelChanged applies view model text to controller', (
    tester,
  ) async {
    final setup = await _pumpSession(tester);
    setup.controller.text = 'channel-a';
    setup.container
        .read(chatViewModelProvider.notifier)
        .updateMessageText('channel-b-draft');
    setup.session.onChannelChanged();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(setup.controller.toWireText(), 'channel-b-draft');
    expect(
      setup.container.read(chatViewModelProvider).messageText,
      'channel-b-draft',
    );
  });

  testWidgets('does not push stale text during channel apply', (tester) async {
    final setup = await _pumpSession(tester);
    setup.controller.text = 'stale-local';
    setup.container.read(chatViewModelProvider.notifier).updateMessageText('');
    setup.session.onChannelChanged();
    setup.session.onControllerChanged();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(setup.container.read(chatViewModelProvider).messageText, '');
  });

  testWidgets('typing on cancels an emptying that no longer applies', (
    tester,
  ) async {
    final setup = await _pumpSession(tester);
    final ChatViewModel viewModel = setup.container.read(
      chatViewModelProvider.notifier,
    );
    setup.controller.addListener(setup.session.onControllerChanged);
    setup.container.listen(
      chatViewModelProvider.select((ChatViewState s) => s.messageText),
      (_, _) => setup.session.syncFromViewModelIfNeeded(),
    );
    setup.focusNode.requestFocus();
    await tester.pump();
    setup.controller.text = 'a';
    await tester.pump();

    viewModel.updateMessageText('');
    await tester.pump(const Duration(milliseconds: 50));
    setup.controller.text = 'ab';
    await tester.pump(const Duration(milliseconds: 200));

    expect(setup.controller.text, 'ab');
    expect(setup.container.read(chatViewModelProvider).messageText, 'ab');
  });

  testWidgets('shows a text that is put back into an emptied focused box', (
    tester,
  ) async {
    final setup = await _pumpSession(tester, chat: _ReturningChatViewModel.new);
    final _ReturningChatViewModel viewModel =
        setup.container.read(chatViewModelProvider.notifier)
            as _ReturningChatViewModel;
    setup.controller.addListener(setup.session.onControllerChanged);
    setup.container.listen(
      chatViewModelProvider.select((ChatViewState s) => s.messageText),
      (_, _) => setup.session.syncFromViewModelIfNeeded(),
    );
    setup.focusNode.requestFocus();
    await tester.pump();
    setup.controller.text = 'a';
    setup.controller.text = '';
    await tester.pump();

    viewModel.giveBack('the raid plan');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(setup.controller.toWireText(), 'the raid plan');
    expect(viewModel.takeReturnedText('the raid plan'), isFalse);
  });
}
