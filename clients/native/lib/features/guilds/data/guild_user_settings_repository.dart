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
        _pendingChanges.clear();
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

  /// By community and channel, what the player changed and the server has not
  /// accepted yet. The stored row can be replaced meanwhile: the server sends
  /// its settings after every update and on every new connection.
  final Map<String, Map<String, _OverrideChange>> _pendingChanges =
      <String, Map<String, _OverrideChange>>{};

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
    _pendingChanges.clear();
  }

  void _addPendingChange(
    String guildId,
    String channelId,
    _OverrideChange change,
  ) {
    final Map<String, _OverrideChange> changes = _pendingChanges.putIfAbsent(
      guildId,
      () => <String, _OverrideChange>{},
    );
    changes[channelId] = changes[channelId]?.followedBy(change) ?? change;
  }

  /// Drops [settled] and keeps what the player changed since.
  void _removePendingChanges(
    String guildId,
    Map<String, _OverrideChange> settled,
  ) {
    final Map<String, _OverrideChange>? changes = _pendingChanges[guildId]
      ?..removeWhere(
        (String channelId, _OverrideChange change) =>
            identical(settled[channelId], change),
      );
    if (changes?.isEmpty ?? false) {
      _pendingChanges.remove(guildId);
    }
  }

  Map<String, ChannelOverrides> _withPendingChanges(
    String guildId,
    Map<String, ChannelOverrides>? overrides,
  ) {
    final Map<String, ChannelOverrides> result = <String, ChannelOverrides>{
      ...?overrides,
    };
    _pendingChanges[guildId]?.forEach((
      String channelId,
      _OverrideChange change,
    ) {
      final ChannelOverrides? changed = change.applyTo(result[channelId]);
      if (changed == null) {
        result.remove(channelId);
      } else {
        result[channelId] = changed;
      }
    });
    return result;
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
      await _runSerialized<void>(
        guildId,
        () => _syncChannelOverridesToServer(guildId: guildId),
      );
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
      final String? sessionToken = _ref.read(fluxerAuthTokenProvider);
      final Map<String, ChannelOverrides> overrides =
          await _loadChannelOverrides(guildId);
      if (_ref.read(fluxerAuthTokenProvider) != sessionToken) {
        return;
      }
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
      final List<String> uniqueCategoryIds = categoryIds.toSet().toList();
      if (uniqueCategoryIds.isEmpty) {
        return;
      }
      final String? sessionToken = _ref.read(fluxerAuthTokenProvider);
      final Map<String, ChannelOverrides> overrides =
          await _loadChannelOverrides(guildId);
      if (_ref.read(fluxerAuthTokenProvider) != sessionToken) {
        return;
      }
      final bool allCollapsed = uniqueCategoryIds.every(
        (String categoryId) => overrides[categoryId]?.collapsed ?? false,
      );
      await updateChannelOverrides(
        guildId: guildId,
        channelIds: uniqueCategoryIds,
        collapsed: !allCollapsed,
        options: options,
      );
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
    final _OverrideChange change = _OverrideChange(
      muted: muted,
      muteConfig: muted ?? false ? _muteConfigFor(durationSeconds) : null,
      messageNotifications: messageNotifications == null
          ? null
          : UserNotificationSettingsInput.fromJson(
              messageNotifications.json ?? 0,
            ),
      collapsed: collapsed,
      flags: flags,
    );
    final String? sessionToken = _ref.read(fluxerAuthTokenProvider);
    for (final String channelId in channelIds) {
      _addPendingChange(guildId, channelId, change);
    }
    return _runSerialized<void>(guildId, () async {
      try {
        await _storePendingChanges(
          guildId,
          options,
          sessionToken: sessionToken,
        );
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
    final String? sessionToken = _ref.read(fluxerAuthTokenProvider);
    _addPendingChange(guildId, channelId, const _OverrideChange.removed());
    return _runSerialized<void>(
      guildId,
      () => _storePendingChanges(guildId, options, sessionToken: sessionToken),
    );
  }

  Future<void> _storePendingChanges(
    String guildId,
    GuildUserSettingsPersistenceOptions options, {
    required String? sessionToken,
  }) async {
    if (_ref.read(fluxerAuthTokenProvider) != sessionToken) {
      return;
    }
    await _persistChannelOverridesLocally(
      guildId: guildId,
      channelOverrides: await _loadChannelOverrides(guildId),
    );
    if (options.persistImmediately) {
      _cancelPatchTimer(guildId);
      await _syncChannelOverridesToServer(
        guildId: guildId,
        rethrowOnFailure: true,
      );
      return;
    }
    _scheduleChannelOverridesPatch(guildId);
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
            await _syncChannelOverridesToServer(guildId: guildId);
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

  /// The overrides as the player sees them, with what is still to be sent.
  Future<Map<String, ChannelOverrides>> _loadChannelOverrides(
    String guildId,
  ) async => _withPendingChanges(
    guildId,
    (await _readLocalSettings(guildId))?.channelOverrides,
  );

  /// What to send the overrides of, null once the community is gone. A new
  /// connection drops the row of a community without stored settings, which
  /// must not lose a change that waits.
  Future<UserGuildSettingsResponse?> _readSettingsToSync(String guildId) async {
    final UserGuildSettingsResponse? local = await _readLocalSettings(guildId);
    if (local != null || _pendingChanges[guildId] == null) {
      return local;
    }
    final bool isKnown =
        guildId == '@me' ||
        await _ref
                .read(fluxerDatabaseProvider)
                .guildDao
                .getServerById(guildId) !=
            null;
    return isKnown ? _defaultUserGuildSettings(guildId) : null;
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
    bool rethrowOnFailure = false,
  }) async {
    final String? sessionToken = _ref.read(fluxerAuthTokenProvider);
    bool isSameSession() =>
        _ref.mounted && _ref.read(fluxerAuthTokenProvider) == sessionToken;
    Map<String, _OverrideChange> sent = <String, _OverrideChange>{
      ...?_pendingChanges[guildId],
    };
    try {
      final FluxerClient client = _ref.read(fluxerClientProvider);
      final FluxerDatabase db = _ref.read(fluxerDatabaseProvider);
      final UserGuildSettingsResponse? local = await _readSettingsToSync(
        guildId,
      );
      if (!isSameSession()) {
        return;
      }
      if (local == null) {
        _patchRetryAttempts.remove(guildId);
        _pendingChanges.remove(guildId);
        return;
      }
      sent = <String, _OverrideChange>{...?_pendingChanges[guildId]};
      Map<String, ChannelOverrides> overrides = _withPendingChanges(
        guildId,
        local.channelOverrides,
      );
      if (local.version < 0) {
        // The overrides are sent whole, so sending only the ones known here
        // would erase the rest. An empty update returns what is stored.
        final UserGuildSettingsResponse stored = await _patchSettings(
          client,
          guildId,
          UserGuildSettingsUpdateRequest(),
        );
        if (!isSameSession()) {
          return;
        }
        if (await _readSettingsToSync(guildId) == null) {
          _patchRetryAttempts.remove(guildId);
          _pendingChanges.remove(guildId);
          return;
        }
        sent = <String, _OverrideChange>{...?_pendingChanges[guildId]};
        overrides = _withPendingChanges(
          guildId,
          _mergeUnconfirmedOverrides(
            stored:
                stored.channelOverrides ?? const <String, ChannelOverrides>{},
            local: local.channelOverrides ?? const <String, ChannelOverrides>{},
          ),
        );
        await db.userGuildSettingsDao.upsert(
          UserGuildSettingsTableCompanion(
            guildId: Value(guildId),
            data: Value(_encodeSettings(stored, overrides)),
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
      if (!isSameSession()) {
        return;
      }
      _removePendingChanges(guildId, sent);
      _patchRetryAttempts.remove(guildId);
      await db.userGuildSettingsDao.upsert(
        UserGuildSettingsTableCompanion(
          guildId: Value(_storageGuildId(response.guildId, guildId)),
          data: Value(
            _encodeSettings(
              response,
              _withPendingChanges(guildId, response.channelOverrides),
            ),
          ),
        ),
      );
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
        // Refused, so sending it again would not help.
        _removePendingChanges(guildId, sent);
      }
      if (rethrowOnFailure) {
        rethrow;
      }
      if (transient && isSameSession()) {
        _scheduleChannelOverridesPatchRetry(guildId);
        if (await _readSettingsToSync(guildId) != null && isSameSession()) {
          await _persistChannelOverridesLocally(
            guildId: guildId,
            channelOverrides: await _loadChannelOverrides(guildId),
          );
        }
      }
    }
  }

  String _encodeSettings(
    UserGuildSettingsResponse settings,
    Map<String, ChannelOverrides> overrides,
  ) => jsonEncode(<String, dynamic>{
    ...settings.toJson(),
    'channel_overrides': overrides.isEmpty ? null : overrides,
  });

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

ChannelOverridesMuteConfig _muteConfigFor(int? durationSeconds) =>
    ChannelOverridesMuteConfig(
      endTime: durationSeconds == null
          ? null
          : DateTime.now()
                .add(Duration(seconds: durationSeconds))
                .toUtc()
                .toIso8601String(),
      selectedTimeWindow: durationSeconds ?? -1,
    );

/// What the player changed in the override of one channel. A null field was
/// not changed.
class _OverrideChange {
  const _OverrideChange({
    this.muted,
    this.muteConfig,
    this.messageNotifications,
    this.collapsed,
    this.flags,
    this._reset = false,
  });

  const _OverrideChange.removed() : this(reset: true);

  final bool? muted;

  /// Goes with [muted].
  final ChannelOverridesMuteConfig? muteConfig;
  final UserNotificationSettingsInput? messageNotifications;
  final bool? collapsed;
  final int? flags;

  /// The override was removed before the other changes were made.
  final bool _reset;

  bool get _hasChange =>
      muted != null ||
      messageNotifications != null ||
      collapsed != null ||
      flags != null;

  _OverrideChange followedBy(_OverrideChange next) => next._reset
      ? next
      : _OverrideChange(
          muted: next.muted ?? muted,
          muteConfig: next.muted == null ? muteConfig : next.muteConfig,
          messageNotifications:
              next.messageNotifications ?? messageNotifications,
          collapsed: next.collapsed ?? collapsed,
          flags: next.flags ?? flags,
          reset: _reset,
        );

  /// Null when the channel has no override afterwards.
  ChannelOverrides? applyTo(ChannelOverrides? stored) {
    final ChannelOverrides? previous = _reset ? null : stored;
    if (_reset && !_hasChange) {
      return null;
    }
    return ChannelOverrides(
      collapsed: collapsed ?? previous?.collapsed ?? false,
      messageNotifications:
          messageNotifications ??
          previous?.messageNotifications ??
          UserNotificationSettingsInput.inherit,
      muted: muted ?? previous?.muted ?? false,
      muteConfig: muted == null ? previous?.muteConfig : muteConfig,
      unreadBadges: previous?.unreadBadges,
      flags: flags ?? previous?.flags,
    );
  }
}
