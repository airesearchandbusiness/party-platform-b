import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_message_stream_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/editable_focus_behavior.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_dispatch_context.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/services/keybind_dispatcher.dart';
import 'package:fluxer_app/features/input/services/keybind_handlers.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/input/text_editing_shortcuts.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/party_code_fakes.dart';

const KeybindAction _action = KeybindAction.partyCopyLatestCode;

const KeyDownEvent _p = KeyDownEvent(
  physicalKey: PhysicalKeyboardKey.keyP,
  logicalKey: LogicalKeyboardKey.keyP,
  timeStamp: Duration.zero,
);

KeybindDispatchContext _composer({bool modalOpen = false}) =>
    KeybindDispatchContext(
      keyboardModeEnabled: false,
      hasMessageFocus: false,
      editableHasFocus: true,
      editableText: 'a draft',
      modalOpen: modalOpen,
      fullscreenMediaOpen: false,
      hasIncomingCall: false,
      channelHasUnread: false,
      composerHasFocus: true,
    );

Future<void> _holdCtrlShift(WidgetTester tester, void Function() body) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
  body();
  await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
}

void main() {
  test('the action follows chatNextMention and keeps its stored id', () {
    expect(_action.index, KeybindAction.chatNextMention.index + 1);
    expect(keybindActionId(_action), 'party_copy_latest_code');
    expect(keybindActionFromId('party_copy_latest_code'), _action);
  });

  test('Ctrl+Shift+P, used by nothing else, also while typing', () {
    final List<DefaultKeybind> defaults = buildDefaultKeybinds();
    final DefaultKeybind own = defaults.singleWhere(
      (DefaultKeybind e) => e.action == _action,
    );
    expect(own.combo.key, 'p');
    expect(own.combo.ctrlOrMeta, isTrue);
    expect(own.combo.shift, isTrue);
    expect(own.combo.alt, isFalse);
    expect(own.editableFocusBehavior, EditableFocusBehavior.allow);
    expect(own.section, KeybindSection.chat);
    expect(own.conflictPriority, 0);
    expect(own.global, isFalse);
    expect(kGlobalKeybindActions, isNot(contains(_action)));
    expect(
      defaults.where(
        (DefaultKeybind e) =>
            e.combo.key.toLowerCase() == 'p' &&
            e.combo.shift &&
            (e.combo.ctrlOrMeta || e.combo.ctrl || e.combo.meta),
      ),
      hasLength(1),
    );
  });

  test('labelled and listed in the shortcuts', () {
    expect(keybindActionLabel(testL10n, _action), 'Copy the latest lobby code');
    final List<KeybindAction> chat =
        kShortcutSectionDisplayOrder[KeybindSection.chat]!;
    expect(
      chat.indexOf(_action),
      chat.indexOf(KeybindAction.chatNextMention) + 1,
    );
  });

  testWidgets('works with text in the message box, not under a dialog', (
    WidgetTester tester,
  ) async {
    final KeybindDispatcher dispatcher = KeybindDispatcher();
    await _holdCtrlShift(tester, () {
      expect(matchTextEditingShortcut(_p), isNull);
      expect(
        dispatcher.matchActions(event: _p, context: _composer()),
        <KeybindAction>[_action],
      );
      expect(
        dispatcher.matchActions(event: _p, context: _composer(modalOpen: true)),
        isEmpty,
      );
    });
  });

  testWidgets("a player's own bind on Ctrl+Shift+P keeps winning", (
    WidgetTester tester,
  ) async {
    final KeybindDispatcher dispatcher = KeybindDispatcher()
      ..entries = resolveEffectiveKeybinds(
        defaults: buildDefaultKeybinds(),
        customKeybinds: <CustomKeybindEntry>[
          CustomKeybindEntry(
            id: 'mine',
            action: keybindActionId(KeybindAction.voiceToggleMute),
            combo: const StoredKeybindCombo(
              key: 'p',
              ctrlOrMeta: true,
              shift: true,
            ),
          ),
        ],
        disableBuiltinKeybinds: false,
      );
    await _holdCtrlShift(tester, () {
      expect(
        dispatcher.matchActions(event: _p, context: _composer()).first,
        KeybindAction.voiceToggleMute,
      );
    });
  });

  group('the handler', () {
    late FakeClipboard clipboard;
    late ProviderContainer container;

    setUp(() => clipboard = FakeClipboard());

    Future<void> press(
      WidgetTester tester, {
      required ChatViewState chat,
      String? channelId = kChannel,
      bool streaming = false,
      bool chipsOff = false,
      Set<String> blocked = const <String>{},
    }) async {
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            ...copyOverrides(clipboard),
            activeChannelIdProvider.overrideWithValue(channelId),
            chatViewModelProvider.overrideWith(() => FakeChat(chat)),
            streamerModeProvider.overrideWith(
              () => FakeStreamerMode(on: streaming),
            ),
            channelCollapseContextProvider.overrideWithValue(
              ChannelCollapseContext(
                treatSpam: false,
                currentUserId: 'me',
                blockedUserIds: blocked,
                isUserMarkedAsSpammer: (_, _) => false,
              ),
            ),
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
      if (chipsOff) {
        container
            .read(partySettingProvider(kPartyCodeChips).notifier)
            .set(false);
      }
      expect(
        await container.read(keybindHandlerRegistryProvider).invoke(_action),
        isTrue,
      );
    }

    (String, FluxerToastVariant) toast() {
      final FluxerToast shown = container.read(toastProvider).single.toast;
      return (shown.message, shown.variant);
    }

    Future<void> finish(WidgetTester tester) async {
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpWidget(const SizedBox.shrink());
    }

    final List<Message> withCode = <Message>[
      codeMessage('lobby code OLD1', id: 'old'),
      codeMessage('code ABX-291', id: 'new'),
      codeMessage('omw', id: 'chat'),
    ];

    testWidgets('copies the newest code and says how old it is, whatever '
        'the chip switch says', (WidgetTester tester) async {
      await press(tester, chat: chatState(messages: withCode), chipsOff: true);
      expect(clipboard.writes, <String>['ABX-291']);
      expect(toast(), (
        'Copied ABX-291, posted 3 minutes ago',
        FluxerToastVariant.success,
      ));
      await finish(tester);
    });

    testWidgets('streamer mode copies without naming the code, and still '
        'says how old it is', (WidgetTester tester) async {
      await press(tester, chat: chatState(messages: withCode), streaming: true);
      expect(clipboard.writes, <String>['ABX-291']);
      expect(toast(), (
        'Code copied, posted 3 minutes ago',
        FluxerToastVariant.success,
      ));
      await finish(tester);
    });

    testWidgets('a failed write says so', (WidgetTester tester) async {
      clipboard.onWrite = (_) => throw PlatformException(code: 'busy');
      await press(tester, chat: chatState(messages: withCode));
      expect(toast(), ("Couldn't copy. Try again.", FluxerToastVariant.danger));
      await finish(tester);
    });

    testWidgets('a blocked person cannot reach the clipboard', (
      WidgetTester tester,
    ) async {
      await press(
        tester,
        chat: chatState(
          messages: <Message>[
            ...withCode,
            codeMessage('code EVIL-666', id: 'evil', authorId: 'troll'),
          ],
        ),
        blocked: <String>{'troll'},
      );
      expect(clipboard.writes, <String>['ABX-291']);
      await finish(tester);
    });

    final Map<String, (ChatViewState, String?, String)> refusals =
        <String, (ChatViewState, String?, String)>{
          'no channel': (chatState(), null, 'Open a channel first.'),
          'a channel switch under way': (
            chatState(messages: withCode, channelId: 'last-channel'),
            kChannel,
            'Messages are still loading.',
          ),
          'still loading': (
            chatState(isLoading: true),
            kChannel,
            'Messages are still loading.',
          ),
          'catching up with the newest messages': (
            chatState(messages: withCode, isSyncing: true),
            kChannel,
            'Messages are still loading.',
          ),
          'a voice channel with its chat closed': (
            chatState(hasMoreMessages: true),
            kChannel,
            "This channel's messages aren't loaded. Open its chat and try "
                'again.',
          ),
          'reading history': (
            chatState(messages: withCode, hasMoreNewerMessages: true),
            kChannel,
            "Newer messages aren't loaded. Jump to the present first.",
          ),
          'no code': (
            chatState(messages: <Message>[codeMessage('gg')]),
            kChannel,
            'No lobby code in the loaded messages.',
          ),
        };
    for (final MapEntry<String, (ChatViewState, String?, String)> row
        in refusals.entries) {
      testWidgets('${row.key}: copies nothing and says why', (
        WidgetTester tester,
      ) async {
        final (ChatViewState chat, String? channelId, String message) =
            row.value;
        await press(tester, chat: chat, channelId: channelId);
        expect(clipboard.writes, isEmpty);
        expect(toast(), (message, FluxerToastVariant.warning));
        await finish(tester);
      });
    }
  });
}
