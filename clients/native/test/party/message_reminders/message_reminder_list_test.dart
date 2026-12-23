import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/mention_inbox_card.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_list.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_opener.dart';

import '../../helpers/message_item_test_overrides.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/message_reminders_app.dart';
import 'support/message_reminders_support.dart';
import 'support/seed.dart';

const String _place = '#raid-plans (Night Raiders)';

/// Answers fetches by hand and records what was opened.
class _Server {
  final Map<String, Completer<Message>> asked = <String, Completer<Message>>{};
  final List<String> opened = <String>[];

  Future<Message> fetch({
    required String channelId,
    required String messageId,
  }) => (asked[messageId] ??= Completer<Message>()).future;

  void answer(String id, {String text = 'from the server'}) =>
      asked[id]!.complete(
        Message(
          id: id,
          channelId: '500',
          authorId: '42',
          authorName: 'Mira',
          content: text,
          timestamp: DateTime.utc(2026, 7, 15),
        ),
      );

  void fail(String id, {int? status}) {
    final RequestOptions request = RequestOptions();
    asked[id]!.completeError(
      DioException(
        requestOptions: request,
        response: status == null
            ? null
            : Response<void>(requestOptions: request, statusCode: status),
      ),
    );
  }
}

Future<ProviderContainer> _open(
  WidgetTester tester, {
  required _Server server,
  List<MessageReminder> reminders = const <MessageReminder>[],
  List<String> onDevice = const <String>[],
  FakeClock? clock,
  bool use12Hour = false,
  TextDirection textDirection = TextDirection.ltr,
  Size size = const Size(1000, 800),
  double textScale = 1,
}) async {
  setTestWindow(tester, size: size, textScale: textScale);
  final FluxerDatabase database = openTestDatabase();
  await tester.runAsync(() async {
    await seedChannel(database);
    for (final String id in onDevice) {
      await seedMessage(database, id);
    }
  });
  final ProviderContainer container = await pumpReminders(
    tester,
    Builder(
      builder: (BuildContext context) => TextButton(
        onPressed: () => unawaited(showMessageReminderList(context)),
        child: const Text('open'),
      ),
    ),
    database: database,
    clock: clock,
    use12Hour: use12Hour,
    textDirection: textDirection,
    reminders: reminders,
    overrides: [
      ...messageItemTestProviderOverrides(),
      messageReminderFetchProvider.overrideWithValue(server.fetch),
      messageReminderNavigateProvider.overrideWithValue((
        MessageJumpLink link,
      ) async {
        server.opened.add(link.messageId);
      }),
    ],
  );
  await tester.tap(find.text('open'));
  await _settle(tester);
  return container;
}

/// The database answers in real time.
Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Finder _row(String id) => find.byKey(ValueKey<String>(id));
Finder _button(String id, String label) => find.descendant(
  of: _row(id),
  matching: find.widgetWithText(FluxerButton, label),
);

bool _hasFocus(Finder finder, WidgetTester tester) {
  final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
  if (focused == null) {
    return false;
  }
  final Element target = tester.element(finder);
  bool inside = focused == target;
  focused.visitAncestorElements((Element ancestor) {
    inside = inside || ancestor == target;
    return !inside;
  });
  return inside;
}

void main() {
  setUp(() {
    useNoFallbackAccount();
    // Avatars look for the image cache on disk.
    final Directory cache = Directory.systemTemp.createTempSync('reminders');
    const MethodChannel channel = MethodChannel(
      'plugins.flutter.io/path_provider',
    );
    final TestDefaultBinaryMessenger messenger =
        TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger
          ..setMockMethodCallHandler(
            channel,
            (MethodCall _) async => cache.path,
          );
    addTearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      cache.deleteSync(recursive: true);
    });
  });

  testWidgets('due ones first, then by time, with place and count', (
    WidgetTester tester,
  ) async {
    await _open(
      tester,
      server: _Server(),
      onDevice: <String>['1', '2', '3', '4'],
      reminders: <MessageReminder>[
        reminderOf('1'),
        afterGameOf('2', dueAtMs: kNow + 2 * kHour),
        reminderOf(
          '3',
          dueAtMs: DateTime(2026, 7, 16, 10).millisecondsSinceEpoch,
        ),
        reminderOf(
          '4',
          dueAtMs: kNow + 4 * kDay,
          stage: MessageReminderStage.shown,
        ),
      ],
    );
    expect(find.text('Message reminders'), findsOneWidget);
    expect(find.text('4 of 25'), findsOneWidget);
    final List<Finder> lines = <Finder>[
      find.text('Due'),
      find.text('Today at 21:40'),
      find.text('When you stop playing, or after 23:10'),
      find.text('Tomorrow at 10:00'),
    ];
    double last = 0;
    for (final Finder line in lines) {
      await tester.scrollUntilVisible(
        line,
        50,
        scrollable: find
            .descendant(
              of: find.byType(MessageReminderList),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      final double at = tester.getTopLeft(line).dy;
      if (line != lines.last) {
        expect(at, greaterThan(last));
      }
      last = at;
    }
    expect(find.byType(MentionInboxCard), findsWidgets);
    expect(
      find.textContaining('Night Raiders', findRichText: true),
      findsWidgets,
    );
    await finish(tester);
  });

  testWidgets('says how to add one, and ignores a second opening', (
    WidgetTester tester,
  ) async {
    await _open(tester, server: _Server());
    expect(find.text(testL10n.partyMessageReminderEmptyTitle), findsOneWidget);
    expect(find.textContaining('Right-click a message'), findsOneWidget);
    expect(
      find.textContaining(testL10n.partyPlayTimesTitle),
      findsOneWidget,
      reason: 'where the reminders for a time in a message are',
    );
    expect(find.text('0 of 25'), findsOneWidget);
    unawaited(
      showMessageReminderList(tester.element(find.byType(MessageReminderList))),
    );
    await _settle(tester);
    expect(find.byType(MessageReminderList), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(MessageReminderList), findsNothing);
    await tester.tap(find.text('open'));
    await _settle(tester);
    expect(find.byType(MessageReminderList), findsOneWidget);
    await finish(tester);
  });

  testWidgets('fetches what is missing one at a time', (
    WidgetTester tester,
  ) async {
    final _Server server = _Server();
    await _open(
      tester,
      server: server,
      onDevice: <String>['1'],
      reminders: <MessageReminder>[
        for (final (int i, String id) in <String>['1', '2', '3', '4'].indexed)
          reminderOf(id, dueAtMs: kNow + (i + 1) * kMinute),
      ],
      size: const Size(1000, 1600),
    );
    expect(server.asked.keys, <String>['2']);
    expect(
      find.text(testL10n.partyMessageReminderRowLoading),
      findsNWidgets(3),
    );
    server.answer('2');
    await _settle(tester);
    expect(
      find.textContaining('from the server', findRichText: true),
      findsOneWidget,
    );
    expect(server.asked.keys, <String>['2', '3']);
    server.fail('3', status: 404);
    await _settle(tester);
    expect(find.text('This message was deleted'), findsOneWidget);
    expect(
      tester.widget<FluxerButton>(_button('3', 'Open')).onPressedAsync,
      isNull,
    );
    server.fail('4');
    await _settle(tester);
    expect(find.text('Could not load this message'), findsOneWidget);
    await tester.tap(_button('4', 'Open'));
    await _settle(tester);
    expect(server.opened, <String>['4']);
    await finish(tester);
  });

  testWidgets('stops fetching when it closes', (WidgetTester tester) async {
    final _Server server = _Server();
    await _open(
      tester,
      server: server,
      reminders: <MessageReminder>[
        reminderOf('1', dueAtMs: kNow + 1),
        reminderOf('2', dueAtMs: kNow + 2),
      ],
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    server.answer('1');
    await _settle(tester);
    expect(server.asked.keys, <String>['1']);
    await finish(tester);
  });

  testWidgets('shows another account only its own', (
    WidgetTester tester,
  ) async {
    final _Server server = _Server();
    final ProviderContainer container = await _open(
      tester,
      server: server,
      reminders: <MessageReminder>[
        reminderOf('1', dueAtMs: kNow + 1),
        reminderOf('2', dueAtMs: kNow + 2),
      ],
    );
    store(container, <MessageReminder>[reminderOf('9')], userId: kOther);
    signIn(container, kOther);
    await _settle(tester);
    server.answer('1');
    await _settle(tester);
    expect(server.asked.keys, <String>['1', '9']);
    expect(_row('1'), findsNothing);
    expect(_row('9'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('opens and removes with the keyboard; focus stays near', (
    WidgetTester tester,
  ) async {
    final _Server server = _Server();
    final ProviderContainer container = await _open(
      tester,
      server: server,
      size: const Size(1000, 1600),
      reminders: <MessageReminder>[
        reminderOf('1', dueAtMs: kNow + kMinute),
        reminderOf('2', dueAtMs: kNow + 2 * kMinute),
        reminderOf('3', dueAtMs: kNow + 3 * kMinute),
      ],
    );
    server.fail('1', status: 404);
    await _settle(tester);
    server.answer('2');
    await _settle(tester);
    server.answer('3');
    await _settle(tester);

    final Finder middle = _button('2', 'Cancel reminder');
    for (int i = 0; i < 20 && !_hasFocus(middle, tester); i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(_hasFocus(middle, tester), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(_row('2'), findsNothing);
    expect(
      _hasFocus(_button('3', 'Cancel reminder'), tester),
      isTrue,
      reason: 'next',
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(
      _hasFocus(_button('1', 'Cancel reminder'), tester),
      isTrue,
      reason: 'previous',
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(stateOf(container).reminders, isEmpty);
    expect(find.text(testL10n.partyMessageReminderEmptyTitle), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(
      find.byType(MessageReminderList),
      findsNothing,
      reason: 'the focus was on Close',
    );
    await finish(tester);
  });

  testWidgets('cancelling can be undone', (WidgetTester tester) async {
    final MessageReminder first = reminderOf('1');
    final MessageReminder second = reminderOf('2', dueAtMs: kNow + kHour);
    final ProviderContainer container = await _open(
      tester,
      server: _Server(),
      onDevice: <String>['1', '2'],
      size: const Size(1000, 1600),
      reminders: <MessageReminder>[first, second],
    );
    await tester.tap(_button('1', 'Cancel reminder'));
    await _settle(tester);
    expect(_row('1'), findsNothing);
    final FluxerToast toast = toastsOf(container).single;
    expect(toast.message, 'Reminder cancelled');
    expect(toast.action!.label, 'Undo');
    toast.action!.onPressed();
    await _settle(tester);
    expect(_row('1'), findsOneWidget);
    expect(stateOf(container).reminders, <MessageReminder>[first, second]);
    await finish(tester);
  });

  testWidgets('Open leads to the message', (WidgetTester tester) async {
    final _Server server = _Server();
    final ProviderContainer container = await _open(
      tester,
      server: server,
      onDevice: <String>['1'],
      reminders: <MessageReminder>[reminderOf('1')],
    );
    await tester.tap(_button('1', 'Open'));
    await tester.pump();
    server.answer('1');
    await _settle(tester);
    expect(server.opened, <String>['1']);
    expect(stateOf(container).reminders, isEmpty);
    await finish(tester);
  });

  testWidgets('a screen reader hears place and time on the buttons', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _open(
      tester,
      server: _Server(),
      onDevice: <String>['1'],
      reminders: <MessageReminder>[reminderOf('1')],
    );
    expect(
      find.bySemanticsLabel('Open the message in $_place. Today at 21:40'),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel('Cancel the reminder for $_place. Today at 21:40'),
      findsOneWidget,
    );
    semantics.dispose();
    await finish(tester);
  });

  testWidgets('a row keeps its place when it comes due', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _open(
      tester,
      server: _Server(),
      onDevice: <String>['1', '2'],
      size: const Size(1000, 1600),
      reminders: <MessageReminder>[
        reminderOf('1', dueAtMs: kNow + kMinute),
        reminderOf('2', dueAtMs: kNow + 2 * kMinute),
      ],
    );
    notifierOf(
      container,
    ).advanceStage(<String>{'2'}, MessageReminderStage.shown, accountId: kMe);
    await _settle(tester);
    expect(find.text('Due'), findsOneWidget);
    expect(
      tester.getTopLeft(_row('1')).dy,
      lessThan(tester.getTopLeft(_row('2')).dy),
    );
    await finish(tester);
  });

  for (final TextDirection direction in TextDirection.values) {
    testWidgets('fits 400 px at 150% text (${direction.name})', (
      WidgetTester tester,
    ) async {
      final _Server server = _Server();
      await _open(
        tester,
        server: server,
        onDevice: <String>['1'],
        use12Hour: true,
        textDirection: direction,
        size: const Size(400, 900),
        textScale: 1.5,
        reminders: <MessageReminder>[
          afterGameOf('1'),
          reminderOf('2', dueAtMs: kNow + 4 * kHour),
        ],
      );
      expect(tester.takeException(), isNull);
      expect(
        find.textContaining(RegExp(r'or after 12:10\sAM')),
        findsOneWidget,
      );
      final Rect remove = tester.getRect(_button('1', 'Cancel reminder'));
      expect(remove.left, greaterThanOrEqualTo(0));
      expect(remove.right, lessThanOrEqualTo(400));
      await finish(tester);
    });
  }
}
