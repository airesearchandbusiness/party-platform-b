import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/app_lock/app_lock_store.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import 'support/binding_harness.dart';
import 'support/message_reminders_support.dart';

/// Signs out like the real one: the account's session and cached data go,
/// its local settings stay.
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

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    useNoFallbackAccount();
    database = openTestDatabase();
  });

  /// The binding runs: signing out must not be a circular dependency.
  Future<BindingHarness> start({LocalSettingsStore? settings}) async {
    final BindingHarness h = await BindingHarness.start(
      database: database,
      overrides: [
        fluxerBaseUrlProvider.overrideWithValue('http://127.0.0.1:1'),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(database)),
        syncedPreferencesStoreProvider.overrideWith(SyncedPreferencesStore.new),
        appLockSecretStoreProvider.overrideWithValue(_NoAppLock()),
        if (settings != null)
          localSettingsStoreProvider.overrideWithValue(settings),
      ],
    );
    store(h.container, <MessageReminder>[reminderOf('7')], userId: kOther);
    await h.set(reminderOf('1', dueAtMs: kNow));
    await h.set(reminderOf('2'));
    expect(h.stageOf('1'), MessageReminderStage.notified);
    return h;
  }

  AccountManager manager(BindingHarness h) =>
      h.container.read(accountManagerProvider.notifier);

  Future<List<String>> afterRestart(String userId) async {
    final ProviderContainer next = newContainer(
      clock: FakeClock(),
      database: database,
      account: null,
    );
    await next.read(localSettingsStoreProvider).load();
    return idsOf(storedIn(next, userId: userId));
  }

  test('signing out deletes the list and takes notifications back', () async {
    final BindingHarness h = await start();
    await manager(h).signOut(kMe, keepInstance: true);
    await settle();
    expect(stateOf(h.container).reminders, isEmpty);
    expect(h.activeTimers, isEmpty);
    expect(h.presenter.cancelled, contains(messageReminderNotificationId('1')));
    signIn(h.container, kMe);
    expect(stateOf(h.container).reminders, isEmpty);
    await h.container.read(localSettingsStoreProvider).flush();
    expect(await afterRestart(kMe), isEmpty);
    expect(await afterRestart(kOther), <String>['7']);
  });

  test('removing another account deletes only its list', () async {
    final BindingHarness h = await start();
    await manager(h).removeAccount(kOther);
    await settle();
    expect(stateOf(h.container).reminders, hasLength(2));
    expect(h.presenter.cancelled, isEmpty);
    await h.container.read(localSettingsStoreProvider).flush();
    expect(await afterRestart(kOther), isEmpty);
    expect(await afterRestart(kMe), <String>['1', '2']);
  });

  test('a store that throws does not stop the sign-out', () async {
    final BindingHarness h = await start(
      settings: _ThrowingStore(() => database),
    );
    await manager(h).signOut(kMe, keepInstance: true);
    expect(h.container.read(authStateProvider), isFalse);
  });

  test('an expired session keeps the list', () async {
    final BindingHarness h = await start();
    await manager(h).expireCurrentSession();
    await settle();
    expect(stateOf(h.container).reminders, isEmpty);
    await h.container.read(localSettingsStoreProvider).flush();
    expect(await afterRestart(kMe), <String>['1', '2']);
  });
}
