import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/app_lock/app_lock_store.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/open_test_database.dart';

const String _key = 'channel_search_history_v1';

Map<String, Object?> _entry(String? accountId, String text) =>
    <String, Object?>{
      'accountId': ?accountId,
      'contextKey': 'dm:c1',
      'displayText': text,
      'text': text,
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final (String name, Future<void> Function(AccountManager) leave)
      in <(String, Future<void> Function(AccountManager))>[
        ('signing out', (AccountManager m) => m.signOut('user-1')),
        ('removing', (AccountManager m) => m.removeAccount('user-1')),
      ]) {
    test('$name an account deletes its recent searches', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        _key: jsonEncode(<Object?>[
          _entry('user-1', 'private'),
          _entry('user-2', 'other account'),
          _entry(null, 'from an older version'),
        ]),
      });
      final ProviderContainer container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
          appLockSecretStoreProvider.overrideWithValue(_NoSecrets()),
        ],
      );
      addTearDown(container.dispose);

      await leave(container.read(accountManagerProvider.notifier));

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      expect(
        <Object?>[
          for (final Object? e
              in jsonDecode(prefs.getString(_key)!) as List<Object?>)
            (e! as Map<String, Object?>)['displayText'],
        ],
        <String>['other account'],
      );
    });
  }
}

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<List<StoredAccount>> getStoredAccounts() async =>
      const <StoredAccount>[];

  @override
  Future<AuthSession?> getSession(String userId) async => null;

  @override
  Future<void> removeStoredAccount(String userId) async {}

  @override
  Future<void> logout(String userId) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoSecrets implements AppLockSecretStore {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}

  @override
  Future<void> delete(String key) async {}
}
