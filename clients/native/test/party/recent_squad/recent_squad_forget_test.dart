import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/app_lock/app_lock_store.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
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
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import 'support/recent_squad_fakes.dart';

/// Signs out like the real one: the account's session and cached data go,
/// its local settings stay.
class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository(this._database);

  final FluxerDatabase _database;
  final List<String> loggedOut = <String>[];

  @override
  Future<void> logout(String userId) async {
    loggedOut.add(userId);
    await _database.clearUserData(userId);
  }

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

late FluxerDatabase _database;
late FakeClock _clock;
late _FakeAuthRepository _auth;

Future<ProviderContainer> _start({
  List<Override> extra = const <Override>[],
}) async {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(_database),
      fluxerBaseUrlProvider.overrideWithValue('http://127.0.0.1:1'),
      authRepositoryProvider.overrideWithValue(_auth),
      syncedPreferencesStoreProvider.overrideWith(SyncedPreferencesStore.new),
      appLockSecretStoreProvider.overrideWithValue(_NoAppLock()),
      recentSquadClockProvider.overrideWithValue(_clock.call),
      ...extra,
    ],
  );
  addTearDown(container.dispose);
  await container.read(localSettingsStoreProvider).load();
  container.read(currentUserIdProvider.notifier).set(kMe);
  return container;
}

/// Both accounts have a stored list, and the first is in a call.
Future<void> _seedAndCall(ProviderContainer container) async {
  storeEntries(container, <RecentSquadEntry>[entryOf('mine')]);
  storeEntries(container, <RecentSquadEntry>[
    entryOf('theirs'),
  ], userId: 'other');
  await container.read(localSettingsStoreProvider).flush();
  controllerOf(container).observe(rosterOf(<String>['a']));
  _clock.advance(3 * kMinute);
}

Future<void> _expectForgotten(ProviderContainer container) async {
  await settle();
  controllerOf(container).observe(null);
  await container.read(localSettingsStoreProvider).flush();
  expect(storedIds(container), isEmpty);
  expect(await storedIdsAfterRestart(_database), isEmpty);
  expect(await storedIdsAfterRestart(_database, userId: 'other'), <String>[
    'theirs',
  ]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final String? fallback = accountUserIdTestFallback;
    accountUserIdTestFallback = null;
    addTearDown(() => accountUserIdTestFallback = fallback);
    _database = openTestDatabase();
    _clock = FakeClock();
    _auth = _FakeAuthRepository(_database);
  });

  test('signing out deletes it, with the account gone first', () async {
    final ProviderContainer container = await _start();
    container.listen(partyRecentSquadProvider, (_, _) {});
    await _seedAndCall(container);
    // The order signOutCurrentAccount uses.
    container.invalidate(currentUserIdProvider);
    await container
        .read(accountManagerProvider.notifier)
        .signOut(kMe, keepInstance: true);
    expect(_auth.loggedOut, <String>[kMe]);
    await _expectForgotten(container);
  });

  test('signing out deletes it, with the account listener last', () async {
    final ProviderContainer container = await _start();
    await _seedAndCall(container);
    await container
        .read(accountManagerProvider.notifier)
        .signOut(kMe, keepInstance: true);
    container
      ..invalidate(currentUserIdProvider)
      ..listen(partyRecentSquadProvider, (_, _) {});
    await _expectForgotten(container);
  });

  test('signing out without the controller ever built deletes it', () async {
    final ProviderContainer container = await _start();
    storeEntries(container, <RecentSquadEntry>[entryOf('mine')]);
    storeEntries(container, <RecentSquadEntry>[
      entryOf('theirs'),
    ], userId: 'other');
    await container
        .read(accountManagerProvider.notifier)
        .signOut(kMe, keepInstance: true);
    expect(container.read(partyRecentSquadProvider.exists), isFalse);
    container.invalidate(currentUserIdProvider);
    await _expectForgotten(container);
  });

  test('removing a stored account deletes only its list', () async {
    final ProviderContainer container = await _start();
    await _seedAndCall(container);
    controllerOf(container).observe(null);
    await container
        .read(accountManagerProvider.notifier)
        .removeAccount('other');
    await container.read(localSettingsStoreProvider).flush();
    expect(await storedIdsAfterRestart(_database, userId: 'other'), isEmpty);
    expect(await storedIdsAfterRestart(_database, nowMs: _clock.now), <String>[
      'a',
      'mine',
    ]);
  });

  test('a store that throws does not stop the sign-out', () async {
    final ProviderContainer container = await _start(
      extra: <Override>[
        localSettingsStoreProvider.overrideWith(
          (Ref ref) => _ThrowingStore(() => _database),
        ),
      ],
    );
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
    await container
        .read(accountManagerProvider.notifier)
        .signOut(kMe, keepInstance: true);
    expect(container.read(authStateProvider), isFalse);
  });

  test('an expired session keeps the list', () async {
    final ProviderContainer container = await _start();
    await _seedAndCall(container);
    await container
        .read(accountManagerProvider.notifier)
        .expireCurrentSession();
    await container.read(localSettingsStoreProvider).flush();
    expect(await storedIdsAfterRestart(_database), contains('mine'));
  });
}
