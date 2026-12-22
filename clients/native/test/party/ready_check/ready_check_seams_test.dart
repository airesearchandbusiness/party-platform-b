import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/api_attachment_metadata.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/guild/guild_composer_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_reactions.dart';
import 'package:fluxer_app/party/ready_check/ready_check_seams.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/synced_preferences_test_helpers.dart';
import 'support/ready_check_test_support.dart';

class _Session extends VoiceSession {
  _Session(this._initial);

  final VoiceSessionState _initial;

  @override
  VoiceSessionState build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(VoiceSessionState next) => state = next;
}

const VoiceSessionState _inCall = VoiceSessionState(
  isConnected: true,
  guildId: squadGuild,
  channelId: squadChannel,
  activeConnectionId: 'conn-1',
);

/// Answers every request from [reply] and keeps what was asked.
class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.reply);

  final Object? Function(RequestOptions options) reply;
  final List<RequestOptions> requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final Object? body = reply(options);
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      body == null ? 204 : 200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Keeps what is sent, and nothing else works.
class _Repository implements MessageRepository {
  final List<({String content, String? nonce, int? flags})> sent =
      <({String content, String? nonce, int? flags})>[];

  /// Thrown by the next send.
  Exception? failure;

  @override
  Future<Message> sendMessage({
    required String channelId,
    required String content,
    String? replyToId,
    bool replyMention = true,
    String? clientNonce,
    List<String> stickerIds = const <String>[],
    String? favoriteMemeId,
    List<ApiAttachmentMetadata>? attachmentMetadata,
    List<XFile>? attachmentFiles,
    int? messageFlags,
    bool tts = false,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    sent.add((content: content, nonce: clientNonce, flags: messageFlags));
    if (failure case final Exception error) {
      throw error;
    }
    return Message(
      id: 'sent-1',
      channelId: channelId,
      authorId: me,
      authorName: me,
      content: content,
      timestamp: DateTime.now(),
    );
  }

  @override
  Object? noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

(ProviderContainer, _RecordingAdapter) _apiContainer(
  Object? Function(RequestOptions options) reply,
) {
  final _RecordingAdapter adapter = _RecordingAdapter(reply);
  final Dio dio = Dio(BaseOptions(baseUrl: 'https://test.invalid/v1'))
    ..httpClientAdapter = adapter;
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerClientProvider.overrideWithValue(FluxerClient(dio)),
    ],
  );
  addTearDown(container.dispose);
  return (container, adapter);
}

class _Connection extends Fake implements GatewayConnection {
  @override
  GatewayState state = GatewayState.connected;
}

/// Keeps every request instead of sending it.
class _RecordingGuildSync extends GuildSync {
  _RecordingGuildSync(this.asked);

  final List<(String guildId, bool force)> asked;

  @override
  Set<String> build(String accountUserId) => <String>{};

  @override
  void syncIfNeeded(String guildId, {bool force = false}) =>
      asked.add((guildId, force));
}

/// Knows [bits] for the call's channel, and [rebuilt] after a rebuild.
class _Permissions extends ChannelPermissionCache {
  _Permissions({this.bits, this.rebuilt});

  final int? bits;
  final int? rebuilt;
  int rebuilds = 0;

  @override
  ChannelPermissionCaches build(String accountUserId) => _caches(bits);

  static ChannelPermissionCaches _caches(int? bits) =>
      ChannelPermissionCaches(effective: <String, int>{squadChannel: ?bits});

  @override
  Future<void> rebuildChannel(
    String channelId, {
    bool localOnly = false,
  }) async {
    expect((channelId, localOnly), (squadChannel, false));
    rebuilds++;
    state = _caches(rebuilt);
  }
}

class _StreamerWithNotifications extends StreamerMode {
  @override
  StreamerModeState build() =>
      const StreamerModeState(manualEnabled: true, disableNotifications: false);
}

Map<String, Object?> _user(String id) => <String, Object?>{
  'id': id,
  'username': id,
  'discriminator': '0000',
  'global_name': null,
  'avatar': null,
  'avatar_color': null,
  'flags': 0,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('requests', () {
    test('adding and removing a reaction names no session, so the gateway '
        'echoes it to this device', () async {
      final (ProviderContainer c, _RecordingAdapter adapter) = _apiContainer(
        (_) => null,
      );
      final ReadyCheckApi api = c.read(readyCheckApiProvider);
      await api.react(
        channelId: 'c1',
        messageId: 'm1',
        answer: ReadyAnswer.ready,
      );
      await api.unreact(
        channelId: 'c1',
        messageId: 'm1',
        answer: ReadyAnswer.notReady,
      );
      expect(adapter.requests.map((RequestOptions r) => r.method), <String>[
        'PUT',
        'DELETE',
      ]);
      for (final RequestOptions request in adapter.requests) {
        expect(request.uri.queryParameters, isNot(contains('session_id')));
        expect(request.uri.pathSegments, containsAll(<String>['c1', 'm1']));
      }
      expect(adapter.requests.first.uri.pathSegments, contains(kReadyEmoji));
      expect(adapter.requests.last.uri.pathSegments, contains(kNotReadyEmoji));
    });

    test('the reactor list stops after two pages', () async {
      int page = 0;
      final (ProviderContainer c, _RecordingAdapter adapter) = _apiContainer(
        (_) => <String, Object?>{
          'items': <Object?>[_user('u${++page}')],
          'has_more': true,
          'next_after': 'u$page',
        },
      );
      expect(
        await c
            .read(readyCheckApiProvider)
            .reactors(
              channelId: 'c1',
              messageId: 'm1',
              answer: ReadyAnswer.ready,
            ),
        <String>['u1', 'u2'],
      );
      expect(adapter.requests, hasLength(kReadyCheckReactorPages));
      expect(adapter.requests.last.uri.queryParameters['after'], 'u1');
      expect(adapter.requests.first.uri.queryParameters['limit'], '100');
    });
  });

  group('sending', () {
    late _Repository repository;
    late ProviderContainer c;

    setUp(() {
      repository = _Repository();
      c = ProviderContainer(
        overrides: <Override>[
          messageRepositoryProvider.overrideWithValue(repository),
          isSlowmodeImmuneProvider(
            squadChannel,
          ).overrideWith((Ref ref) => Future<bool>.value(false)),
        ],
      );
      addTearDown(c.dispose);
    });

    Future<String> send() => c
        .read(readyCheckApiProvider)
        .send(channelId: squadChannel, content: 'text', nonce: 'n1');
    Duration remaining() =>
        c.read(slowmodeTrackerProvider.notifier).remainingFor(squadChannel, 60);

    test(
      'is silent, carries the nonce and starts the slow mode clock',
      () async {
        expect(remaining(), Duration.zero);
        expect(await send(), 'sent-1');
        expect(repository.sent.single, (
          content: 'text',
          nonce: 'n1',
          flags: messageFlagSuppressNotifications,
        ));
        expect(messageFlagSuppressNotifications, 1 << 12);
        expect(remaining(), greaterThan(const Duration(seconds: 50)));
      },
    );

    test('a slow mode refusal tells how long and is remembered', () async {
      final DioException error = httpError(
        400,
        body: <String, Object?>{
          'code': 'SLOWMODE_RATE_LIMITED',
          'retry_after': 12,
        },
      );
      repository.failure = error;
      await expectLater(send(), throwsA(same(error)));
      expect(readyCheckSlowModeFrom(error), const Duration(seconds: 12));
      expect(remaining(), greaterThan(const Duration(seconds: 10)));
    });
  });

  test('a start in a direct call asks for no permissions and respects the '
      'composer', () async {
    final ProviderContainer c = ProviderContainer(
      overrides: <Override>[
        instanceRuntimeConfigOverride(),
        currentUserIdProvider.overrideWithValue(me),
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        guildComposerAccessProvider('dm').overrideWithValue(
          const AsyncData<GuildComposerAccess>(
            GuildComposerAccess(canAccess: false),
          ),
        ),
      ],
    );
    addTearDown(c.dispose);
    final ReadyCheckStartContext context = await c.read(
      readyCheckStartContextProvider,
    )(const ReadyCheckCall(accountId: me, channelId: 'dm'));
    expect(context.permissionBits, isNull);
    expect(context.composerAllowed, isFalse);
    expect(context.recipientIsBotOrSystem, isFalse);
    expect(context.slowModeRemaining, Duration.zero);
  });

  group('a start in a community', () {
    late FluxerDatabase db;

    setUp(() => db = openTestDatabase());

    ProviderContainer container(
      _Permissions permissions, {
      AsyncValue<GuildComposerAccess> access =
          const AsyncData<GuildComposerAccess>(GuildComposerAccess.allowed),
      bool immune = false,
    }) {
      final ProviderContainer c = ProviderContainer(
        overrides: <Override>[
          instanceRuntimeConfigOverride(),
          currentUserIdProvider.overrideWithValue(me),
          fluxerDatabaseProvider.overrideWithValue(db),
          channelPermissionCacheProvider(me).overrideWith(() => permissions),
          guildComposerAccessProvider(squadChannel).overrideWithValue(access),
          isSlowmodeImmuneProvider(
            squadChannel,
          ).overrideWith((Ref ref) => Future<bool>.value(immune)),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    Future<ReadyCheckStartContext> read(ProviderContainer c) =>
        c.read(readyCheckStartContextProvider)(squadCall);

    test('uses the known permissions as they are', () async {
      final _Permissions permissions = _Permissions(bits: 5, rebuilt: 9);
      final ReadyCheckStartContext context = await read(container(permissions));
      expect(context, (
        permissionBits: 5,
        composerAllowed: true,
        recipientIsBotOrSystem: false,
        slowModeRemaining: Duration.zero,
      ));
      expect(permissions.rebuilds, 0);
    });

    test('works out unknown permissions once', () async {
      final _Permissions found = _Permissions(rebuilt: 9);
      expect((await read(container(found))).permissionBits, 9);
      expect(found.rebuilds, 1);
      final _Permissions unknown = _Permissions();
      expect((await read(container(unknown))).permissionBits, isNull);
      expect(unknown.rebuilds, 1);
    });

    test('is told when the composer is closed', () async {
      final ProviderContainer c = container(
        _Permissions(bits: 5),
        access: const AsyncData<GuildComposerAccess>(
          GuildComposerAccess(canAccess: false),
        ),
      );
      expect((await read(c)).composerAllowed, isFalse);
    });

    test(
      'is told how long slow mode lasts, unless it does not apply',
      () async {
        await db.channelDao.upsertChannel(
          ChannelsCompanion.insert(
            id: squadChannel,
            guildId: squadGuild,
            name: 'squad',
            rateLimitPerUser: const Value<int>(60),
          ),
        );
        Future<Duration> remaining({required bool immune}) async {
          final ProviderContainer c = container(
            _Permissions(bits: 5),
            immune: immune,
          );
          c
              .read(slowmodeTrackerProvider.notifier)
              .updateSendTimestamp(squadChannel, DateTime.now());
          return (await read(c)).slowModeRemaining;
        }

        expect(
          await remaining(immune: false),
          allOf(
            greaterThan(const Duration(seconds: 50)),
            lessThanOrEqualTo(const Duration(seconds: 60)),
          ),
        );
        expect(await remaining(immune: true), Duration.zero);
      },
    );

    test('waits 2 seconds for the composer, then lets the server decide', () {
      fakeAsync((FakeAsync time) {
        final ProviderContainer c = container(
          _Permissions(bits: 5),
          access: const AsyncLoading<GuildComposerAccess>(),
        );
        ReadyCheckStartContext? context;
        unawaited(
          read(c).then((ReadyCheckStartContext value) => context = value),
        );
        time.elapse(
          kReadyCheckComposerAccessWait - const Duration(milliseconds: 1),
        );
        expect(context, isNull);
        time.elapse(const Duration(seconds: 1));
        expect(context?.composerAllowed, isTrue);
        expect(context?.permissionBits, 5);
      });
    });
  });

  group('online', () {
    late _Connection connection;
    late List<(String, bool)> asked;
    late ProviderContainer c;

    setUp(() {
      connection = _Connection();
      asked = <(String, bool)>[];
      c = ProviderContainer(
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          gatewayConnectionProvider.overrideWithValue(connection),
          guildSyncProvider(me).overrideWith(() => _RecordingGuildSync(asked)),
        ],
      );
      addTearDown(c.dispose);
      c.read(gatewayReadyProvider.notifier).setReady();
    });

    bool online() => c.read(readyCheckOnlineProvider)();
    void sync([ReadyCheckCall call = squadCall]) =>
        c.read(readyCheckGuildSyncProvider)(call);

    test('connected and ready, the community is asked for, not forced', () {
      expect(online(), isTrue);
      sync();
      expect(asked, <(String, bool)>[(squadGuild, false)]);
    });

    test('a direct call has no community to ask for', () {
      sync(const ReadyCheckCall(accountId: me, channelId: 'dm'));
      expect(asked, isEmpty);
    });

    test('before the session is ready nothing is asked', () {
      c.read(gatewayReadyProvider.notifier).reset();
      expect(online(), isFalse);
      sync();
      expect(asked, isEmpty);
    });

    for (final GatewayState state in GatewayState.values) {
      if (state == GatewayState.connected) {
        continue;
      }
      test('while ${state.name} nothing is asked', () {
        connection.state = state;
        expect(online(), isFalse);
        sync();
        expect(asked, isEmpty);
      });
    }
  });

  group('speaking of checks from others', () {
    bool allowed({
      String status = 'online',
      StreamerMode Function()? streamer,
    }) {
      final ProviderContainer c = ProviderContainer(
        overrides: <Override>[
          userSettingsStatusProvider.overrideWithValue(
            UserSettingsResponse.fromJson(<String, Object?>{
              ...jsonDecode(jsonEncode(testUserSettingsWithSyncedBlob('')))
                  as Map<String, Object?>,
              'status': status,
            }),
          ),
          streamerModeProvider.overrideWith(
            streamer ?? () => FixedStreamerMode(on: false),
          ),
        ],
      );
      addTearDown(c.dispose);
      return c.read(readyCheckMayAnnounceProvider)();
    }

    test('stops on Do Not Disturb', () {
      expect(allowed(), isTrue);
      expect(allowed(status: 'dnd'), isFalse);
    });

    test('stops while streaming turns notifications off', () {
      expect(allowed(streamer: () => FixedStreamerMode(on: true)), isFalse);
      expect(allowed(streamer: _StreamerWithNotifications.new), isTrue);
    });
  });

  test('errors: gone, refused, or unknown', () {
    expect(readyCheckMessageIsGone(httpError(404)), isTrue);
    expect(readyCheckMessageIsGone(httpError(403)), isFalse);
    expect(readyCheckMessageIsGone(StateError('x')), isFalse);
    expect(readyCheckSendWasRefused(httpError(400)), isTrue);
    expect(readyCheckSendWasRefused(httpError(502)), isFalse);
    expect(readyCheckSendWasRefused(httpError(null)), isFalse);
    expect(readyCheckSendWasRefused(Exception('x')), isFalse);
    expect(readyCheckSlowModeFrom(httpError(500)), isNull);
  });

  test('signed out, nothing throws and nothing is there', () {
    final ProviderContainer c = ProviderContainer(
      overrides: <Override>[
        instanceRuntimeConfigOverride(),
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        voiceSessionProvider.overrideWith(
          () => _Session(const VoiceSessionState()),
        ),
      ],
    );
    addTearDown(c.dispose);
    expect(c.read(readyCheckEventsProvider), isNull);
    expect(c.read(readyCheckCallProvider), isNull);
    expect(c.read(readyCheckConnectedProvider), isFalse);
    expect(c.read(readyCheckRosterProvider), const ReadyCheckRoster());
    expect(c.read(readyCheckOnlineProvider)(), isFalse);
    c.read(readyCheckGuildSyncProvider)(squadCall);
  });

  group('the call', () {
    late _Session session;
    late ProviderContainer c;
    late FluxerDatabase db;

    setUp(() {
      clearVoiceParticipantUsersCache();
      addTearDown(clearVoiceParticipantUsersCache);
      session = _Session(_inCall);
      db = openTestDatabase();
      c = ProviderContainer(
        overrides: <Override>[
          instanceRuntimeConfigOverride(),
          currentUserIdProvider.overrideWithValue(me),
          fluxerDatabaseProvider.overrideWithValue(db),
          voiceSessionProvider.overrideWith(() => session),
        ],
      );
      addTearDown(c.dispose);
      c
        ..listen(readyCheckCallProvider, (_, _) {})
        ..listen(readyCheckRosterProvider, (_, _) {});
    });

    test('stays through a reconnect and ends on leaving', () async {
      expect(c.read(readyCheckCallProvider), squadCall);
      expect(c.read(readyCheckConnectedProvider), isTrue);
      session.set(
        const VoiceSessionState(
          isReconnecting: true,
          guildId: squadGuild,
          channelId: squadChannel,
        ),
      );
      await c.pump();
      expect(c.read(readyCheckCallProvider), squadCall);
      expect(c.read(readyCheckConnectedProvider), isFalse);
      session.set(const VoiceSessionState());
      await c.pump();
      expect(c.read(readyCheckCallProvider), isNull);
    });

    test(
      'lists people whose profile is not loaded, once, without bots',
      () async {
        await db.userDao.upsertUser(
          UsersCompanion.insert(
            id: 'robot',
            username: 'robot',
            bot: const Value<bool>(true),
          ),
        );
        await db.userDao.upsertUser(
          UsersCompanion.insert(id: ana, username: 'ana-name'),
        );
        VoiceState state(String user, [String connection = '1']) => VoiceState(
          userId: user,
          guildId: squadGuild,
          channelId: squadChannel,
          connectionId: '$user-$connection',
        );
        c.read(voiceStatesMapProvider(me).notifier).updateBulk(<VoiceState>[
          state(me),
          state(me, '2'),
          state(ana),
          state('robot'),
          state('unloaded'),
        ]);
        ReadyCheckRoster roster() => c.read(readyCheckRosterProvider);
        for (int i = 0; i < 100 && roster().contains('robot'); i++) {
          await Future<void>.delayed(const Duration(milliseconds: 10));
        }
        expect(roster().ids.toSet(), <String>{me, ana, 'unloaded'});
        expect(roster().ids, hasLength(3));
        // For the buttons: without loading profiles, so with the robot.
        expect(c.read(readyCheckOthersInCallProvider), 3);
        expect(roster().nameOf('unloaded'), isNull);
        expect(roster().nameOf(ana), 'ana-name');
      },
    );
  });

  test('the own reactions follow the message row', () async {
    final FluxerDatabase db = openTestDatabase();
    final ProviderContainer c = ProviderContainer(
      overrides: <Override>[fluxerDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(c.dispose);
    Future<void> write(List<Reaction> reactions) => db.messageDao.upsertMessage(
      MessagesCompanion.insert(
        id: 'm1',
        channelId: squadChannel,
        authorId: ana,
        content: 'x',
        timestamp: testStart,
        reactionsJson: Value<String>(
          jsonEncode(<Object?>[for (final Reaction r in reactions) r.toJson()]),
        ),
      ),
    );
    final List<ReadyCheckOwnReactions> seen = <ReadyCheckOwnReactions>[];
    final sub = c
        .read(readyCheckOwnReactionsProvider)(squadCall, 'm1')
        .listen(seen.add);
    addTearDown(sub.cancel);
    Future<void> waitFor(int length) async {
      for (int i = 0; i < 100 && seen.length < length; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(seen, hasLength(length));
    }

    await pumpEventQueue();
    expect(seen, isEmpty, reason: 'no row yet');
    await write(const <Reaction>[
      Reaction(emoji: kReadyEmoji, count: 2),
      Reaction(emoji: kNotReadyEmoji, emojiId: '5', count: 1, hasReacted: true),
    ]);
    await waitFor(1);
    expect(seen.last, (ready: false, notReady: false));
    await write(const <Reaction>[
      Reaction(emoji: kReadyEmoji, count: 3, hasReacted: true),
    ]);
    await waitFor(2);
    expect(seen.last, (ready: true, notReady: false));
  });
}
