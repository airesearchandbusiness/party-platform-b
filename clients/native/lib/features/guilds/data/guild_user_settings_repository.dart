import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_user_settings_repository.g.dart';

const Duration kGuildUserSettingsPatchDebounce = Duration(seconds: 3);
const Duration kGuildUserSettingsPatchRetryBaseDelay = Duration(seconds: 2);
const Duration _kPatchRetryMaxDelay = Duration(seconds: 60);

@Riverpod(keepAlive: true)
GuildUserSettingsRepository guildUserSettingsRepository(Ref ref) {
  final GuildUserSettingsRepository repository = GuildUserSettingsRepository(
    ref,
  );
  ref
    ..listen<bool>(appUiForegroundProvider, (bool? previous, bool next) {
      if ((previous ?? false) && !next) {
        unawaited(repository.flushPendingPatches());
      }
    })
    ..listen<bool>(gatewayReadyProvider, (bool? previous, bool next) {
      if ((previous ?? false) && !next) {
        unawaited(repository.flushPendingPatches());
      }
    })
    ..onDispose(repository.dispose);
  return repository;
}

class GuildUserSettingsPersistenceOptions {
  const GuildUserSettingsPersistenceOptions({this.persistImmediately = false});

  final bool persistImmediately;
}

class GuildUserSettingsRepository {
  GuildUserSettingsRepository(
    this._ref, {
    this._patchDebounce = kGuildUserSettingsPatchDebounce,
    this._patchRetryBaseDelay = kGuildUserSettingsPatchRetryBaseDelay,
  }) {
    _ref.listen<String?>(fluxerAuthTokenProvider, (
      String? previous,
      String? next,
    ) {
      if (previous != next) {
        _cancelPatchRetries();
      }
    });
  }

  final Ref _ref;
  final Duration _patchDebounce;
  final Duration _patchRetryBaseDelay;
  final Map<String, int> _patchRetryAttempts = <String, int>{};
  final Random _random = Random();
  final Map<String, Future<void>> _guildWriteChains = <String, Future<void>>{};
  final Map<String, Timer> _patchTimers = <String, Timer>{};

  Future<T> _runSerialized<T>(String guildId, Future<T> Function() action) {
    final Completer<T> result = Completer<T>();
    final Future<void> previous =
        _guildWriteChains[guildId] ?? Future<void>.value();
    _guildWriteChains[guildId] = previous.then((void _) async {
      try {
        result.complete(await action());
      } on Object catch (error, stackTrace) {
        result.completeError(error, stackTrace);
      }
    });
    return result.future;
  }

  void dispose() {
    for (final Timer timer in _patchTimers.values) {
      timer.cancel();
    }
    _patchTimers.clear();
  }

  void _cancelPatchRetries() {
    for (final String guildId in _patchRetryAttempts.keys) {
      _cancelPatchTimer(guildId);
    }
    _patchRetryAttempts.clear();
  }

  Future<void> flushPendingPatches({String? guildId}) async {
    if (guildId != null) {
      _patchTimers[guildId]?.cancel();
      _patchTimers.remove(guildId);
      await _runSerialized<void>(guildId, () async {
        final Map<String, ChannelOverrides> overrides =
            await _loadChannelOverridesFromCache(guildId);
        await _syncChannelOverridesToServer(
          guildId: guildId,
          channelOverrides: overrides,
        );
      });
      return;
    }
    final List<String> guildIds = _patchTimers.keys.toList();
    for (final String id in guildIds) {
      await flushPendingPatches(guildId: id);
    }
  }

  Future<void> toggleCategoryCollapsed({
    required String guildId,
    required String categoryId,
    GuildUserSettingsPersistenceOptions options =
        const GuildUserSettingsPersistenceOptions(),
  }) async {
    try {
      final Map<String, ChannelOverrides> overrides =
          await _loadChannelOverridesFromCache(guildId);
      final ChannelOverrides? previous = overrides[categoryId];
      await updateChannelOverride(
        guildId: guildId,
        channelId: categoryId,
        collapsed: !(previous?.collapsed ?? false),
        options: options,
      );
    } on Object catch (error, stackTrace) {
      talker.error(
        '[GuildUserSettingsRepository] Failed to toggle category collapsed',
        error,
        stackTrace,
      );
    }
  }

  Future<void> toggleAllCategoriesCollapsed({
    required String guildId,
    required List<String> categoryIds,
    GuildUserSettingsPersistenceOptions options =
        const GuildUserSettingsPersistenceOptions(),
  }) async {
    try {
      final Map<String, ChannelOverrides> overrides =
          await _loadChannelOverridesFromCache(guildId);
      final List<String> uniqueCategoryIds = categoryIds.toSet().toList();
      if (uniqueCategoryIds.isEmpty) {
        return;
      }
      final bool allCollapsed = uniqueCategoryIds.every(
        (String categoryId) => overrides[categoryId]?.collapsed ?? false,
      );
      final bool newCollapsed = !allCollapsed;
      for (final String categoryId in uniqueCategoryIds) {
        final ChannelOverrides? previous = overrides[categoryId];
        overrides[categoryId] = _mergeChannelOverride(
          previous: previous,
          collapsed: newCollapsed,
        );
      }
      await _persistChannelOverridesLocally(
        guildId: guildId,
        channelOverrides: overrides,
      );
      if (options.persistImmediately) {
        _cancelPatchTimer(guildId);
        await _syncChannelOverridesToServer(
          guildId: guildId,
          channelOverrides: overrides,
          rethrowOnFailure: true,
        );
        return;
      }
      _scheduleChannelOverridesPatch(guildId);
    } on Object catch (error, stackTrace) {
      talker.error(
        '[GuildUserSettingsRepository] Failed to toggle all categories collapsed',
        error,
        stackTrace,
      );
    }
  }

  Future<void> updateChannelOverride({
    required String guildId,
    required String channelId,
    bool? muted,
    int? durationSeconds,
    UserNotificationSettings? messageNotifications,
    bool? collapsed,
    int? flags,
    GuildUserSettingsPersistenceOptions options =
        const GuildUserSettingsPersistenceOptions(),
  }) {
    return updateChannelOverrides(
      guildId: guildId,
      channelIds: <String>[channelId],
      muted: muted,
      durationSeconds: durationSeconds,
      messageNotifications: messageNotifications,
      collapsed: collapsed,
      flags: flags,
      options: options,
    );
  }

  Future<void> updateChannelOverrides({
    required String guildId,
    required Iterable<String> channelIds,
    bool? muted,
    int? durationSeconds,
    UserNotificationSettings? messageNotifications,
    bool? collapsed,
    int? flags,
    GuildUserSettingsPersistenceOptions options =
        const GuildUserSettingsPersistenceOptions(),
  }) {
    if (channelIds.isEmpty) {
      return Future<void>.value();
    }
    return _runSerialized<void>(guildId, () async {
      try {
        final Map<String, ChannelOverrides> overrides =
            await _loadChannelOverridesFromCache(guildId);
        for (final String channelId in channelIds) {
          overrides[channelId] = _mergeChannelOverride(
            previous: overrides[channelId],
            muted: muted,
            durationSeconds: durationSeconds,
            messageNotifications: messageNotifications,
            collapsed: collapsed,
            flags: flags,
          );
        }
        await _persistChannelOverridesLocally(
          guildId: guildId,
          channelOverrides: overrides,
        );
        if (options.persistImmediately) {
          _cancelPatchTimer(guildId);
          await _syncChannelOverridesToServer(
            guildId: guildId,
            channelOverrides: overrides,
            rethrowOnFailure: true,
          );
          return;
        }
        _scheduleChannelOverridesPatch(guildId);
      } on Object catch (error, stackTrace) {
        talker.error(
          '[GuildUserSettingsRepository] Failed to update channel override',
          error,
          stackTrace,
        );
        rethrow;
      }
    });
  }

  Future<void> removeChannelOverride({
    required String guildId,
    required String channelId,
    GuildUserSettingsPersistenceOptions options =
        const GuildUserSettingsPersistenceOptions(),
  }) {
    return _runSerialized<void>(guildId, () async {
      final Map<String, ChannelOverrides> overrides =
          await _loadChannelOverridesFromCache(guildId);
      overrides.remove(channelId);
      await _persistChannelOverridesLocally(
        guildId: guildId,
        channelOverrides: overrides,
      );
      if (options.persistImmediately) {
        _cancelPatchTimer(guildId);
        await _syncChannelOverridesToServer(
          guildId: guildId,
          channelOverrides: overrides,
          rethrowOnFailure: true,
        );
        return;
      }
      _scheduleChannelOverridesPatch(guildId);
    });
  }

  void _cancelPatchTimer(String guildId) {
    _patchTimers[guildId]?.cancel();
    _patchTimers.remove(guildId);
  }

  void _scheduleChannelOverridesPatch(String guildId, {Duration? delay}) {
    _patchTimers[guildId]?.cancel();
    _patchTimers[guildId] = Timer(delay ?? _patchDebounce, () {
      _patchTimers.remove(guildId);
      unawaited(
        _runSerialized<void>(guildId, () async {
          try {
            final Map<String, ChannelOverrides> overrides =
                await _loadChannelOverridesFromCache(guildId);
            await _syncChannelOverridesToServer(
              guildId: guildId,
              channelOverrides: overrides,
            );
          } on Object catch (error, stackTrace) {
            talker.error(
              '[GuildUserSettingsRepository] Failed to sync channel overrides',
              error,
              stackTrace,
            );
          }
        }),
      );
    });
  }

  Future<Map<String, ChannelOverrides>> _loadChannelOverridesFromCache(
    String guildId,
  ) async {
    final UserGuildSettingsResponse? settings = await _readLocalSettings(
      guildId,
    );
    return Map<String, ChannelOverrides>.from(
      settings?.channelOverrides ?? const {},
    );
  }

  /// The stored settings, null without any. A negative version means the
  /// server never confirmed them, so what is missing there is not known.
  Future<UserGuildSettingsResponse?> _readLocalSettings(String guildId) async {
    final FluxerDatabase db = _ref.read(fluxerDatabaseProvider);
    final existing = await db.userGuildSettingsDao.getByGuildId(guildId);
    if (existing == null) {
      return null;
    }
    final UserGuildSettingsResponse defaults = _defaultUserGuildSettings(
      guildId,
    );
    try {
      return UserGuildSettingsResponse.fromJson(<String, dynamic>{
        ...jsonDecode(jsonEncode(defaults)) as Map<String, dynamic>,
        ...jsonDecode(existing.data) as Map<String, dynamic>,
      });
    } on Object {
      return defaults;
    }
  }

  Future<void> _persistChannelOverridesLocally({
    required String guildId,
    required Map<String, ChannelOverrides> channelOverrides,
  }) async {
    final FluxerDatabase db = _ref.read(fluxerDatabaseProvider);
    final existing = await db.userGuildSettingsDao.getByGuildId(guildId);
    final Map<String, dynamic> data = existing == null
        ? _defaultUserGuildSettings(guildId).toJson()
        : jsonDecode(existing.data) as Map<String, dynamic>;
    data['channel_overrides'] = channelOverrides.isEmpty
        ? null
        : channelOverrides.map(
            (String key, ChannelOverrides value) =>
                MapEntry<String, dynamic>(key, value.toJson()),
          );
    await db.userGuildSettingsDao.upsert(
      UserGuildSettingsTableCompanion(
        guildId: Value(guildId),
        data: Value(jsonEncode(data)),
      ),
    );
  }

  Future<void> _syncChannelOverridesToServer({
    required String guildId,
    required Map<String, ChannelOverrides> channelOverrides,
    bool rethrowOnFailure = false,
  }) async {
    final String? sessionToken = _ref.read(fluxerAuthTokenProvider);
    try {
      final FluxerClient client = _ref.read(fluxerClientProvider);
      final FluxerDatabase db = _ref.read(fluxerDatabaseProvider);
      final UserGuildSettingsResponse? local = await _readLocalSettings(
        guildId,
      );
      if (local == null) {
        _patchRetryAttempts.remove(guildId);
        return;
      }
      Map<String, ChannelOverrides> overrides = channelOverrides;
      if (local.version < 0) {
        // The overrides are sent whole, so sending only the ones known here
        // would erase the rest. An empty update returns what is stored.
        final UserGuildSettingsResponse stored = await _patchSettings(
          client,
          guildId,
          UserGuildSettingsUpdateRequest(),
        );
        if (!_ref.mounted ||
            _ref.read(fluxerAuthTokenProvider) != sessionToken ||
            await _readLocalSettings(guildId) == null) {
          _patchRetryAttempts.remove(guildId);
          return;
        }
        overrides = _mergeUnconfirmedOverrides(
          stored: stored.channelOverrides ?? const <String, ChannelOverrides>{},
          local: channelOverrides,
        );
        await db.userGuildSettingsDao.upsert(
          UserGuildSettingsTableCompanion(
            guildId: Value(guildId),
            data: Value(
              jsonEncode(<String, dynamic>{
                ...stored.toJson(),
                'channel_overrides': <String, dynamic>{
                  for (final MapEntry<String, ChannelOverrides> entry
                      in overrides.entries)
                    entry.key: entry.value.toJson(),
                },
              }),
            ),
          ),
        );
      }
      final UserGuildSettingsResponse response = await _patchSettings(
        client,
        guildId,
        UserGuildSettingsUpdateRequest(
          channelOverrides: JsonNullable.of(
            overrides.isEmpty ? null : overrides,
          ),
        ),
      );
      await db.userGuildSettingsDao.upsert(
        UserGuildSettingsTableCompanion(
          guildId: Value(_storageGuildId(response.guildId, guildId)),
          data: Value(jsonEncode(response.toJson())),
        ),
      );
      _patchRetryAttempts.remove(guildId);
    } on Object catch (error, stackTrace) {
      final bool transient = isTransientNetworkError(error);
      if (transient) {
        talker.warning(
          '[GuildUserSettingsRepository] Channel overrides sync failed, '
          'will retry: $error',
        );
      } else {
        talker.error(
          '[GuildUserSettingsRepository] Failed to sync channel overrides to server',
          error,
          stackTrace,
        );
      }
      if (rethrowOnFailure) {
        rethrow;
      }
      if (transient &&
          _ref.mounted &&
          _ref.read(fluxerAuthTokenProvider) == sessionToken) {
        _scheduleChannelOverridesPatchRetry(guildId);
      }
    }
  }

  Future<UserGuildSettingsResponse> _patchSettings(
    FluxerClient client,
    String guildId,
    UserGuildSettingsUpdateRequest body,
  ) => guildId == '@me'
      ? client.users.updateDmNotificationSettings(body: body)
      : client.users.updateGuildSettingsForUser(guildId: guildId, body: body);

  void _scheduleChannelOverridesPatchRetry(String guildId) {
    final int attempt = (_patchRetryAttempts[guildId] ?? 0) + 1;
    _patchRetryAttempts[guildId] = attempt;
    _scheduleChannelOverridesPatch(
      guildId,
      delay: jitteredBackoff(
        attempt: attempt,
        base: _patchRetryBaseDelay,
        cap: _kPatchRetryMaxDelay,
        random: _random,
      ),
    );
  }

  String _storageGuildId(String? responseGuildId, String requestGuildId) {
    if (requestGuildId == '@me') {
      return '@me';
    }
    return responseGuildId ?? requestGuildId;
  }

  UserGuildSettingsResponse _defaultUserGuildSettings(String guildId) {
    return UserGuildSettingsResponse(
      guildId: guildId == '@me' ? null : guildId,
      messageNotifications: guildId == '@me'
          ? UserNotificationSettings.allMessages
          : UserNotificationSettings.inherit,
      muted: false,
      muteConfig: null,
      mobilePush: true,
      suppressEveryone: false,
      suppressRoles: false,
      hideMutedChannels: false,
      channelOverrides: null,
      version: -1,
    );
  }
}

/// [stored] with the changes made in [local] before it was known. A default
/// value in [local] is not a change.
Map<String, ChannelOverrides> _mergeUnconfirmedOverrides({
  required Map<String, ChannelOverrides> stored,
  required Map<String, ChannelOverrides> local,
}) => <String, ChannelOverrides>{
  ...stored,
  for (final MapEntry<String, ChannelOverrides> entry in local.entries)
    entry.key: switch (stored[entry.key]) {
      null => entry.value,
      final ChannelOverrides known => ChannelOverrides(
        collapsed: entry.value.collapsed || known.collapsed,
        messageNotifications:
            entry.value.messageNotifications ==
                UserNotificationSettingsInput.inherit
            ? known.messageNotifications
            : entry.value.messageNotifications,
        muted: entry.value.muted || known.muted,
        muteConfig: entry.value.muted
            ? entry.value.muteConfig
            : known.muteConfig,
        unreadBadges: entry.value.unreadBadges ?? known.unreadBadges,
        flags: entry.value.flags ?? known.flags,
      ),
    },
};

ChannelOverrides _mergeChannelOverride({
  required ChannelOverrides? previous,
  bool? muted,
  int? durationSeconds,
  UserNotificationSettings? messageNotifications,
  bool? collapsed,
  int? flags,
}) {
  final bool? resolvedMuted = muted ?? previous?.muted;
  final bool isExplicitUnmute = muted == false;
  final bool isExplicitMute = muted ?? false;
  final ChannelOverridesMuteConfig? muteConfig = isExplicitUnmute
      ? null
      : isExplicitMute
      ? ChannelOverridesMuteConfig(
          endTime: durationSeconds == null
              ? null
              : DateTime.now()
                    .add(Duration(seconds: durationSeconds))
                    .toUtc()
                    .toIso8601String(),
          selectedTimeWindow: durationSeconds ?? -1,
        )
      : previous?.muteConfig;
  return ChannelOverrides(
    collapsed: collapsed ?? previous?.collapsed ?? false,
    messageNotifications: messageNotifications == null
        ? previous?.messageNotifications ??
              UserNotificationSettingsInput.inherit
        : UserNotificationSettingsInput.fromJson(
            messageNotifications.json ?? 0,
          ),
    muted: resolvedMuted ?? false,
    muteConfig: muteConfig,
    unreadBadges: previous?.unreadBadges,
    flags: flags ?? previous?.flags,
  );
}
