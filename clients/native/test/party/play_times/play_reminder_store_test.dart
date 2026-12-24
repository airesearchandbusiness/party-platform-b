import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';

import '../../helpers/open_test_database.dart';
import 'support/play_times_support.dart';

class _User extends CurrentUserId {
  @override
  String? build() => 'a';

  @override
  void set(String? id) => state = id;
}

_User _user(ProviderContainer container) =>
    container.read(currentUserIdProvider.notifier) as _User;

Future<ProviderContainer> _start(FluxerDatabase database) async {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(database),
      currentUserIdProvider.overrideWith(_User.new),
    ],
  );
  addTearDown(container.dispose);
  await container.read(localSettingsStoreProvider).load();
  container.read(authStateProvider.notifier).setAuthenticated(value: true);
  return container;
}

List<String> _messages(ProviderContainer container) => <String>[
  for (final PlayReminder reminder in container.read(playRemindersProvider))
    reminder.messageId,
];

PlayRemindersNotifier _store(ProviderContainer container) =>
    container.read(playRemindersProvider.notifier);

void main() {
  late FluxerDatabase database;
  setUp(() => database = openTestDatabase());

  group('decoding', () {
    final Map<String, Object?> good = testReminder(targetUnix: 9000).toJson();

    test('round trip', () {
      final PlayReminder reminder = testReminder(
        targetUnix: 9000,
        guildId: null,
        notified: true,
      );
      expect(PlayReminder.fromJson(reminder.toJson()), reminder);
    });

    test('one bad entry costs only itself', () {
      final List<PlayReminder> read = decodePlayReminders(<String, Object?>{
        'v': 1,
        'items': <Object?>[
          null,
          'x',
          <String, Object?>{},
          <String, Object?>{...good, 'targetUnix': '9000'},
          <String, Object?>{...good, 'fireAtUnix': 9001},
          <String, Object?>{...good, 'messageId': ''},
          <String, Object?>{...good, 'guildId': 5},
          good,
          <String, Object?>{...good, 'channelLabel': 'again'},
        ],
      });
      expect(read, <PlayReminder>[testReminder(targetUnix: 9000)]);
    });

    test('garbage and unknown versions read as empty', () {
      for (final Map<String, Object?> json in <Map<String, Object?>>[
        <String, Object?>{},
        <String, Object?>{'v': 1},
        <String, Object?>{'v': 1, 'items': 'x'},
        <String, Object?>{
          'v': 2,
          'items': <Object?>[good],
        },
      ]) {
        expect(decodePlayReminders(json), isEmpty);
      }
    });

    test('a long label is cut without splitting an emoji', () {
      final PlayReminder reminder = testReminder(
        targetUnix: 9000,
        channelLabel: '${'x' * (kPlayReminderLabelMax - 1)}\u{1F3AE}',
      );
      expect(reminder.channelLabel, 'x' * (kPlayReminderLabelMax - 1));
    });
  });

  test('adds in order of firing, once each, up to the limit', () async {
    final ProviderContainer container = await _start(database);
    final PlayRemindersNotifier store = _store(container);
    PlayReminder at(int target) =>
        testReminder(targetUnix: target, messageId: 'm$target');
    expect(store.add(at(9000), userId: 'a'), AddReminderResult.added);
    expect(store.add(at(8000), userId: 'a'), AddReminderResult.added);
    expect(store.add(at(9000), userId: 'a'), AddReminderResult.duplicate);
    expect(_messages(container), <String>['m8000', 'm9000']);
    for (int i = 2; i < kPlayRemindersMax; i++) {
      expect(store.add(at(10000 + i), userId: 'a'), AddReminderResult.added);
    }
    expect(store.add(at(99999), userId: 'a'), AddReminderResult.full);
    expect(
      store.remove(<String>{playReminderId('m8000', 8000)}, userId: 'a'),
      ChangeRemindersResult.changed,
    );
    expect(store.add(at(99999), userId: 'a'), AddReminderResult.added);
    expect(store.removeAll(userId: 'a'), ChangeRemindersResult.changed);
    expect(store.removeAll(userId: 'a'), ChangeRemindersResult.notFound);
  });

  test('survives a restart', () async {
    final ProviderContainer first = await _start(database);
    final PlayReminder reminder = testReminder(targetUnix: 9000);
    _store(first)
      ..add(reminder, userId: 'a')
      ..markNotified(<String>{reminder.id}, userId: 'a');
    await _store(first).flush();
    first.dispose();

    final ProviderContainer second = await _start(database);
    expect(second.read(playRemindersProvider), <PlayReminder>[
      reminder.asNotified(),
    ]);
  });

  test(
    'each account has its own; a late change for another is refused',
    () async {
      final ProviderContainer container = await _start(database);
      void signIn(String? id) => _user(container).set(id);
      final PlayReminder mine = testReminder(targetUnix: 9000);
      _store(container).add(mine, userId: 'a');

      signIn('b');
      expect(_messages(container), isEmpty);
      expect(
        _store(container).add(mine, userId: 'a'),
        AddReminderResult.accountChanged,
      );
      expect(
        _store(container).remove(<String>{mine.id}, userId: 'a'),
        ChangeRemindersResult.accountChanged,
      );
      _store(
        container,
      ).add(testReminder(targetUnix: 9000, messageId: 'other'), userId: 'b');

      signIn('a');
      expect(_messages(container), <String>['m1']);

      signIn(null);
      expect(_messages(container), isEmpty);
      expect(
        _store(container).add(mine, userId: null),
        AddReminderResult.accountChanged,
      );
      signIn('b');
      expect(_messages(container), <String>['other']);
    },
  );
}
