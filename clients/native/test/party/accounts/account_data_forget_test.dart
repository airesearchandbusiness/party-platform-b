import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/app_lock/app_lock_store.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/local_settings/local_setting_id.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/party/now_playing/now_playing_record.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_binding.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';

const String _me = 'me';
const String _other = 'other';
const String _pushCue = 'party_push_cue.';
const String _record = 'party_now_playing_record';

/// Every stored thing that belongs to one account, as the settings backup
/// lists it.
final List<String> _accountData = <String>[
  for (final MapEntry<String, PartyBackupExclusion> entry
      in kPartyBackupExclusions.entries)
    if (entry.value == PartyBackupExclusion.accountData) entry.key,
];

/// Those kept as account settings in the database.
final List<String> _rows = <String>[
  for (final String name in _accountData)
    if (name != _pushCue && name != _record) name,
];

LocalSettingId _id(String name, String userId) =>
    (scope: accountLocalSettingScope(userId), key: name);

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository(this._database);

  final FluxerDatabase _database;

  @override
  Future<void> logout(String userId) => _database.clearUserData(userId);

  @override
  Future<List<StoredAccount>> getStoredAccounts() async =>
      const <StoredAccount>[];

  @override
  Future<AuthSession?> getSession(String userId) async => null;

  @override
  Future<void> removeStoredAccount(String userId) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoAppLock implements AppLockSecretStore {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}

  @override
  Future<void> delete(String key) async {}
}

class _ThrowingStore extends LocalSettingsStore {
  _ThrowingStore(super._database);

  @override
  void removeAccount(AccountSettingKey<Object?> key, {required String userId}) {
    throw const FileSystemException('read-only disk');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FluxerDatabase database;

  /// Accounts with a stored push snapshot.
  late Set<String> pushCues;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final String? fallback = accountUserIdTestFallback;
    accountUserIdTestFallback = null;
    addTearDown(() => accountUserIdTestFallback = fallback);
    database = openTestDatabase();
    await database.localSettingsDao.insertMissing(<LocalSettingId, String>{
      for (final String user in <String>[_me, _other])
        for (final String name in _rows) _id(name, user): '{"v":1}',
    });
    pushCues = <String>{_me, _other};
  });

  Future<ProviderContainer> start({
    List<Override> extra = const <Override>[],
  }) async {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(database),
        fluxerBaseUrlProvider.overrideWithValue('http://127.0.0.1:1'),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(database)),
        syncedPreferencesStoreProvider.overrideWith(SyncedPreferencesStore.new),
        appLockSecretStoreProvider.overrideWithValue(_NoAppLock()),
        partyPushCuePlatformProvider.overrideWithValue(true),
        partyPushCueDeleterProvider.overrideWithValue(
          (String userId) async => pushCues.remove(userId),
        ),
        ...extra,
      ],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
    container.read(currentUserIdProvider.notifier).set(_me);
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
    return container;
  }

  AccountManager manager(ProviderContainer c) =>
      c.read(accountManagerProvider.notifier);

  Future<List<String>> namesOf(ProviderContainer c, String userId) async {
    await c.read(localSettingsStoreProvider).flush();
    return <String>[
      for (final LocalSettingId id
          in (await database.localSettingsDao.loadAll()).keys)
        if (id.scope == accountLocalSettingScope(userId)) id.key,
    ];
  }

  NowPlayingRecord recordOf(String userId) => NowPlayingRecord(
    userId: userId,
    ownedText: 'Playing Hades',
    expiresAt: DateTime.utc(2026, 7),
  );

  test('removing an account deletes everything the backup calls account '
      'data, and nothing of another account', () async {
    expect(_accountData, containsAll(<String>[_pushCue, _record]));
    final ProviderContainer c = await start();
    c
        .read(partySettingProvider(kNowPlayingRecord).notifier)
        .set(recordOf(_other));
    await manager(c).removeAccount(_other);

    expect(await namesOf(c, _other), isEmpty);
    expect(pushCues, <String>{_me});
    expect(c.read(partySettingProvider(kNowPlayingRecord)), isNull);
    expect(await namesOf(c, _me), unorderedEquals(_rows));
  });

  test("another account's game record stays", () async {
    final ProviderContainer c = await start();
    c.read(partySettingProvider(kNowPlayingRecord).notifier).set(recordOf(_me));
    await manager(c).removeAccount(_other);
    expect(c.read(partySettingProvider(kNowPlayingRecord))?.userId, _me);
  });

  test('a list that is still open is not written back', () async {
    final ProviderContainer c = await start();
    c
      ..listen(squadWatchListProvider, (_, _) {})
      ..read(squadWatchListProvider.notifier).edit(
        const SquadWatchAddPerson(SquadWatchedPerson(userId: 'f', name: 'Bo')),
      );
    expect(c.read(squadWatchListProvider), isNot(SquadWatchList.empty));
    // An expired session leaves the user id set.
    await manager(c).expireCurrentSession();
    await manager(c).removeAccount(_me);
    expect(c.read(squadWatchListProvider), SquadWatchList.empty);
    expect(await namesOf(c, _me), isEmpty);
  });

  test('signing out keeps the lists the player set up', () async {
    final ProviderContainer c = await start();
    await manager(c).signOut(_me, keepInstance: true);
    expect(
      await namesOf(c, _me),
      unorderedEquals(<String>[
        for (final String name in _rows)
          if (name != 'party_recent_squad' && name != 'party_message_reminders')
            name,
      ]),
    );
  });

  test('a store that throws does not stop the removal', () async {
    final ProviderContainer c = await start(
      extra: <Override>[
        localSettingsStoreProvider.overrideWith(
          (Ref ref) => _ThrowingStore(() => database),
        ),
      ],
    );
    await manager(c).removeAccount(_other);
    expect(pushCues, <String>{_me});
  });
}
