import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/api/session_authorization_header.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/providers/app/app_startup_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_reconnect_provider.dart';
import 'package:fluxer_app/core/push/account/lifecycle.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:fluxer_app/features/chat/data/channel_search_history_repository.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/accounts/account_data_forget.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_forget.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_forget.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_manager_provider.g.dart';

const Duration _kPostSwitchStartupTimeout = Duration(seconds: 20);
const Duration _kLeaveVoiceTimeout = Duration(seconds: 5);

class AccountManagerState {
  final List<StoredAccount> accounts;
  final bool isSwitching;
  final bool isSwitchPending;

  const AccountManagerState({
    required this.accounts,
    required this.isSwitching,
    this.isSwitchPending = false,
  });

  AccountManagerState copyWith({
    List<StoredAccount>? accounts,
    bool? isSwitching,
    bool? isSwitchPending,
  }) {
    return AccountManagerState(
      accounts: accounts ?? this.accounts,
      isSwitching: isSwitching ?? this.isSwitching,
      isSwitchPending: isSwitchPending ?? this.isSwitchPending,
    );
  }
}

@Riverpod(keepAlive: true)
class AccountManager extends _$AccountManager {
  Future<void>? _pendingSwitch;
  String? _pendingUserId;
  String? _requestedUserId;

  @override
  AccountManagerState build() {
    return const AccountManagerState(accounts: [], isSwitching: false);
  }

  Future<void> loadAccounts() async {
    final repo = ref.read(authRepositoryProvider);
    final accounts = await repo.getStoredAccounts();
    state = state.copyWith(accounts: accounts);
  }

  Future<void> switchToAccount(
    String userId, {
    bool ignoreIfPending = false,
  }) async {
    if (_pendingSwitch != null && ignoreIfPending) {
      return;
    }
    _requestedUserId = userId;
    for (
      Future<void>? pending = _pendingSwitch;
      pending != null;
      pending = _pendingSwitch
    ) {
      if (_pendingUserId == userId) {
        return await pending;
      }
      try {
        await pending;
      } on Object {
        talker.debug('[AccountManager] Pending switch ended before $userId');
      }
      if (_requestedUserId != userId) {
        throw const AccountSwitchSupersededFailure();
      }
    }
    final Future<void> pending = _switchTo(userId);
    _pendingSwitch = pending;
    _pendingUserId = userId;
    state = state.copyWith(isSwitchPending: true);
    try {
      await pending;
    } finally {
      _pendingSwitch = null;
      _pendingUserId = null;
      state = state.copyWith(isSwitchPending: false);
    }
  }

  Future<void> _switchTo(String userId) async {
    try {
      final db = ref.read(fluxerDatabaseProvider);
      final authRepository = ref.read(authRepositoryProvider);
      final metadata = await db.authSessionDao.getSession(userId);
      final session = await authRepository.getSession(userId);

      if (metadata == null || !metadata.isValid || session == null) {
        throw const AuthFailure('Session is no longer valid.');
      }

      final InstanceConfigSnapshot instanceSnapshot = await authRepository
          .resolveInstanceSnapshotForUser(userId);
      final isValid = await _validateToken(
        session.token,
        baseUrl: instanceSnapshot.apiBaseUrl,
      );
      if (!isValid) {
        await db.authSessionDao.markInvalid(userId);
        await loadAccounts();
        throw const SessionExpiredFailure();
      }

      state = state.copyWith(isSwitching: true);
      await db.authSessionDao.touchSession(userId);
      ref.read(activeInstanceProvider.notifier).applySnapshot(instanceSnapshot);

      await PushAccountLifecycle.leaveActiveAccount(
        ref,
        mode: LeavePushAccountMode.switchAccount,
      );

      ref.invalidate(appStartupProvider);
      await ref
          .read(appStartupProvider.future)
          .timeout(_kPostSwitchStartupTimeout);

      ref.read(gatewayConnectionFailedProvider.notifier).reset();
      state = state.copyWith(isSwitching: false);
    } on SessionExpiredFailure {
      rethrow;
    } on Exception catch (e) {
      talker.error('[AccountManager] Switch failed: $e');
      state = state.copyWith(isSwitching: false);
      rethrow;
    }
  }

  Future<bool> _validateToken(String token, {required String baseUrl}) async {
    try {
      await Dio(
        BaseOptions(
          baseUrl: baseUrl,
          headers: {'Authorization': formatSessionAuthorizationHeader(token)},
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 5),
        ),
      ).get<void>('/users/@me');
      return true;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return false;
      }
      rethrow;
    }
  }

  Future<void> signOut(String userId, {bool keepInstance = false}) async {
    final repo = ref.read(authRepositoryProvider);

    if (userId == ref.read(currentUserIdProvider)) {
      await _leaveVoice();
    }
    await PushAccountLifecycle.leaveActiveAccount(
      ref,
      mode: LeavePushAccountMode.signOut,
    );
    await repo.logout(userId);
    // Party (w10-recent-squad): logout keeps account-scoped local settings.
    await forgetPartyRecentSquad(ref, userId);
    await forgetChannelSearchHistory(userId);
    ref.read(syncedPreferencesStoreProvider).reset();
    ref.read(slowmodeTrackerProvider.notifier).reset();
    // Party (w11-after-match): logout keeps account-scoped local settings.
    await forgetPartyMessageReminders(ref, userId);
    await loadAccounts();

    if (state.accounts.isEmpty) {
      await _turnOffAppLock();
      if (!keepInstance) {
        ref.read(activeInstanceProvider.notifier).resetToOfficialDefault();
      }
      ref.invalidate(instanceSelectorProvider);
    }

    ref.read(fluxerAuthTokenProvider.notifier).setToken(null);
    ref.read(authStateProvider.notifier).setAuthenticated(value: false);
    _dropCalls(userId);
  }

  /// Party: ends the call while the session can still say so. A leave that
  /// hangs goes on in the background and does not hold up signing out.
  Future<void> _leaveVoice() async {
    try {
      if (ref.read(voiceSessionProvider.exists) &&
          ref.read(voiceSessionProvider).isInVoice) {
        await ref
            .read(voiceSessionProvider.notifier)
            .leaveVoice(endCall: false)
            .timeout(_kLeaveVoiceTimeout);
      }
    } on Object catch (e) {
      talker.warning('[AccountManager] Failed to leave voice: $e');
    }
  }

  /// Party: no event ends a call once the session is gone, so it would ring
  /// on, with a notification that cannot join it.
  void _dropCalls(String userId) =>
      ref.read(activeCallsProvider(userId).notifier).clear();

  Future<bool> expireSessionIfInvalid() async {
    final String? token = ref.read(fluxerAuthTokenProvider);
    final String? issuerBaseUrl = ref
        .read(fluxerAuthTokenProvider.notifier)
        .issuerBaseUrl;
    if (token == null || token.isEmpty || issuerBaseUrl == null) {
      return false;
    }
    bool isValid;
    try {
      isValid = await _validateToken(token, baseUrl: issuerBaseUrl);
    } on Exception {
      return false;
    }
    if (isValid) {
      return false;
    }
    await expireCurrentSession();
    return true;
  }

  Future<void> expireCurrentSession() async {
    final String? userId = ref.read(currentUserIdProvider);
    await _leaveVoice();
    if (userId != null && userId.isNotEmpty) {
      await ref.read(fluxerDatabaseProvider).authSessionDao.markInvalid(userId);
    }
    ref.read(syncedPreferencesStoreProvider).reset();
    ref.read(slowmodeTrackerProvider.notifier).reset();
    await loadAccounts();
    ref.read(fluxerAuthTokenProvider.notifier).setToken(null);
    ref.read(authStateProvider.notifier).setAuthenticated(value: false);
    if (userId != null && userId.isNotEmpty) {
      _dropCalls(userId);
    }
  }

  Future<void> removeAccount(String userId) async {
    final authRepository = ref.read(authRepositoryProvider);
    final session = await authRepository.getSession(userId);

    if (session != null) {
      try {
        final InstanceConfigSnapshot instance = await authRepository
            .resolveInstanceSnapshotForUser(userId);
        await Dio(
          BaseOptions(
            baseUrl: instance.apiBaseUrl,
            headers: {
              'Authorization': formatSessionAuthorizationHeader(session.token),
            },
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 5),
          ),
        ).post<void>('/auth/logout');
      } on Object catch (e) {
        talker.warning('[AccountManager] Failed to logout stored account: $e');
      }
    }

    // Party (w11-after-match): so does removing a stored account.
    await forgetPartyMessageReminders(ref, userId);
    await PushAccountLifecycle.forgetStoredAccount(ref, userId);
    await authRepository.removeStoredAccount(userId);
    // Party (w10-recent-squad): so does removing a stored account.
    await forgetPartyRecentSquad(ref, userId);
    await forgetChannelSearchHistory(userId);
    // Party: and everything else Party keeps about it on this device.
    await forgetPartyAccountData(ref, userId);
    await loadAccounts();
    if (state.accounts.isEmpty) {
      await _turnOffAppLock();
    }
  }

  Future<void> _turnOffAppLock() async {
    try {
      await ref.read(appLockControllerProvider.notifier).disable();
    } on Object catch (e) {
      talker.warning('[AccountManager] Failed to turn off app lock: $e');
    }
  }
}
