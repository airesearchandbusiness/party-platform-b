import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/chat_fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/media_options_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/mobile_media_options_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/message_bottom_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/message_context_menu.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_translation_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/saved_message_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/favorite_media_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_time_message_action.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/play_times_app.dart';
import 'support/play_times_support.dart';

/// Tonight, 21:00 in Berlin.
final int _tonight = unixOf(2026, 7, 15, 19);

MessageActionPermissions _permissions({
  bool isDm = false,
  bool isPreviewing = false,
}) => MessageActionPermissions(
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
);

Message _message(String content, {int type = 0}) => Message(
  id: 'm1',
  channelId: 'c1',
  authorId: 'u1',
  authorName: 'Alex',
  content: content,
  timestamp: DateTime.utc(2026, 7, 15),
  type: type,
);

const Attachment _image = Attachment(
  id: 'a1',
  filename: 'image.png',
  url: 'https://example.com/image.png',
  contentType: 'image/png',
);

/// Which real menu the test opens.
enum _Host { contextMenu, sheet, mediaSheet }

Future<ProviderContainer> _open(
  WidgetTester tester, {
  required String content,
  _Host host = _Host.contextMenu,
  bool isDm = false,
  bool isPreviewing = false,
  String? guildId = 'g1',
  FakeClock? clock,
  bool supported = true,
  Future<void> Function(ProviderContainer container)? before,
  List<Override> overrides = const <Override>[],
}) async {
  setTestWindow(tester);
  final Message message = host == _Host.mediaSheet
      ? _message(content).copyWith(attachments: const <Attachment>[_image])
      : _message(content);
  final ProviderContainer container = await pumpPlayTimes(
    tester,
    Consumer(
      builder: (BuildContext context, WidgetRef ref, Widget? _) => TextButton(
        onPressed: () => unawaited(switch (host) {
          _Host.contextMenu => showMessageContextMenu(
            context,
            position: const Offset(200, 100),
            message: message,
            permissions: _permissions(isDm: isDm, isPreviewing: isPreviewing),
            callbacks: const MessageActionCallbacks(),
            hostRef: ref,
            quickReactionGuildId: guildId,
          ),
          _Host.sheet => showMessageBottomSheet(
            context,
            message: message,
            isOwnMessage: false,
            isDmChannel: isDm,
            canDelete: false,
            canReport: false,
            canAddReactions: false,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
          _Host.mediaSheet => showMobileMediaOptionsSheet(
            context: context,
            ref: ref,
            launchContext: MediaOptionsLaunchContext(
              fallbackUrl: '',
              attachmentId: _image.id,
              filename: _image.filename,
              actionScope: MessageMediaActionScope(
                message: message,
                permissions: _permissions(
                  isDm: isDm,
                  isPreviewing: isPreviewing,
                ),
                callbacks: const MessageActionCallbacks(),
              ),
            ),
          ),
        }),
        child: const Text('open'),
      ),
    ),
    clock: clock ?? FakeClock(kTestNow),
    supported: supported,
    overrides: <Override>[
      channelByIdProvider('c1').overrideWith((Ref ref) => Stream.value(null)),
      activeChannelIdProvider.overrideWithValue('c1'),
      // "Remind me" about the message itself is another feature.
      messageReminderDesktopProvider.overrideWithValue(false),
      contextualGuildIdProvider.overrideWithValue(guildId),
      isMessageSavedProvider(
        'm1',
      ).overrideWith((Ref ref) => Stream<bool>.value(false)),
      favoriteMemesProvider.overrideWith(
        (Ref ref) => Stream<List<FavoriteMeme>>.value(const <FavoriteMeme>[]),
      ),
      messageTranslationAvailableProvider.overrideWith(
        (Ref ref) => Future<bool>.value(false),
      ),
      ...overrides,
    ],
  );
  await before?.call(container);
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return container;
}

List<PlayReminder> _reminders(ProviderContainer container) =>
    container.read(playRemindersProvider);

FluxerToast _toast(ProviderContainer container) =>
    container.read(toastProvider).last.toast;

final Finder _before = find.text(testL10n.partyReminderBefore(10));
final Finder _anyItem = find.textContaining(
  RegExp('^(Remind me|Cancel remin)'),
);

Future<void> _finish(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpAndSettle();
}

void main() {
  for (final _Host host in _Host.values) {
    group(host.name, () {
      testWidgets('sets a reminder and Undo takes it back', (
        WidgetTester tester,
      ) async {
        final ProviderContainer container = await _open(
          tester,
          host: host,
          content: 'raid <t:$_tonight:F>',
        );
        await tester.ensureVisible(_before);
        await tester.tap(_before);
        await tester.pumpAndSettle();
        expect(_before, findsNothing, reason: 'the menu closed');
        final PlayReminder reminder = _reminders(container).single;
        expect(reminder.targetUnix, _tonight);
        expect(reminder.fireAtUnix, _tonight - 600);
        expect(reminder.guildId, 'g1');
        final FluxerToast toast = _toast(container);
        expect(toast.message, 'Reminder set for Today, 20:50');
        toast.action!.onPressed();
        expect(_reminders(container), isEmpty);
        await _finish(tester);
      });

      testWidgets('offers to cancel the one that is set', (
        WidgetTester tester,
      ) async {
        final ProviderContainer container = await _open(
          tester,
          host: host,
          content: '<t:$_tonight:F>',
          before: (ProviderContainer container) async => container
              .read(playRemindersProvider.notifier)
              .add(testReminder(targetUnix: _tonight), userId: 'a'),
        );
        final Finder cancel = find.text(testL10n.partyReminderCancel);
        await tester.ensureVisible(cancel);
        await tester.tap(cancel);
        await tester.pumpAndSettle();
        expect(_reminders(container), isEmpty);
        _toast(container).action!.onPressed();
        expect(_reminders(container), hasLength(1));
        await _finish(tester);
      });

      testWidgets('is not there without a time ahead', (
        WidgetTester tester,
      ) async {
        await _open(tester, host: host, content: '<t:${_tonight - 86400}:F>');
        expect(_anyItem, findsNothing);
      });

      testWidgets('is not there on phones', (WidgetTester tester) async {
        await _open(
          tester,
          host: host,
          content: '<t:$_tonight:F>',
          supported: false,
        );
        expect(_anyItem, findsNothing);
      });

      testWidgets('not for a server message whose server is unknown', (
        WidgetTester tester,
      ) async {
        await _open(
          tester,
          host: host,
          content: '<t:$_tonight:F>',
          guildId: null,
        );
        expect(find.text(testL10n.chatMessageMarkAsUnread), findsOneWidget);
        expect(_anyItem, findsNothing);
      });
    });
  }

  testWidgets('a host with its own way to close is closed that way, once', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    int closed = 0;
    final ProviderContainer container = await pumpPlayTimes(
      tester,
      Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) =>
            SingleChildScrollView(
              child: Column(
                children: buildMessageActionMenuGroups(
                  context: context,
                  ref: ref,
                  message: _message('<t:$_tonight:F>'),
                  permissions: _permissions(isDm: true),
                  onAction: (MessageAction _) {},
                  onCloseMenu: () => closed++,
                ),
              ),
            ),
      ),
      clock: FakeClock(kTestNow),
      overrides: <Override>[
        isMessageSavedProvider(
          'm1',
        ).overrideWith((Ref ref) => Stream<bool>.value(false)),
        messageTranslationAvailableProvider.overrideWith(
          (Ref ref) => Future<bool>.value(false),
        ),
      ],
    );
    await tester.ensureVisible(_before);
    await tester.tap(_before);
    await tester.pumpAndSettle();
    expect(closed, 1);
    expect(
      find.text(testL10n.partyReminderCancel),
      findsOneWidget,
      reason: 'no route was popped',
    );
    expect(_reminders(container), hasLength(1));
    await _finish(tester);
  });

  testWidgets('not in a preview', (WidgetTester tester) async {
    await _open(tester, content: '<t:$_tonight:F>', isPreviewing: true);
    expect(_anyItem, findsNothing);
  });

  testWidgets('a direct message needs no server', (WidgetTester tester) async {
    final ProviderContainer container = await _open(
      tester,
      content: '<t:$_tonight:F>',
      isDm: true,
      guildId: null,
    );
    await tester.tap(_before);
    await tester.pumpAndSettle();
    expect(_reminders(container).single.guildId, isNull);
    await _finish(tester);
  });

  testWidgets('close to the start it reminds at the start', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _open(
      tester,
      content: '<t:${unixOf(2026, 7, 15, 12, 5)}:R>',
    );
    await tester.tap(find.text(testL10n.partyReminderAtStart));
    await tester.pumpAndSettle();
    final PlayReminder reminder = _reminders(container).single;
    expect(reminder.fireAtUnix, reminder.targetUnix);
    await _finish(tester);
  });

  testWidgets('a time that passed with the menu open says so', (
    WidgetTester tester,
  ) async {
    final FakeClock clock = FakeClock(kTestNow);
    final ProviderContainer container = await _open(
      tester,
      content: '<t:$_tonight:F>',
      clock: clock,
    );
    clock.setUnix(_tonight);
    await tester.tap(_before);
    await tester.pumpAndSettle();
    expect(_reminders(container), isEmpty);
    expect(_toast(container).message, testL10n.partyReminderPassed);
    await _finish(tester);
  });

  testWidgets('a full list says so', (WidgetTester tester) async {
    final ProviderContainer container = await _open(
      tester,
      content: '<t:$_tonight:F>',
      before: (ProviderContainer container) async {
        for (int i = 0; i < kPlayRemindersMax; i++) {
          container
              .read(playRemindersProvider.notifier)
              .add(
                testReminder(targetUnix: _tonight, messageId: 'x$i'),
                userId: 'a',
              );
        }
      },
    );
    await tester.tap(_before);
    await tester.pumpAndSettle();
    expect(_reminders(container), hasLength(kPlayRemindersMax));
    expect(
      _toast(container).message,
      testL10n.partyReminderFull(kPlayRemindersMax),
    );
    await _finish(tester);
  });

  testWidgets('several times open one switch each', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _open(
      tester,
      content: '<t:$_tonight:F> or <t:${_tonight + 3600}:F>',
    );
    await tester.tap(find.text(testL10n.partyReminderChoose));
    await tester.pumpAndSettle();
    final Finder switches = find.byType(FluxerSettingsSwitchItem);
    expect(switches, findsNWidgets(2));
    await tester.tap(switches.last);
    await tester.pumpAndSettle();
    expect(_reminders(container).single.targetUnix, _tonight + 3600);
    expect(
      tester.widget<FluxerSettingsSwitchItem>(switches.last).value,
      isTrue,
    );
    await tester.tap(switches.last);
    await tester.pumpAndSettle();
    expect(_reminders(container), isEmpty);
    await _finish(tester);
  });

  testWidgets('messages that are not sent, or not from a person', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    late List<Widget> items;
    final FluxerDatabase database = openTestDatabase();
    Future<void> build(Message message) => pumpPlayTimes(
      tester,
      Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) {
          items = partyPlayTimeMenuItems(
            context: context,
            ref: ref,
            message: message,
            permissions: _permissions(isDm: true),
            style: PlayTimeMenuStyle.sheet,
            closeMenu: () {},
          );
          return const SizedBox.shrink();
        },
      ),
      clock: FakeClock(kTestNow),
      database: database,
    );
    final Message sent = _message('<t:$_tonight:F>');
    await build(sent);
    expect(items, hasLength(1));
    for (final Message message in <Message>[
      sent.copyWith(deliveryState: MessageDeliveryState.sending),
      sent.copyWith(deliveryState: MessageDeliveryState.failed),
      _message('<t:$_tonight:F>', type: 6),
    ]) {
      await tester.pumpWidget(const SizedBox.shrink());
      await build(message);
      expect(items, isEmpty);
    }
  });
}
