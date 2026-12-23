import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_opener.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/message_reminders_support.dart';

DioException _httpError(int status) {
  final RequestOptions request = RequestOptions();
  return DioException(
    requestOptions: request,
    response: Response<void>(requestOptions: request, statusCode: status),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FluxerDatabase database;
  late ProviderContainer container;
  late Completer<Message> answer;
  late int fetches;
  late List<MessageJumpLink> opened;
  final MessageReminder reminder = reminderOf('1');
  final Message message = Message(
    id: '1',
    channelId: '500',
    authorId: '42',
    authorName: 'Mira',
    content: 'hello',
    timestamp: DateTime.utc(2026),
  );

  void init() {
    answer = Completer<Message>();
    fetches = 0;
    opened = <MessageJumpLink>[];
    container = newContainer(
      clock: FakeClock(),
      database: database,
      overrides: [
        // Without the database, which could not close after fake time.
        appLocalizationsProvider.overrideWithValue(testL10n),
        messageReminderFetchProvider.overrideWithValue(({
          required String channelId,
          required String messageId,
        }) {
          fetches++;
          return answer.future;
        }),
        messageReminderNavigateProvider.overrideWithValue(
          (MessageJumpLink link) async => opened.add(link),
        ),
      ],
    );
    notifierOf(container).set(reminder, accountId: kMe);
  }

  setUp(() {
    useNoFallbackAccount();
    database = openTestDatabase();
    init();
  });

  Future<void> open() => container
      .read(messageReminderOpenerProvider)
      .open(reminder, accountId: kMe);

  test('opens the message and drops the reminder', () async {
    answer.complete(message);
    await open();
    expect(opened.single.scope, '700');
    expect(opened.single.channelId, '500');
    expect(opened.single.messageId, '1');
    expect(stateOf(container).reminders, isEmpty);
    expect(toastsOf(container), isEmpty);
  });

  test('a direct message opens the chat', () async {
    answer.complete(message);
    await container
        .read(messageReminderOpenerProvider)
        .open(reminderOf('2', guildId: null), accountId: kMe);
    expect(opened.single.scope, '@me');
  });

  test('a deleted message says so and opens nothing', () async {
    answer.completeError(_httpError(404));
    await open();
    expect(opened, isEmpty);
    expect(stateOf(container).reminders, isEmpty);
    expect(
      toastsOf(container).single.message,
      testL10n.partyMessageReminderDeletedNotice,
    );
  });

  test('any other failure opens the chat and keeps the reminder', () async {
    for (final Object error in <Object>[
      _httpError(403),
      _httpError(500),
      Exception('offline'),
    ]) {
      init();
      answer.completeError(error);
      await open();
      expect(opened, hasLength(1), reason: '$error');
      expect(stateOf(container).reminders, hasLength(1));
      expect(toastsOf(container), isEmpty);
    }
  });

  test('waits 3 seconds at most', () {
    fakeAsync((FakeAsync async) {
      unawaited(open());
      async.elapse(const Duration(milliseconds: 2900));
      expect(opened, isEmpty);
      async.elapse(const Duration(milliseconds: 200));
      expect(opened, hasLength(1));
      expect(stateOf(container).reminders, hasLength(1));
    });
  });

  test('a second press while it waits does nothing', () async {
    final Future<void> first = open();
    await open();
    answer.complete(message);
    await first;
    expect(fetches, 1);
    expect(opened, hasLength(1));
  });

  for (final int? status in <int?>[null, 404, 500]) {
    test('gives up when the account changed ($status)', () async {
      final Future<void> opening = open();
      signIn(container, kOther);
      if (status == null) {
        answer.complete(message);
      } else {
        answer.completeError(_httpError(status));
      }
      await opening;
      expect(opened, isEmpty);
      expect(toastsOf(container), isEmpty);
      expect(storedIn(container), hasLength(1));
    });
  }

  test('does nothing once signed out', () async {
    signOut(container);
    await open();
    expect(fetches, 0);
    expect(opened, isEmpty);
  });
}
