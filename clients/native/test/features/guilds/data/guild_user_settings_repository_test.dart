import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/providers/guild_collapsed_categories_provider.dart';
import 'package:fluxer_app/features/guilds/data/guild_user_settings_repository.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/open_test_database.dart';

const GuildUserSettingsPersistenceOptions _immediateSync =
    GuildUserSettingsPersistenceOptions(persistImmediately: true);

class _FakeUsersApi implements UsersApi {
  _FakeUsersApi({this.onPatch, this.onRead, this.shouldThrow = false});

  UserGuildSettingsUpdateRequest? lastRequest;
  int patchCount = 0;
  final FutureOr<UserGuildSettingsResponse> Function(
    String guildId,
    UserGuildSettingsUpdateRequest body,
  )?
  onPatch;

  /// Answers an empty PATCH, which changes nothing and returns what is stored.
  final FutureOr<UserGuildSettingsResponse> Function()? onRead;
  int readCount = 0;
  final bool shouldThrow;

  @override
  Future<UserGuildSettingsResponse> updateGuildSettingsForUser({
    required String guildId,
    UserGuildSettingsUpdateRequest? body,
  }) async {
    if (body!.toJson().isEmpty) {
      readCount++;
      return await (onRead?.call() ?? _serverSettings(guildId));
    }
    patchCount++;
    lastRequest = body;
    if (shouldThrow) {
      throw Exception('patch failed');
    }
    if (onPatch != null) {
      return await onPatch!(guildId, body);
    }
    return UserGuildSettingsResponse(
      guildId: guildId,
      messageNotifications: UserNotificationSettings.inherit,
      muted: false,
      muteConfig: null,
      mobilePush: true,
      suppressEveryone: false,
      suppressRoles: false,
      hideMutedChannels: false,
      channelOverrides: body.channelOverrides.value,
      version: 1,
    );
  }

  @override
  Future<UserGuildSettingsResponse> updateDmNotificationSettings({
    UserGuildSettingsUpdateRequest? body,
  }) => updateGuildSettingsForUser(guildId: '@me', body: body);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

UserGuildSettingsResponse _serverSettings(
  String guildId, {
  Map<String, ChannelOverrides>? channelOverrides,
}) => UserGuildSettingsResponse(
  guildId: guildId,
  messageNotifications: UserNotificationSettings.inherit,
  muted: false,
  muteConfig: null,
  mobilePush: true,
  suppressEveryone: false,
  suppressRoles: false,
  hideMutedChannels: false,
  channelOverrides: channelOverrides,
  version: 7,
);

class _FakeClient extends FluxerClient {
  _FakeClient(this._usersApi) : super(Dio());

  final UsersApi _usersApi;

  @override
  UsersApi get users => _usersApi;
}

class _HideMutedByDefaultSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: 'user-1',
    username: 'user',
    displayName: 'user',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
    defaultHideMutedChannels: true,
  );
}

ProviderContainer _createContainer({
  required db.FluxerDatabase database,
  required _FakeUsersApi usersApi,
  Duration patchDebounce = kGuildUserSettingsPatchDebounce,
  Duration patchRetryBaseDelay = kGuildUserSettingsPatchRetryBaseDelay,
}) {
  return ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(database),
      fluxerClientProvider.overrideWithValue(_FakeClient(usersApi)),
      guildUserSettingsRepositoryProvider.overrideWith(
        (Ref ref) => GuildUserSettingsRepository(
          ref,
          patchDebounce: patchDebounce,
          patchRetryBaseDelay: patchRetryBaseDelay,
        ),
      ),
    ],
  );
}

Future<void> _seedGuildSettings({
  required db.FluxerDatabase database,
  required String guildId,
  required Map<String, ChannelOverrides> channelOverrides,
}) {
  return database.userGuildSettingsDao.upsert(
    db.UserGuildSettingsTableCompanion(
      guildId: Value(guildId),
      data: Value(
        jsonEncode(
          UserGuildSettingsResponse(
            guildId: guildId,
            messageNotifications: UserNotificationSettings.inherit,
            muted: false,
            muteConfig: null,
            mobilePush: true,
            suppressEveryone: false,
            suppressRoles: false,
            hideMutedChannels: false,
            channelOverrides: channelOverrides,
            version: 1,
          ).toJson(),
        ),
      ),
    ),
  );
}

void main() {
  group('GuildUserSettingsRepository', () {
    late db.FluxerDatabase database;
    late _FakeUsersApi usersApi;
    late ProviderContainer container;

    setUp(() {
      database = openTestDatabase();
      usersApi = _FakeUsersApi();
      container = _createContainer(database: database, usersApi: usersApi);
    });

    tearDown(() {
      container.dispose();
    });

    test(
      'toggleCategoryCollapsed flips collapsed in drift and PATCH',
      () async {
        const guildId = 'guild-1';
        const categoryId = 'category-1';
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.toggleCategoryCollapsed(
          guildId: guildId,
          categoryId: categoryId,
          options: _immediateSync,
        );

        expect(usersApi.patchCount, 1);
        expect(
          usersApi.lastRequest?.channelOverrides.value?[categoryId]?.collapsed,
          isTrue,
        );

        final row = await database.userGuildSettingsDao.getByGuildId(guildId);
        expect(row, isNotNull);
        final data = jsonDecode(row!.data) as Map<String, dynamic>;
        final overrides = data['channel_overrides'] as Map<String, dynamic>;
        final categoryOverride = overrides[categoryId] as Map<String, dynamic>;
        expect(categoryOverride['collapsed'], isTrue);

        final subscription = container.listen(
          guildCollapsedCategoriesProvider(guildId),
          (_, _) {},
          fireImmediately: true,
        );
        addTearDown(subscription.close);
        await pumpEventQueue();
        expect(subscription.read().requireValue, {categoryId});
      },
    );

    test('toggleCategoryCollapsed collapses then expands', () async {
      const guildId = 'guild-1';
      const categoryId = 'category-1';
      final GuildUserSettingsRepository repo = container.read(
        guildUserSettingsRepositoryProvider,
      );

      await repo.toggleCategoryCollapsed(
        guildId: guildId,
        categoryId: categoryId,
        options: _immediateSync,
      );
      await repo.toggleCategoryCollapsed(
        guildId: guildId,
        categoryId: categoryId,
        options: _immediateSync,
      );

      expect(
        usersApi.lastRequest?.channelOverrides.value?[categoryId]?.collapsed,
        isFalse,
      );

      final subscription = container.listen(
        guildCollapsedCategoriesProvider(guildId),
        (_, _) {},
        fireImmediately: true,
      );
      addTearDown(subscription.close);
      await pumpEventQueue();
      expect(subscription.read().requireValue, isEmpty);
    });

    test(
      'toggleCategoryCollapsed preserves existing muted channel overrides in PATCH',
      () async {
        const guildId = 'guild-1';
        const categoryId = 'category-1';
        const mutedChannelId = 'channel-muted';
        await _seedGuildSettings(
          database: database,
          guildId: guildId,
          channelOverrides: {
            mutedChannelId: const ChannelOverrides(
              collapsed: false,
              messageNotifications: UserNotificationSettingsInput.inherit,
              muted: true,
            ),
          },
        );
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.toggleCategoryCollapsed(
          guildId: guildId,
          categoryId: categoryId,
          options: _immediateSync,
        );

        expect(usersApi.patchCount, 1);
        final overrides = usersApi.lastRequest?.channelOverrides.value;
        expect(overrides, isNotNull);
        expect(overrides!.keys, containsAll([categoryId, mutedChannelId]));
        expect(overrides[mutedChannelId]?.muted, isTrue);
        expect(overrides[categoryId]?.collapsed, isTrue);
      },
    );

    test(
      'toggleAllCategoriesCollapsed collapses all when some are expanded',
      () async {
        const guildId = 'guild-1';
        const categoryA = 'category-a';
        const categoryB = 'category-b';
        const categoryC = 'category-c';
        await _seedGuildSettings(
          database: database,
          guildId: guildId,
          channelOverrides: {
            categoryA: const ChannelOverrides(
              collapsed: false,
              messageNotifications: UserNotificationSettingsInput.inherit,
              muted: false,
            ),
            categoryB: const ChannelOverrides(
              collapsed: true,
              messageNotifications: UserNotificationSettingsInput.inherit,
              muted: false,
            ),
          },
        );
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.toggleAllCategoriesCollapsed(
          guildId: guildId,
          categoryIds: const [categoryA, categoryB, categoryC],
          options: _immediateSync,
        );

        expect(usersApi.patchCount, 1);
        final overrides = usersApi.lastRequest?.channelOverrides.value;
        expect(overrides, isNotNull);
        expect(overrides!.keys, containsAll([categoryA, categoryB, categoryC]));
        expect(overrides[categoryA]?.collapsed, isTrue);
        expect(overrides[categoryB]?.collapsed, isTrue);
        expect(overrides[categoryC]?.collapsed, isTrue);
      },
    );

    test(
      'toggleAllCategoriesCollapsed expands all when all are collapsed',
      () async {
        const guildId = 'guild-1';
        const categoryA = 'category-a';
        const categoryB = 'category-b';
        await _seedGuildSettings(
          database: database,
          guildId: guildId,
          channelOverrides: {
            categoryA: const ChannelOverrides(
              collapsed: true,
              messageNotifications: UserNotificationSettingsInput.inherit,
              muted: false,
            ),
            categoryB: const ChannelOverrides(
              collapsed: true,
              messageNotifications: UserNotificationSettingsInput.inherit,
              muted: false,
            ),
          },
        );
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.toggleAllCategoriesCollapsed(
          guildId: guildId,
          categoryIds: const [categoryA, categoryB],
          options: _immediateSync,
        );

        final overrides = usersApi.lastRequest?.channelOverrides.value;
        expect(overrides, isNotNull);
        expect(overrides![categoryA]?.collapsed, isFalse);
        expect(overrides[categoryB]?.collapsed, isFalse);
      },
    );

    test(
      'updateChannelOverride mute preserves unrelated overrides in PATCH',
      () async {
        const guildId = 'guild-1';
        const categoryId = 'category-1';
        const channelId = 'channel-1';
        await _seedGuildSettings(
          database: database,
          guildId: guildId,
          channelOverrides: {
            categoryId: const ChannelOverrides(
              collapsed: true,
              messageNotifications: UserNotificationSettingsInput.inherit,
              muted: false,
            ),
          },
        );
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelId,
          muted: true,
          options: _immediateSync,
        );

        final overrides = usersApi.lastRequest?.channelOverrides.value;
        expect(overrides!.keys, containsAll([categoryId, channelId]));
        expect(overrides[categoryId]?.collapsed, isTrue);
        expect(overrides[channelId]?.muted, isTrue);
      },
    );

    test(
      'removing the last channel override sends channel_overrides null',
      () async {
        const guildId = 'guild-1';
        const channelId = 'channel-1';
        final Map<String, ChannelOverrides> seeded = {
          channelId: const ChannelOverrides(
            collapsed: false,
            messageNotifications: UserNotificationSettingsInput.inherit,
            muted: true,
          ),
        };
        await _seedGuildSettings(
          database: database,
          guildId: guildId,
          channelOverrides: seeded,
        );
        usersApi = _FakeUsersApi(
          onPatch: (guildId, body) {
            return UserGuildSettingsResponse(
              guildId: guildId,
              messageNotifications: UserNotificationSettings.inherit,
              muted: false,
              muteConfig: null,
              mobilePush: true,
              suppressEveryone: false,
              suppressRoles: false,
              hideMutedChannels: false,
              channelOverrides: body.channelOverrides.isPresent
                  ? body.channelOverrides.value
                  : seeded,
              version: 2,
            );
          },
        );
        container.dispose();
        container = _createContainer(database: database, usersApi: usersApi);
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.removeChannelOverride(
          guildId: guildId,
          channelId: channelId,
          options: _immediateSync,
        );

        final Map<String, Object?> body = usersApi.lastRequest!.toJson();
        expect(body.containsKey('channel_overrides'), isTrue);
        expect(body['channel_overrides'], isNull);
        final row = await database.userGuildSettingsDao.getByGuildId(guildId);
        final stored = UserGuildSettingsResponse.fromJson(
          jsonDecode(row!.data) as Map<String, dynamic>,
        );
        expect(stored.version, 2);
        expect(stored.channelOverrides, isNull);
      },
    );

    test('stores the channel overrides the server returns as is', () async {
      const guildId = 'guild-1';
      const channelId = 'channel-1';
      const hiddenChannelId = 'channel-hidden';
      usersApi = _FakeUsersApi(
        onPatch: (guildId, body) {
          return UserGuildSettingsResponse(
            guildId: guildId,
            messageNotifications: UserNotificationSettings.inherit,
            muted: false,
            muteConfig: null,
            mobilePush: true,
            suppressEveryone: false,
            suppressRoles: false,
            hideMutedChannels: false,
            channelOverrides: {
              hiddenChannelId: const ChannelOverrides(
                collapsed: false,
                messageNotifications: UserNotificationSettingsInput.inherit,
                muted: true,
              ),
            },
            version: 42,
          );
        },
      );
      container.dispose();
      container = _createContainer(database: database, usersApi: usersApi);
      final GuildUserSettingsRepository repo = container.read(
        guildUserSettingsRepositoryProvider,
      );

      await repo.updateChannelOverride(
        guildId: guildId,
        channelId: channelId,
        muted: true,
        options: _immediateSync,
      );

      final row = await database.userGuildSettingsDao.getByGuildId(guildId);
      final stored = UserGuildSettingsResponse.fromJson(
        jsonDecode(row!.data) as Map<String, dynamic>,
      );
      expect(stored.version, 42);
      expect(stored.channelOverrides?.keys, [hiddenChannelId]);
    });

    test(
      'debounced channel override updates coalesce into one PATCH',
      () async {
        const guildId = 'guild-1';
        const channelA = 'channel-a';
        const channelB = 'channel-b';
        const channelC = 'channel-c';
        container.dispose();
        container = _createContainer(
          database: database,
          usersApi: usersApi,
          patchDebounce: const Duration(milliseconds: 50),
        );
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelA,
          muted: true,
        );
        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelB,
          muted: true,
        );
        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelC,
          muted: true,
        );

        expect(usersApi.patchCount, 0);

        final rowBeforeFlush = await database.userGuildSettingsDao.getByGuildId(
          guildId,
        );
        final storedBeforeFlush = UserGuildSettingsResponse.fromJson(
          jsonDecode(rowBeforeFlush!.data) as Map<String, dynamic>,
        );
        expect(
          storedBeforeFlush.channelOverrides?.keys,
          containsAll([channelA, channelB, channelC]),
        );

        await repo.flushPendingPatches(guildId: guildId);

        expect(usersApi.patchCount, 1);
        final lastOverrides = usersApi.lastRequest?.channelOverrides.value;
        expect(
          lastOverrides?.keys,
          containsAll([channelA, channelB, channelC]),
        );
      },
    );

    test('a debounced PATCH that fails transiently is re-sent', () async {
      const guildId = 'guild-1';
      const channelId = 'channel-1';
      var failures = 1;
      usersApi = _FakeUsersApi(
        onPatch: (String guildId, UserGuildSettingsUpdateRequest body) {
          if (failures > 0) {
            failures -= 1;
            throw DioException.connectionError(
              requestOptions: RequestOptions(path: '/users/@me/guilds'),
              reason: 'Connection reset by peer',
            );
          }
          return UserGuildSettingsResponse(
            guildId: guildId,
            messageNotifications: UserNotificationSettings.inherit,
            muted: false,
            muteConfig: null,
            mobilePush: true,
            suppressEveryone: false,
            suppressRoles: false,
            hideMutedChannels: false,
            channelOverrides: body.channelOverrides.value,
            version: 1,
          );
        },
      );
      container.dispose();
      container = _createContainer(
        database: database,
        usersApi: usersApi,
        patchDebounce: const Duration(milliseconds: 10),
        patchRetryBaseDelay: const Duration(milliseconds: 50),
      );
      final GuildUserSettingsRepository repo = container.read(
        guildUserSettingsRepositoryProvider,
      );

      await repo.updateChannelOverride(
        guildId: guildId,
        channelId: channelId,
        muted: true,
      );
      await repo.flushPendingPatches(guildId: guildId);
      expect(usersApi.patchCount, 1);

      for (var i = 0; i < 60 && usersApi.patchCount < 2; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }

      expect(usersApi.patchCount, 2);
      expect(
        usersApi.lastRequest?.channelOverrides.value?[channelId]?.muted,
        isTrue,
      );
    });

    test('a failing PATCH is not re-sent after the session changes', () async {
      usersApi = _FakeUsersApi(
        onPatch: (String guildId, UserGuildSettingsUpdateRequest body) {
          throw DioException.connectionError(
            requestOptions: RequestOptions(path: '/users/@me/guilds'),
            reason: 'Connection reset by peer',
          );
        },
      );
      container.dispose();
      container = _createContainer(
        database: database,
        usersApi: usersApi,
        patchDebounce: const Duration(milliseconds: 10),
        patchRetryBaseDelay: const Duration(milliseconds: 50),
      );
      container.read(fluxerAuthTokenProvider.notifier).setToken('account-a');
      final GuildUserSettingsRepository repo = container.read(
        guildUserSettingsRepositoryProvider,
      );

      await repo.updateChannelOverride(
        guildId: 'guild-1',
        channelId: 'channel-1',
        muted: true,
      );
      await repo.flushPendingPatches(guildId: 'guild-1');
      expect(usersApi.patchCount, 1);

      container.read(fluxerAuthTokenProvider.notifier).setToken('account-b');
      await Future<void>.delayed(const Duration(milliseconds: 400));

      expect(usersApi.patchCount, 1);
    });

    test('a PATCH that fails after the session changed is dropped', () async {
      late final ProviderContainer sessionContainer;
      usersApi = _FakeUsersApi(
        onPatch: (String guildId, UserGuildSettingsUpdateRequest body) {
          sessionContainer
              .read(fluxerAuthTokenProvider.notifier)
              .setToken('account-b');
          throw DioException.connectionError(
            requestOptions: RequestOptions(path: '/users/@me/guilds'),
            reason: 'Connection reset by peer',
          );
        },
      );
      container.dispose();
      container = _createContainer(
        database: database,
        usersApi: usersApi,
        patchDebounce: const Duration(milliseconds: 10),
        patchRetryBaseDelay: const Duration(milliseconds: 50),
      );
      sessionContainer = container;
      container.read(fluxerAuthTokenProvider.notifier).setToken('account-a');
      final GuildUserSettingsRepository repo = container.read(
        guildUserSettingsRepositoryProvider,
      );

      await repo.updateChannelOverride(
        guildId: 'guild-1',
        channelId: 'channel-1',
        muted: true,
      );
      await repo.flushPendingPatches(guildId: 'guild-1');
      await Future<void>.delayed(const Duration(milliseconds: 400));

      expect(usersApi.patchCount, 1);
    });

    test('concurrent mutes include every channel in final PATCH', () async {
      const guildId = 'guild-1';
      const channelA = 'channel-a';
      const channelB = 'channel-b';
      const channelC = 'channel-c';
      usersApi = _FakeUsersApi(
        onPatch: (guildId, body) async {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          return UserGuildSettingsResponse(
            guildId: guildId,
            messageNotifications: UserNotificationSettings.inherit,
            muted: false,
            muteConfig: null,
            mobilePush: true,
            suppressEveryone: false,
            suppressRoles: false,
            hideMutedChannels: false,
            channelOverrides: body.channelOverrides.value,
            version: 1,
          );
        },
      );
      container.dispose();
      container = _createContainer(database: database, usersApi: usersApi);
      final GuildUserSettingsRepository repo = container.read(
        guildUserSettingsRepositoryProvider,
      );

      await Future.wait<void>(<Future<void>>[
        repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelA,
          muted: true,
          options: _immediateSync,
        ),
        repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelB,
          muted: true,
          options: _immediateSync,
        ),
        repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelC,
          muted: true,
          options: _immediateSync,
        ),
      ]);

      expect(usersApi.patchCount, 3);
      final lastOverrides = usersApi.lastRequest?.channelOverrides.value;
      expect(lastOverrides?.keys, containsAll([channelA, channelB, channelC]));
      expect(lastOverrides?[channelA]?.muted, isTrue);
      expect(lastOverrides?[channelB]?.muted, isTrue);
      expect(lastOverrides?[channelC]?.muted, isTrue);

      final row = await database.userGuildSettingsDao.getByGuildId(guildId);
      final stored = UserGuildSettingsResponse.fromJson(
        jsonDecode(row!.data) as Map<String, dynamic>,
      );
      expect(
        stored.channelOverrides?.keys,
        containsAll([channelA, channelB, channelC]),
      );
      expect(stored.channelOverrides?[channelA]?.muted, isTrue);
      expect(stored.channelOverrides?[channelB]?.muted, isTrue);
      expect(stored.channelOverrides?[channelC]?.muted, isTrue);
    });

    test(
      'a guild without a settings row starts with hide_muted_channels false',
      () async {
        const guildId = 'guild-1';
        const channelId = 'channel-1';
        container.dispose();
        container = ProviderContainer(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(database),
            fluxerClientProvider.overrideWithValue(_FakeClient(usersApi)),
            userSettingsViewModelProvider.overrideWith(
              _HideMutedByDefaultSettings.new,
            ),
          ],
        );
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );

        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelId,
          muted: true,
        );

        expect(usersApi.patchCount, 0);
        final row = await database.userGuildSettingsDao.getByGuildId(guildId);
        final stored = UserGuildSettingsResponse.fromJson(
          jsonDecode(row!.data) as Map<String, dynamic>,
        );
        expect(stored.hideMutedChannels, isFalse);
        expect(stored.channelOverrides?[channelId]?.muted, isTrue);
      },
    );

    test('keeps optimistic local mute when immediate PATCH fails', () async {
      const guildId = 'guild-1';
      const channelId = 'channel-1';
      usersApi = _FakeUsersApi(shouldThrow: true);
      container.dispose();
      container = _createContainer(database: database, usersApi: usersApi);
      final GuildUserSettingsRepository repo = container.read(
        guildUserSettingsRepositoryProvider,
      );

      await expectLater(
        repo.updateChannelOverride(
          guildId: guildId,
          channelId: channelId,
          muted: true,
          options: _immediateSync,
        ),
        throwsException,
      );

      final row = await database.userGuildSettingsDao.getByGuildId(guildId);
      expect(row, isNotNull);
      final stored = UserGuildSettingsResponse.fromJson(
        jsonDecode(row!.data) as Map<String, dynamic>,
      );
      expect(stored.channelOverrides?[channelId]?.muted, isTrue);
    });

    group('without the stored settings of the community', () {
      const String guildId = 'guild-1';
      const Map<String, ChannelOverrides> stored = <String, ChannelOverrides>{
        'quiet': ChannelOverrides(
          collapsed: false,
          messageNotifications: UserNotificationSettingsInput.onlyMentions,
          muted: true,
        ),
      };

      GuildUserSettingsRepository repositoryWith(
        _FakeUsersApi api, {
        Duration patchRetryBaseDelay = kGuildUserSettingsPatchRetryBaseDelay,
      }) {
        container.dispose();
        usersApi = api;
        container = _createContainer(
          database: database,
          usersApi: api,
          patchRetryBaseDelay: patchRetryBaseDelay,
        );
        return container.read(guildUserSettingsRepositoryProvider);
      }

      test('a change keeps what the server still has', () async {
        final GuildUserSettingsRepository repo = repositoryWith(
          _FakeUsersApi(
            onRead: () => _serverSettings(guildId, channelOverrides: stored),
          ),
        );

        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: 'loud',
          muted: true,
          options: _immediateSync,
        );
        // Only the collapse is this player's change; the mute stays.
        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: 'quiet',
          collapsed: true,
          options: _immediateSync,
        );

        final Map<String, ChannelOverrides> sent =
            usersApi.lastRequest!.channelOverrides.value!;
        expect(sent['loud']?.muted, isTrue);
        expect(sent['quiet']?.muted, isTrue);
        expect(sent['quiet']?.collapsed, isTrue);
        expect(usersApi.readCount, 1);
      });

      test(
        'a change to a channel the server has muted keeps the mute',
        () async {
          final GuildUserSettingsRepository repo = repositoryWith(
            _FakeUsersApi(
              onRead: () => _serverSettings(guildId, channelOverrides: stored),
            ),
          );

          await repo.toggleCategoryCollapsed(
            guildId: guildId,
            categoryId: 'quiet',
            options: _immediateSync,
          );

          final ChannelOverrides sent =
              usersApi.lastRequest!.channelOverrides.value!['quiet']!;
          expect(sent.collapsed, isTrue);
          expect(sent.muted, isTrue);
          expect(
            sent.messageNotifications,
            UserNotificationSettingsInput.onlyMentions,
          );
        },
      );

      test('a partly stored row counts as not known', () async {
        await database.userGuildSettingsDao.upsert(
          db.UserGuildSettingsTableCompanion(
            guildId: const Value(guildId),
            data: Value(jsonEncode(<String, Object?>{'muted': true})),
          ),
        );
        final GuildUserSettingsRepository repo = repositoryWith(
          _FakeUsersApi(
            onRead: () => _serverSettings(guildId, channelOverrides: stored),
          ),
        );

        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: 'loud',
          muted: true,
        );
        final row = await database.userGuildSettingsDao.getByGuildId(guildId);
        expect((jsonDecode(row!.data) as Map<String, dynamic>)['muted'], true);

        await repo.flushPendingPatches(guildId: guildId);
        expect(
          usersApi.lastRequest?.channelOverrides.value?.keys,
          unorderedEquals(<String>['loud', 'quiet']),
        );
      });

      test('nothing is sent while the server cannot be asked', () async {
        var offline = true;
        final GuildUserSettingsRepository repo = repositoryWith(
          _FakeUsersApi(
            onRead: () {
              if (offline) {
                throw DioException.connectionError(
                  requestOptions: RequestOptions(path: '/users/@me/guilds'),
                  reason: 'Connection reset by peer',
                );
              }
              return _serverSettings(guildId, channelOverrides: stored);
            },
          ),
          patchRetryBaseDelay: const Duration(milliseconds: 20),
        );

        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: 'loud',
          muted: true,
        );
        await repo.flushPendingPatches(guildId: guildId);
        expect(usersApi.patchCount, 0);

        offline = false;
        for (var i = 0; i < 60 && usersApi.patchCount == 0; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
        expect(
          usersApi.lastRequest?.channelOverrides.value?.keys,
          unorderedEquals(<String>['loud', 'quiet']),
        );
      });

      test('an account change during the question sends nothing', () async {
        final GuildUserSettingsRepository repo = repositoryWith(
          _FakeUsersApi(
            onRead: () {
              container
                  .read(fluxerAuthTokenProvider.notifier)
                  .setToken('account-b');
              return _serverSettings(guildId, channelOverrides: stored);
            },
          ),
        );
        container.read(fluxerAuthTokenProvider.notifier).setToken('account-a');

        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: 'loud',
          muted: true,
        );
        await repo.flushPendingPatches(guildId: guildId);

        expect(usersApi.readCount, 1);
        expect(usersApi.patchCount, 0);
      });

      test('a waiting change is dropped once the community is gone', () async {
        final GuildUserSettingsRepository repo = container.read(
          guildUserSettingsRepositoryProvider,
        );
        await repo.updateChannelOverride(
          guildId: guildId,
          channelId: 'loud',
          muted: true,
        );
        await database.userGuildSettingsDao.deleteForGuild(guildId);

        await repo.flushPendingPatches(guildId: guildId);

        expect(usersApi.patchCount, 0);
      });

      group('a change the server has not accepted yet', () {
        /// The settings event the server sends for every update, the empty
        /// one included.
        Future<void> settingsEvent(Map<String, ChannelOverrides>? overrides) =>
            database.userGuildSettingsDao.upsert(
              db.UserGuildSettingsTableCompanion(
                guildId: const Value(guildId),
                data: Value(
                  jsonEncode(
                    _serverSettings(
                      guildId,
                      channelOverrides: overrides,
                    ).toJson(),
                  ),
                ),
              ),
            );

        DioException connectionLost() => DioException.connectionError(
          requestOptions: RequestOptions(path: '/users/@me/guilds'),
          reason: 'Connection reset by peer',
        );

        Future<ChannelOverrides?> shown(String channelId) async {
          final row = await database.userGuildSettingsDao.getByGuildId(guildId);
          return UserGuildSettingsResponse.fromJson(
            jsonDecode(row!.data) as Map<String, dynamic>,
          ).channelOverrides?[channelId];
        }

        Future<void> untilPatched(int count) async {
          for (var i = 0; i < 60 && usersApi.patchCount < count; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 50));
          }
          await pumpEventQueue();
        }

        test('is sent again after the settings event undid it', () async {
          var failures = 1;
          final GuildUserSettingsRepository repo = repositoryWith(
            _FakeUsersApi(
              onRead: () => _serverSettings(guildId, channelOverrides: stored),
              onPatch:
                  (String guildId, UserGuildSettingsUpdateRequest body) async {
                    await settingsEvent(stored);
                    if (failures-- > 0) {
                      throw connectionLost();
                    }
                    return _serverSettings(
                      guildId,
                      channelOverrides: body.channelOverrides.value,
                    );
                  },
            ),
            patchRetryBaseDelay: const Duration(milliseconds: 300),
          );

          await repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'loud',
            muted: true,
          );
          await repo.flushPendingPatches(guildId: guildId);
          expect(usersApi.patchCount, 1);
          // The player keeps seeing the mute while it waits.
          expect((await shown('loud'))?.muted, isTrue);

          await untilPatched(2);
          final Map<String, ChannelOverrides>? sent =
              usersApi.lastRequest?.channelOverrides.value;
          expect(sent?['loud']?.muted, isTrue);
          expect(sent?['quiet']?.muted, isTrue);
          expect((await shown('loud'))?.muted, isTrue);
        });

        test('is sent after the answer with the settings was lost', () async {
          final GuildUserSettingsRepository repo = repositoryWith(
            _FakeUsersApi(
              onRead: () async {
                await settingsEvent(stored);
                throw connectionLost();
              },
            ),
            patchRetryBaseDelay: const Duration(milliseconds: 20),
          );

          await repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'loud',
            muted: true,
          );
          // The player turns this mute off; the event does not know that yet.
          await repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'quiet',
            muted: false,
          );
          await repo.flushPendingPatches(guildId: guildId);

          await untilPatched(1);
          final Map<String, ChannelOverrides>? sent =
              usersApi.lastRequest?.channelOverrides.value;
          expect(sent?['loud']?.muted, isTrue);
          expect(sent?['quiet']?.muted, isFalse);
          expect(
            sent?['quiet']?.messageNotifications,
            UserNotificationSettingsInput.onlyMentions,
          );
        });

        test('survives a new connection that replaced the settings', () async {
          await database.guildDao.upsertServer(
            db.ServersCompanion.insert(id: guildId, name: 'Guild'),
          );
          final GuildUserSettingsRepository repo = repositoryWith(
            _FakeUsersApi(
              onRead: () => _serverSettings(guildId, channelOverrides: stored),
            ),
          );
          await repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'loud',
            muted: true,
          );
          // READY only lists communities with stored settings.
          await database.userGuildSettingsDao.clearAll();

          await repo.flushPendingPatches(guildId: guildId);

          expect(
            usersApi.lastRequest?.channelOverrides.value?.keys,
            unorderedEquals(<String>['loud', 'quiet']),
          );
        });

        test('is kept when made while an older one is sent', () async {
          late final GuildUserSettingsRepository repo;
          Future<void>? second;
          repo = repositoryWith(
            _FakeUsersApi(
              onRead: () => _serverSettings(guildId, channelOverrides: stored),
              onPatch: (String guildId, UserGuildSettingsUpdateRequest body) {
                second ??= repo.updateChannelOverride(
                  guildId: guildId,
                  channelId: 'later',
                  muted: true,
                );
                return _serverSettings(
                  guildId,
                  channelOverrides: body.channelOverrides.value,
                );
              },
            ),
          );

          await repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'loud',
            muted: true,
          );
          await repo.flushPendingPatches(guildId: guildId);
          await second;
          await settingsEvent(stored);
          await repo.flushPendingPatches(guildId: guildId);
          expect(
            usersApi.lastRequest?.channelOverrides.value?.keys,
            unorderedEquals(<String>['later', 'quiet']),
          );
        });

        test('is not carried over to another account', () async {
          final GuildUserSettingsRepository repo = repositoryWith(
            _FakeUsersApi(
              onPatch: (String guildId, UserGuildSettingsUpdateRequest body) {
                if (body.channelOverrides.value!.containsKey('loud')) {
                  throw connectionLost();
                }
                return _serverSettings(
                  guildId,
                  channelOverrides: body.channelOverrides.value,
                );
              },
            ),
          );
          final FluxerAuthToken token = container.read(
            fluxerAuthTokenProvider.notifier,
          )..setToken('account-a');
          await repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'loud',
            muted: true,
          );
          await repo.flushPendingPatches(guildId: guildId);
          // Made just before the switch, so not stored yet.
          final Future<void> last = repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'loud',
            muted: true,
          );
          token.setToken('account-b');
          await last;
          expect(usersApi.patchCount, 1);

          await settingsEvent(stored);
          await repo.updateChannelOverride(
            guildId: guildId,
            channelId: 'other',
            muted: true,
            options: _immediateSync,
          );
          expect(
            usersApi.lastRequest?.channelOverrides.value?.keys,
            unorderedEquals(<String>['other', 'quiet']),
          );
        });
      });
    });
  });
}
