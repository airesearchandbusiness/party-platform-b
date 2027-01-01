import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';

import '../../../../../helpers/composer_channel_textarea_harness.dart';
import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';

void main() {
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  String fieldText(WidgetTester tester) => tester
      .widget<EditableText>(
        find.descendant(
          of: channelComposerField(),
          matching: find.byType(EditableText),
        ),
      )
      .controller
      .text;

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Types a reaction to the last message and sends it on a slow connection.
  Future<MutableChatViewModel> pumpReacting(
    WidgetTester tester, {
    bool hasMessage = true,
  }) async {
    await tester.runAsync(EmojiRegistry.ensureLoaded);
    final ProviderContainer container =
        await pumpComposerChannelTextareaHarness(
          tester,
          windowSize: const Size(1280, 900),
          extraOverrides: <Override>[inputModalityOverride(touch: false)],
          home: const Scaffold(body: KeybindScope(child: ChannelTextarea())),
        );
    final MutableChatViewModel vm = readMutableChatViewModel(container)
      ..holdReactions = Completer<void>();
    if (hasMessage) {
      vm.setMessages(<Message>[
        Message(
          id: '1000000000000000200',
          channelId: kComposerHarnessChannelA,
          authorId: '2000000000000000001',
          authorName: 'Alice',
          content: 'we won',
          timestamp: DateTime.utc(2026, 10, 11),
        ),
      ]);
    }
    await tester.tap(channelComposerField());
    await tester.enterText(channelComposerField(), '+:thumbsup:');
    await tester.pump(const Duration(milliseconds: 300));
    tester.testTextInput.hide();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await settle(tester);
    return vm;
  }

  Future<void> release(WidgetTester tester) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 400));
    await releaseTestWidgetTree(tester);
    debugDefaultTargetPlatformOverride = null;
  }

  testWidgets('a typed reaction leaves the message box at once', (
    WidgetTester tester,
  ) async {
    final MutableChatViewModel vm = await pumpReacting(tester);

    expect(vm.reactedMessageIds, <String>['1000000000000000200']);
    expect(fieldText(tester), isEmpty);
    expect(vm.state.messageText, isEmpty);

    vm.holdReactions!.complete();
    await settle(tester);
    expect(vm.sentTexts, isEmpty);
    await release(tester);
  });

  testWidgets('text typed while the reaction is on its way stays', (
    WidgetTester tester,
  ) async {
    final MutableChatViewModel vm = await pumpReacting(tester);
    expect(vm.reactedMessageIds, hasLength(1));

    await tester.enterText(channelComposerField(), 'good game');
    await settle(tester);
    vm.holdReactions!.complete();
    await settle(tester);

    expect(fieldText(tester), 'good game');
    expect(vm.state.messageText, 'good game');
    await release(tester);
  });

  testWidgets('a draft in the channel opened meanwhile stays', (
    WidgetTester tester,
  ) async {
    final MutableChatViewModel vm = await pumpReacting(tester);
    expect(vm.reactedMessageIds, hasLength(1));

    vm.setComposerChannel(
      channelId: kComposerHarnessChannelB,
      messageText: 'draft-b',
    );
    await settle(tester);
    vm.holdReactions!.complete();
    await settle(tester);

    expect(fieldText(tester), 'draft-b');
    expect(vm.state.messageText, 'draft-b');
    await release(tester);
  });

  testWidgets('with nothing to react to it goes out as a message', (
    WidgetTester tester,
  ) async {
    final MutableChatViewModel vm = await pumpReacting(
      tester,
      hasMessage: false,
    );

    expect(vm.reactedMessageIds, isEmpty);
    expect(vm.sentTexts, hasLength(1));
    await release(tester);
  });
}
