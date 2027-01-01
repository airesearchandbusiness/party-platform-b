import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/app_lock/app_lock_store.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';

import '../../helpers/test_account_user_id.dart';
import '../support/voice_session_harness.dart';

/// Signs out at once; what the server answered is never seen here, as in
/// the real repository.
class _Repository implements AuthRepository {
  void Function()? onLogout;

  @override
  Future<void> logout(String userId) async => onLogout?.call();

  @override
  Future<List<StoredAccount>> getStoredAccounts() async =>
      const <StoredAccount>[];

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

/// A call whose leave never finishes, like a connect that hangs.
class _StuckVoiceSession extends VoiceSession {
  @override
  Future<void> leaveVoice({bool endCall = true}) => Completer<void>().future;
}

VoiceSessionHarness _call(
  _Repository repository, {
  List<Override> overrides = const <Override>[],
}) => VoiceSessionHarness.create(
  overrides: <Override>[
    authRepositoryProvider.overrideWithValue(repository),
    appLockSecretStoreProvider.overrideWithValue(_NoSecrets()),
    ...overrides,
  ],
)..seedConnected();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('signing out leaves the call before the session is ended', () async {
    final _Repository repository = _Repository();
    final VoiceSessionHarness harness = _call(repository);
    bool? inVoiceAtLogout;
    repository.onLogout = () => inVoiceAtLogout = harness.state.isInVoice;

    await harness.container
        .read(accountManagerProvider.notifier)
        .signOut(kTestAccountUserId);

    expect(inVoiceAtLogout, isFalse);
    expect(harness.state.isInVoice, isFalse);
    expect(
      harness.gateway.voiceStateUpdates.single.update.connectionId,
      'harness-connection',
    );
  });

  test('an expired session leaves the call', () async {
    final VoiceSessionHarness harness = _call(_Repository());

    await harness.container
        .read(accountManagerProvider.notifier)
        .expireCurrentSession();

    expect(harness.state.isInVoice, isFalse);
  });

  test('signing out another account stays in the call', () async {
    final VoiceSessionHarness harness = _call(_Repository());

    await harness.container
        .read(accountManagerProvider.notifier)
        .signOut('another-account');

    expect(harness.state.isInVoice, isTrue);
  });

  test('a call that cannot be left does not hold up signing out', () async {
    final VoiceSessionHarness harness = _call(
      _Repository(),
      overrides: <Override>[
        voiceSessionProvider.overrideWith(_StuckVoiceSession.new),
      ],
    );
    harness.container
        .read(authStateProvider.notifier)
        .setAuthenticated(value: true);

    await harness.container
        .read(accountManagerProvider.notifier)
        .signOut(kTestAccountUserId);

    expect(harness.container.read(authStateProvider), isFalse);
  }, timeout: const Timeout(Duration(seconds: 20)));

  for (final String? guildId in <String?>['harness-guild', null]) {
    test('a ${guildId == null ? 'direct' : 'community'} call can be left '
        'once the session is gone', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(false),
          gatewayConnectionProvider.overrideWith(
            (Ref _) => throw StateError('no auth token'),
          ),
        ],
      )..seedConnected(guildId: guildId);

      await harness.session.leaveVoice(endCall: false);

      expect(harness.state.isInVoice, isFalse);
      expect(harness.state.liveKitRoom, isNull);
    });
  }
}
