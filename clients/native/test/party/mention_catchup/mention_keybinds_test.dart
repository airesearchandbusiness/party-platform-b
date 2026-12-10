import 'package:drift/drift.dart' show Value;
import 'package:flutter/semantics.dart' show Assertiveness;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase, MembersCompanion, UsersCompanion;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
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
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/mention_catchup/mention_jump_announcer.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart'
    show GuildUserDisplay;

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

/// Records the calls the mention keys make, and answers the mention jump
/// with [jumps].
class _RecordingChatViewModel extends ChatViewModel {
  final List<String> calls = <String>[];
  bool jumps = true;

  /// The loaded messages; a jump lands on the next of [landings].
  List<Message> messages = const <Message>[];
  final List<String> landings = <String>[];

  @override
  ChatViewState build() => ChatViewState.empty;

  void _land(String messageId) {
    state = ChatViewState(
      channelId: _kChannel,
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
      hasMoreMessages: false,
      hasMoreNewerMessages: false,
      errorMessage: null,
      highlightedMessageId: messageId,
    );
  }

  @override
  void scrollToBottom() => calls.add('scrollToBottom');

  @override
  bool jumpToAdjacentMention({required bool older}) {
    calls.add('jumpToAdjacentMention(older: $older)');
    if (jumps && landings.isNotEmpty) {
      _land(landings.removeAt(0));
    }
    return jumps;
  }
}

const String _kChannel = 'channel-1';

Message _mention(String id, String author) => Message(
  id: id,
  channelId: _kChannel,
  authorId: 'id-$author',
  authorName: author,
  content: 'hey @me',
  timestamp: DateTime.utc(2026),
  isMentioned: true,
);

/// Streamer mode on, with Hide personal information as the player set it.
class _StreamerMode extends StreamerMode {
  _StreamerMode({required this.hidePersonal});

  final bool hidePersonal;

  @override
  StreamerModeState build() => StreamerModeState(
    manualEnabled: true,
    hidePersonalInformation: hidePersonal,
  );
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

  test('the landing announcement is brief and honours streamer mode', () {
    expect(
      mentionJumpAnnouncement(
        l10n: testL10n,
        hidePersonalInformation: false,
        author: 'Ana',
        channel: 'raids',
      ),
      'Mention from Ana in raids',
    );
    expect(
      mentionJumpAnnouncement(
        l10n: testL10n,
        hidePersonalInformation: false,
        author: 'Ana',
        channel: ' ',
      ),
      'Mention from Ana',
    );
    expect(
      mentionJumpAnnouncement(
        l10n: testL10n,
        hidePersonalInformation: true,
        author: 'Ana',
        channel: 'raids',
      ),
      'Jumped to mention',
    );
    expect(
      mentionJumpAnnouncement(l10n: testL10n, hidePersonalInformation: false),
      'Jumped to mention',
    );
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
    late FluxerDatabase database;

    Future<void> pumpHandlers(
      WidgetTester tester, {
      bool hidePersonal = false,
    }) async {
      chat = _RecordingChatViewModel();
      database = openTestDatabase();
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(database),
            chatViewModelProvider.overrideWith(() => chat),
            channelByIdProvider(_kChannel).overrideWith(
              (Ref ref) => Stream<Channel?>.value(
                const Channel(id: _kChannel, guildId: 'g1', name: 'raids'),
              ),
            ),
            streamerModeProvider.overrideWith(
              () => _StreamerMode(hidePersonal: hidePersonal),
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
      registry = container.read(keybindHandlerRegistryProvider);
      container
        ..read(chatViewModelProvider)
        // The open chat's header keeps its channel loaded.
        ..listen(channelByIdProvider(_kChannel), (_, _) {});
      await tester.pump();
      tester.takeAnnouncements();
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

    testWidgets('a landing is announced: author and channel, assertively, '
        'once the key rests', (WidgetTester tester) async {
      await pumpHandlers(tester);
      chat
        ..messages = <Message>[_mention('m1', 'Ana')]
        ..landings.add('m1');
      expect(await registry.invoke(KeybindAction.chatPreviousMention), isTrue);
      await tester.pump();
      expect(tester.takeAnnouncements(), isEmpty, reason: 'debounced');
      await tester.pump(kMentionJumpAnnounceDelay);
      expect(tester.takeAnnouncements(), <Matcher>[
        isAccessibilityAnnouncement(
          'Mention from Ana in raids',
          assertiveness: Assertiveness.assertive,
        ),
      ]);
      expect(toastMessages(), isEmpty);
      await finish(tester);
    });

    testWidgets('the author is spoken by the name the chat shows: the '
        'server nickname, not the account name', (WidgetTester tester) async {
      await pumpHandlers(tester);
      await tester.runAsync(() async {
        await database.userDao.upsertUser(
          UsersCompanion.insert(
            id: 'id-xX_n1ghtowl_Xx',
            username: 'xX_n1ghtowl_Xx',
          ),
        );
        await database.memberDao.upsertMember(
          MembersCompanion.insert(
            userId: 'id-xX_n1ghtowl_Xx',
            guildId: 'g1',
            nick: const Value('Owl'),
            roleIdsJson: const Value('[]'),
          ),
        );
      });
      // The landed message's row shows its author, which keeps the name
      // resolved.
      final ProviderSubscription<AsyncValue<GuildUserDisplay?>> row = container
          .listen(
            guildUserDisplayProvider(('id-xX_n1ghtowl_Xx', 'g1')),
            (_, _) {},
          );
      // Wait until the row shows the nickname, as the chat would.
      for (int i = 0; i < 50 && row.read().value?.displayName != 'Owl'; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump();
      }
      expect(row.read().value?.displayName, 'Owl');
      chat
        ..messages = <Message>[_mention('m1', 'xX_n1ghtowl_Xx')]
        ..landings.add('m1');
      expect(await registry.invoke(KeybindAction.chatNextMention), isTrue);
      await tester.pump(kMentionJumpAnnounceDelay);
      expect(tester.takeAnnouncements(), <Matcher>[
        isAccessibilityAnnouncement('Mention from Owl in raids'),
      ]);
      await finish(tester);
    });

    testWidgets('a mention whose row was never built is still spoken by '
        'the nickname, and the name is let go afterwards', (
      WidgetTester tester,
    ) async {
      await pumpHandlers(tester);
      await tester.runAsync(() async {
        await database.userDao.upsertUser(
          UsersCompanion.insert(
            id: 'id-xX_n1ghtowl_Xx',
            username: 'xX_n1ghtowl_Xx',
          ),
        );
        await database.memberDao.upsertMember(
          MembersCompanion.insert(
            userId: 'id-xX_n1ghtowl_Xx',
            guildId: 'g1',
            nick: const Value('Owl'),
            roleIdsJson: const Value('[]'),
          ),
        );
      });
      final Provider<AsyncValue<GuildUserDisplay?>> display =
          guildUserDisplayProvider(('id-xX_n1ghtowl_Xx', 'g1'));
      // Nothing shows this author: the landed row is off screen.
      expect(container.read(display.exists), isFalse);
      chat
        ..messages = <Message>[_mention('m1', 'xX_n1ghtowl_Xx')]
        ..landings.add('m1');
      expect(await registry.invoke(KeybindAction.chatNextMention), isTrue);
      // While the keys rest, the database answers.
      for (
        int i = 0;
        i < 50 && container.read(display).value?.displayName != 'Owl';
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
      }
      await tester.pump(kMentionJumpAnnounceDelay);
      expect(tester.takeAnnouncements(), <Matcher>[
        isAccessibilityAnnouncement('Mention from Owl in raids'),
      ]);
      await tester.pump();
      expect(
        container.read(display.exists),
        isFalse,
        reason: 'the announcement no longer holds the display',
      );
      await finish(tester);
    });

    testWidgets('an author known only by ID is not read out', (
      WidgetTester tester,
    ) async {
      await pumpHandlers(tester);
      chat
        ..messages = <Message>[_mention('m1', '')]
        ..landings.add('m1');
      expect(await registry.invoke(KeybindAction.chatNextMention), isTrue);
      await tester.pump(kMentionJumpAnnounceDelay);
      expect(tester.takeAnnouncements(), <Matcher>[
        isAccessibilityAnnouncement(testL10n.partyMentionJumpAnnouncementPlain),
      ]);
      await finish(tester);
    });

    testWidgets('key repeat speaks only where the keys stopped', (
      WidgetTester tester,
    ) async {
      await pumpHandlers(tester);
      chat
        ..messages = <Message>[
          _mention('m1', 'Ana'),
          _mention('m2', 'Bo'),
          _mention('m3', 'Cy'),
        ]
        ..landings.addAll(<String>['m3', 'm2', 'm1']);
      for (int i = 0; i < 3; i++) {
        expect(
          await registry.invoke(KeybindAction.chatPreviousMention),
          isTrue,
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pump(kMentionJumpAnnounceDelay);
      expect(tester.takeAnnouncements(), <Matcher>[
        isAccessibilityAnnouncement('Mention from Ana in raids'),
      ]);
      await finish(tester);
    });

    testWidgets('with Hide personal information neither author nor channel '
        'is spoken', (WidgetTester tester) async {
      await pumpHandlers(tester, hidePersonal: true);
      chat
        ..messages = <Message>[_mention('m1', 'Ana')]
        ..landings.add('m1');
      expect(await registry.invoke(KeybindAction.chatNextMention), isTrue);
      await tester.pump(kMentionJumpAnnounceDelay);
      expect(tester.takeAnnouncements(), <Matcher>[
        isAccessibilityAnnouncement(testL10n.partyMentionJumpAnnouncementPlain),
      ]);
      await finish(tester);
    });

    testWidgets('no landing: the toast speaks and a pending announcement is '
        'dropped', (WidgetTester tester) async {
      await pumpHandlers(tester);
      chat
        ..messages = <Message>[_mention('m1', 'Ana')]
        ..landings.add('m1');
      expect(await registry.invoke(KeybindAction.chatPreviousMention), isTrue);
      chat.jumps = false;
      expect(await registry.invoke(KeybindAction.chatPreviousMention), isTrue);
      await tester.pump(kMentionJumpAnnounceDelay);
      expect(tester.takeAnnouncements(), isEmpty);
      expect(toastMessages(), <String>[testL10n.partyMentionNoOlderLoaded]);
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
