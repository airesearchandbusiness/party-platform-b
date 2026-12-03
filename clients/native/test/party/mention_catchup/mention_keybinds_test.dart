import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/editable_focus_behavior.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dispatch_context.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/services/keybind_dispatcher.dart';
import 'package:fluxer_app/features/input/services/keybind_handlers.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

/// Records the calls the mention keys make, and answers the mention jump
/// with [jumps].
class _RecordingChatViewModel extends ChatViewModel {
  final List<String> calls = <String>[];
  bool jumps = true;

  @override
  ChatViewState build() => ChatViewState.empty;

  @override
  void scrollToBottom() => calls.add('scrollToBottom');

  @override
  bool jumpToAdjacentMention({required bool older}) {
    calls.add('jumpToAdjacentMention(older: $older)');
    return jumps;
  }
}

const List<KeybindAction> _kMentionActions = <KeybindAction>[
  KeybindAction.chatJumpToPresent,
  KeybindAction.chatPreviousMention,
  KeybindAction.chatNextMention,
];

KeybindDispatchContext _composer(String text) => KeybindDispatchContext(
  keyboardModeEnabled: false,
  hasMessageFocus: false,
  editableHasFocus: true,
  editableText: text,
  modalOpen: false,
  fullscreenMediaOpen: false,
  hasIncomingCall: false,
  channelHasUnread: false,
  composerHasFocus: true,
);

KeyDownEvent _down(LogicalKeyboardKey logical, PhysicalKeyboardKey physical) =>
    KeyDownEvent(
      physicalKey: physical,
      logicalKey: logical,
      timeStamp: Duration.zero,
    );

final KeyDownEvent _pageDown = _down(
  LogicalKeyboardKey.pageDown,
  PhysicalKeyboardKey.pageDown,
);
final KeyDownEvent _pageUp = _down(
  LogicalKeyboardKey.pageUp,
  PhysicalKeyboardKey.pageUp,
);

DefaultKeybind _default(KeybindAction action) => buildDefaultKeybinds()
    .singleWhere((DefaultKeybind entry) => entry.action == action);

void main() {
  test('the actions follow chatJumpOldestUnread and round trip by id', () {
    final int oldest = KeybindAction.values.indexOf(
      KeybindAction.chatJumpOldestUnread,
    );
    expect(
      KeybindAction.values.sublist(oldest + 1, oldest + 4),
      _kMentionActions,
    );
    expect(
      keybindActionId(KeybindAction.chatJumpToPresent),
      'chat_jump_to_present',
    );
    expect(
      keybindActionId(KeybindAction.chatPreviousMention),
      'chat_previous_mention',
    );
    expect(keybindActionId(KeybindAction.chatNextMention), 'chat_next_mention');
    for (final KeybindAction action in _kMentionActions) {
      expect(keybindActionFromId(keybindActionId(action)), action);
    }
  });

  test('defaults: Shift+PageDown only with an empty composer, '
      'Alt+PageUp and Alt+PageDown always', () {
    final DefaultKeybind present = _default(KeybindAction.chatJumpToPresent);
    expect(present.combo.key, 'PageDown');
    expect(present.combo.shift, isTrue);
    expect(present.editableFocusBehavior, EditableFocusBehavior.allowWhenEmpty);
    expect(present.section, KeybindSection.chat);
    expect(present.global, isFalse);

    final DefaultKeybind previous = _default(KeybindAction.chatPreviousMention);
    expect(previous.combo.key, 'PageUp');
    expect(previous.combo.alt, isTrue);
    expect(previous.editableFocusBehavior, EditableFocusBehavior.allow);

    final DefaultKeybind next = _default(KeybindAction.chatNextMention);
    expect(next.combo.key, 'PageDown');
    expect(next.combo.alt, isTrue);
    expect(next.editableFocusBehavior, EditableFocusBehavior.allow);
  });

  test('no default combo is used twice', () {
    final Map<String, KeybindAction> seen = <String, KeybindAction>{};
    for (final DefaultKeybind entry in buildDefaultKeybinds()) {
      if (!_kMentionActions.contains(entry.action)) {
        continue;
      }
      final String key = <Object?>[
        entry.combo.key.toLowerCase(),
        entry.combo.code,
        entry.combo.ctrl,
        entry.combo.ctrlOrMeta,
        entry.combo.alt,
        entry.combo.shift,
        entry.combo.meta,
      ].join('|');
      expect(seen[key], isNull, reason: '${entry.action} reuses ${seen[key]}');
      seen[key] = entry.action;
    }
    for (final DefaultKeybind entry in buildDefaultKeybinds()) {
      if (_kMentionActions.contains(entry.action)) {
        continue;
      }
      final String key = <Object?>[
        entry.combo.key.toLowerCase(),
        entry.combo.code,
        entry.combo.ctrl,
        entry.combo.ctrlOrMeta,
        entry.combo.alt,
        entry.combo.shift,
        entry.combo.meta,
      ].join('|');
      expect(
        seen[key],
        isNull,
        reason: '${entry.action} already uses the combo of ${seen[key]}',
      );
    }
  });

  test('labels and the shortcuts list name the actions', () {
    expect(
      keybindActionLabel(testL10n, KeybindAction.chatJumpToPresent),
      'Jump to present',
    );
    expect(
      keybindActionLabel(testL10n, KeybindAction.chatPreviousMention),
      'Previous mention in channel',
    );
    expect(
      keybindActionLabel(testL10n, KeybindAction.chatNextMention),
      'Next mention in channel',
    );
    final List<KeybindAction> chat =
        kShortcutSectionDisplayOrder[KeybindSection.chat]!;
    expect(chat, containsAll(_kMentionActions));
  });

  testWidgets('Shift+PageDown jumps to present only with an empty composer', (
    WidgetTester tester,
  ) async {
    final KeybindDispatcher dispatcher = KeybindDispatcher();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    expect(
      dispatcher.matchActions(event: _pageDown, context: _composer('')),
      contains(KeybindAction.chatJumpToPresent),
    );
    expect(
      dispatcher.matchActions(event: _pageDown, context: _composer('draft')),
      isNot(contains(KeybindAction.chatJumpToPresent)),
    );
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
  });

  testWidgets('Alt+PageUp and Alt+PageDown step mentions with text typed', (
    WidgetTester tester,
  ) async {
    final KeybindDispatcher dispatcher = KeybindDispatcher();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
    expect(
      dispatcher.matchActions(event: _pageDown, context: _composer('draft')),
      <KeybindAction>[KeybindAction.chatNextMention],
    );
    expect(
      dispatcher.matchActions(event: _pageUp, context: _composer('draft')),
      <KeybindAction>[KeybindAction.chatPreviousMention],
    );
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
  });

  group('registered handlers', () {
    late _RecordingChatViewModel chat;
    late ProviderContainer container;
    late KeybindHandlerRegistry registry;

    Future<void> pumpHandlers(WidgetTester tester) async {
      chat = _RecordingChatViewModel();
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            chatViewModelProvider.overrideWith(() => chat),
          ],
          child: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              registerKeybindHandlers(ref: ref, context: context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      container = ProviderScope.containerOf(
        tester.element(find.byType(Consumer)),
      );
      registry = container.read(keybindHandlerRegistryProvider);
      container.read(chatViewModelProvider);
    }

    List<String> toastMessages() => <String>[
      for (final ToastEntry entry in container.read(toastProvider))
        entry.toast.message,
    ];

    Future<void> finish(WidgetTester tester) async {
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpWidget(const SizedBox.shrink());
    }

    testWidgets('jump to present scrolls the chat to the bottom', (
      WidgetTester tester,
    ) async {
      await pumpHandlers(tester);
      expect(await registry.invoke(KeybindAction.chatJumpToPresent), isTrue);
      expect(chat.calls, <String>['scrollToBottom']);
      await finish(tester);
    });

    testWidgets('previous and next mention step older and newer, silently '
        'when they land', (WidgetTester tester) async {
      await pumpHandlers(tester);
      expect(await registry.invoke(KeybindAction.chatPreviousMention), isTrue);
      expect(await registry.invoke(KeybindAction.chatNextMention), isTrue);
      expect(chat.calls, <String>[
        'jumpToAdjacentMention(older: true)',
        'jumpToAdjacentMention(older: false)',
      ]);
      await tester.pump();
      expect(toastMessages(), isEmpty);
      await finish(tester);
    });

    testWidgets('a mention key with nothing that way says so in a toast', (
      WidgetTester tester,
    ) async {
      await pumpHandlers(tester);
      chat.jumps = false;
      expect(await registry.invoke(KeybindAction.chatPreviousMention), isTrue);
      await tester.pump();
      expect(toastMessages(), <String>[testL10n.partyMentionNoOlderLoaded]);
      expect(testL10n.partyMentionNoOlderLoaded, 'No older mentions loaded');

      await tester.pump(const Duration(seconds: 6));
      expect(await registry.invoke(KeybindAction.chatNextMention), isTrue);
      await tester.pump();
      expect(toastMessages(), contains(testL10n.partyMentionNoNewerLoaded));
      await finish(tester);
    });
  });
}
