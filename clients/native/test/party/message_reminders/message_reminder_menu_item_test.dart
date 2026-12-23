import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/chat_fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/message_context_menu.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_translation_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/saved_message_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/favorite_media_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_decision.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_game_watch.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/message_reminders_app.dart';
import 'support/message_reminders_support.dart';

class _Playing extends MessageReminderGameWatch {
  @override
  GameWatch build() => const GameWatch(signal: GameSignal.playing);
}

final Message _message = Message(
  id: '1',
  channelId: '500',
  authorId: '42',
  authorName: 'Mira',
  content: 'raid tonight?',
  timestamp: DateTime.utc(2026, 7, 15),
);

Future<ProviderContainer> _open(
  WidgetTester tester, {
  Message? message,
  FakeClock? clock,
  bool isDm = false,
  bool isPreviewing = false,
  bool isDesktop = true,
  bool isPlaying = false,
  bool isSignedIn = true,
  bool use12Hour = false,
  String? guildId = '700',
  String activeChannelId = '500',
  Stream<Channel?>? channel,
  List<MessageReminder> reminders = const <MessageReminder>[],
  FluxerDatabase? database,
}) async {
  setTestWindow(tester);
  final Message shown = message ?? _message;
  final ProviderContainer container = await pumpReminders(
    tester,
    Consumer(
      builder: (BuildContext context, WidgetRef ref, Widget? _) => TextButton(
        onPressed: () => unawaited(
          showMessageContextMenu(
            context,
            position: const Offset(200, 60),
            message: shown,
            permissions: MessageActionPermissions(
              isOwnMessage: false,
              isDmChannel: isDm,
              canDelete: false,
              canReport: false,
              canAddReactions: false,
              canPinMessage: false,
              canManageMessages: false,
              canSendMessages: true,
              developerMode: false,
              isPreviewing: isPreviewing,
            ),
            callbacks: const MessageActionCallbacks(),
            hostRef: ref,
            quickReactionGuildId: guildId,
          ),
        ),
        child: const Text('open'),
      ),
    ),
    clock: clock,
    use12Hour: use12Hour,
    isDesktop: isDesktop,
    database: database,
    reminders: reminders,
    overrides: [
      if (isPlaying)
        messageReminderGameWatchProvider.overrideWith(_Playing.new),
      channelByIdProvider(
        '500',
      ).overrideWith((Ref ref) => channel ?? Stream<Channel?>.value(null)),
      activeChannelIdProvider.overrideWithValue(activeChannelId),
      contextualGuildIdProvider.overrideWithValue(guildId),
      isMessageSavedProvider(
        shown.id,
      ).overrideWith((Ref ref) => Stream<bool>.value(false)),
      favoriteMemesProvider.overrideWith(
        (Ref ref) => Stream<List<FavoriteMeme>>.value(const <FavoriteMeme>[]),
      ),
      messageTranslationAvailableProvider.overrideWith(
        (Ref ref) => Future<bool>.value(false),
      ),
    ],
  );
  if (!isSignedIn) {
    signOut(container);
  }
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return container;
}

final Finder _item = find.text(testL10n.partyMessageReminderMenu);

Future<void> _openSubmenu(WidgetTester tester) async {
  await tester.tap(_item);
  await tester.pumpAndSettle();
}

List<String> _choices(WidgetTester tester) => <String>[
  for (final ContextMenuItem item in tester.widgetList<ContextMenuItem>(
    find.byType(ContextMenuItem),
  ))
    if (item.label.startsWith(RegExp('In |When|Tomorrow|Today|Cancel|Remind')))
      item.label,
];

ContextMenuItem _choice(WidgetTester tester, String label) =>
    tester.widget<ContextMenuItem>(find.widgetWithText(ContextMenuItem, label));

Future<void> _press(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
  expect(_item, findsNothing, reason: 'the menu closed');
}

void main() {
  setUp(useNoFallbackAccount);

  testWidgets('comes before Mark as unread, with three times', (
    WidgetTester tester,
  ) async {
    await _open(tester);
    final double item = tester.getTopLeft(_item).dy;
    expect(
      tester.getTopLeft(find.text(testL10n.chatMessageMarkAsUnread)).dy,
      greaterThan(item),
    );
    expect(
      tester.getTopLeft(find.text(testL10n.chatMessageBookmark)).dy,
      lessThan(item),
    );
    await _openSubmenu(tester);
    expect(_choices(tester), <String>[
      'In 30 minutes',
      'In 2 hours',
      'Tomorrow at 10:00',
    ]);
    expect(_choice(tester, 'In 30 minutes').hint, '21:40');
    expect(_choice(tester, 'In 2 hours').hint, '23:10');
    expect(_choice(tester, 'Tomorrow at 10:00').hint, isNull);
    await finish(tester);
  });

  testWidgets('is directly below the item for a time in the message', (
    WidgetTester tester,
  ) async {
    // The other feature reads its own clock, so far ahead of today.
    final int first =
        DateTime.now().add(const Duration(days: 2)).millisecondsSinceEpoch ~/
        1000;
    await _open(
      tester,
      message: _message.copyWith(
        content: '<t:$first:f> or <t:${first + 3600}:f>?',
      ),
    );
    final double above = tester
        .getTopLeft(find.text(testL10n.partyReminderChoose))
        .dy;
    final double item = tester.getTopLeft(_item).dy;
    final double below = tester
        .getTopLeft(find.text(testL10n.chatMessageMarkAsUnread))
        .dy;
    expect(item, greaterThan(above));
    expect(below, greaterThan(item));
    expect(item - above, closeTo(below - item, 4), reason: 'nothing between');
    await finish(tester);
  });

  testWidgets("takes the server from the message's own channel", (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _open(
      tester,
      activeChannelId: '501',
      channel: Stream<Channel?>.value(
        const Channel(id: '500', guildId: '701', name: 'plans'),
      ),
    );
    await _openSubmenu(tester);
    await _press(tester, 'In 2 hours');
    expect(stateOf(container).reminders.single.guildId, '701');
    await finish(tester);
  });

  testWidgets('keeps its place, disabled, while the channel loads', (
    WidgetTester tester,
  ) async {
    final StreamController<Channel?> channel = StreamController<Channel?>();
    addTearDown(channel.close);
    await _open(tester, activeChannelId: '501', channel: channel.stream);
    FluxerMenuSubmenuItem item() => tester.widget<FluxerMenuSubmenuItem>(
      find.ancestor(of: _item, matching: find.byType(FluxerMenuSubmenuItem)),
    );
    expect(item().enabled, isFalse);
    final double top = tester.getTopLeft(_item).dy;
    channel.add(const Channel(id: '500', guildId: '701', name: 'plans'));
    await tester.pumpAndSettle();
    expect(item().enabled, isTrue);
    expect(tester.getTopLeft(_item).dy, top);
    await finish(tester);
  });

  testWidgets('offers the end of the game first, during one', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _open(tester, isPlaying: true);
    await _openSubmenu(tester);
    expect(_choices(tester).first, 'When I stop playing');
    await _press(tester, 'When I stop playing');
    expect(
      stateOf(container).reminders.single,
      afterGameOf('1', dueAtMs: kNow + 3 * kHour),
    );
    expect(
      toastsOf(container).single.message,
      "I'll remind you when you stop playing",
    );
    await finish(tester);
  });

  testWidgets('counts from the press; Undo works after the menu is gone', (
    WidgetTester tester,
  ) async {
    final FakeClock clock = FakeClock();
    final ProviderContainer container = await _open(tester, clock: clock);
    await _openSubmenu(tester);
    clock.ms += 5 * kMinute;
    await _press(tester, 'In 30 minutes');
    final MessageReminder set = stateOf(container).reminders.single;
    expect(set.dueAtMs, kNow + 35 * kMinute);
    expect(set.guildId, '700');
    expect(set.channelId, '500');
    final FluxerToast toast = toastsOf(container).single;
    expect(toast.message, "I'll remind you at 21:45");
    expect(toast.action!.label, 'Undo');
    toast.action!.onPressed();
    expect(stateOf(container).reminders, isEmpty);
    await finish(tester);
  });

  testWidgets('during the night the morning is today; 12-hour clock', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _open(
      tester,
      clock: FakeClock()
        ..ms = DateTime(2026, 7, 16, 1, 30).millisecondsSinceEpoch,
      use12Hour: true,
      isDm: true,
    );
    await _openSubmenu(tester);
    final String label = _choices(tester).last;
    expect(label, matches(RegExp(r'^Today at 10:00\sAM$')));
    expect(
      _choice(tester, 'In 30 minutes').hint,
      matches(RegExp(r'^2:00\sAM$')),
    );
    await _press(tester, label);
    expect(stateOf(container).reminders.single.guildId, isNull);
    expect(
      stateOf(container).reminders.single.dueAtMs,
      DateTime(2026, 7, 16, 10).millisecondsSinceEpoch,
    );
    expect(
      toastsOf(container).single.message,
      startsWith("I'll remind you today at 10:00"),
    );
    await finish(tester);
  });

  testWidgets('says what is set, replaces it, and Undo brings it back', (
    WidgetTester tester,
  ) async {
    final MessageReminder first = reminderOf('1');
    final ProviderContainer container = await _open(
      tester,
      reminders: <MessageReminder>[first],
    );
    await _openSubmenu(tester);
    expect(_choices(tester).first, 'Reminder: Today at 21:40');
    expect(_choice(tester, 'Reminder: Today at 21:40').isDisabled, isTrue);
    expect(_choices(tester).last, 'Cancel reminder');
    await _press(tester, 'Tomorrow at 10:00');
    expect(stateOf(container).reminders.single, isNot(first));
    expect(
      toastsOf(container).single.message,
      "I'll remind you tomorrow at 10:00",
    );
    toastsOf(container).single.action!.onPressed();
    expect(stateOf(container).reminders.single, first);
    await finish(tester);
  });

  testWidgets('removes it, with Undo', (WidgetTester tester) async {
    final MessageReminder first = reminderOf('1');
    final ProviderContainer container = await _open(
      tester,
      reminders: <MessageReminder>[first],
    );
    await _openSubmenu(tester);
    await _press(tester, 'Cancel reminder');
    expect(stateOf(container).reminders, isEmpty);
    expect(toastsOf(container).single.message, 'Reminder cancelled');
    toastsOf(container).single.action!.onPressed();
    expect(stateOf(container).reminders.single, first);
    await finish(tester);
  });

  testWidgets('a full list says so and leads to it', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _open(
      tester,
      reminders: <MessageReminder>[
        for (int i = 0; i < kMessageRemindersMax; i++) reminderOf('${100 + i}'),
      ],
    );
    await _openSubmenu(tester);
    await _press(tester, 'In 2 hours');
    expect(stateOf(container).find('1'), isNull);
    final FluxerToast toast = toastsOf(container).single;
    expect(toast.message, 'You already have 25 reminders');
    expect(toast.action!.label, testL10n.partyMessageReminderShowList);
    await finish(tester);
  });

  testWidgets('is not there where it could not work', (
    WidgetTester tester,
  ) async {
    Future<void> expectHidden(String reason) async {
      expect(find.byType(ContextMenuItem), findsWidgets, reason: reason);
      expect(_item, findsNothing, reason: reason);
      await finish(tester);
    }

    final FluxerDatabase database = openTestDatabase();
    await _open(tester, database: database, isDesktop: false);
    await expectHidden('phone');
    await _open(tester, database: database, isPreviewing: true);
    await expectHidden('previewing');
    await _open(tester, database: database, guildId: null);
    await expectHidden('unknown server');
    await _open(tester, database: database, isSignedIn: false);
    await expectHidden('signed out');
    await _open(
      tester,
      database: database,
      message: _message.copyWith(deliveryState: MessageDeliveryState.sending),
    );
    await expectHidden('sending');
    await _open(
      tester,
      database: database,
      message: _message.copyWith(deliveryState: MessageDeliveryState.failed),
    );
    await expectHidden('failed');
    await _open(
      tester,
      database: database,
      message: Message(
        id: '1',
        channelId: '500',
        authorId: '42',
        authorName: 'Mira',
        content: '',
        timestamp: DateTime.utc(2026),
        type: 7,
      ),
    );
    await expectHidden('a system message');
  });
}
