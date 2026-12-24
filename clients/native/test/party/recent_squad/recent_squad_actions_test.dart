import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_actions.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_view.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeVoiceSession;
import 'support/recent_squad_fakes.dart';

const RecentSquadInviteTarget _target = (guildId: kGuild, channelId: kChannel);
const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  guildId: kGuild,
  channelId: kChannel,
);

InstanceRuntimeConfig _config({required bool dmsDisabled}) =>
    InstanceRuntimeConfig(
      productName: InstanceRuntimeConfig.defaults.productName,
      selfHosted: false,
      stripeEnabled: false,
      emailsEnabled: true,
      voiceEnabled: true,
      presignedAttachmentUploads: true,
      gifEnabled: true,
      blueskyEnabled: false,
      gifAttributionRequired: false,
      singleCommunity: false,
      directMessagesDisabled: dmsDisabled,
      registrationClosed: false,
      adminRegistrationUrlsEnabled: false,
      collectDateOfBirth: true,
    );

/// Keeps what was sent. Answers with [answers] by the end of the path, and
/// refuses the rest.
class _CapturingAdapter implements HttpClientAdapter {
  _CapturingAdapter([this.answers = const <String, Map<String, Object?>>{}]);

  final Map<String, Map<String, Object?>> answers;
  final List<({String method, String path, Object? body})> requests =
      <({String method, String path, Object? body})>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final List<int> bytes = <int>[
      if (requestStream != null)
        await for (final Uint8List chunk in requestStream) ...chunk,
    ];
    Object? body;
    if (bytes.isNotEmpty) {
      body = jsonDecode(utf8.decode(bytes));
    }
    // The app also looks up the instance; that is not the sender's doing.
    if (options.method != 'GET') {
      requests.add((
        method: options.method,
        path: options.uri.path,
        body: body,
      ));
    }
    final Map<String, Object?>? answer = answers.entries
        .where(
          (MapEntry<String, Object?> e) => options.uri.path.endsWith(e.key),
        )
        .firstOrNull
        ?.value;
    return ResponseBody.fromString(
      jsonEncode(answer ?? <String, Object?>{'code': 'X', 'message': 'no'}),
      answer == null ? 403 : 200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object?> _user(String id) => <String, Object?>{
  'id': id,
  'username': 'user-$id',
  'discriminator': '0001',
  'global_name': null,
  'avatar': null,
  'avatar_color': null,
  'flags': 0,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeVoiceSession session;
  late FakeFriendRepository friends;
  late FakeInviteSender sender;
  late RecordingToast toasts;
  late ProviderContainer container;

  void start({List<Override> extra = const <Override>[]}) {
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        voiceSessionProvider.overrideWith(() => session),
        friendRepositoryProvider.overrideWithValue(friends),
        recentSquadInviteSenderProvider.overrideWithValue(sender),
        toastProvider.overrideWith(() => toasts),
        appLocalizationsProvider.overrideWithValue(testL10n),
        ...extra,
      ],
    );
    addTearDown(container.dispose);
    container.read(currentUserIdProvider.notifier).set(kMe);
    container.listen(friendsListProvider, (_, _) {});
  }

  setUp(() {
    session = FakeVoiceSession(_connected);
    friends = FakeFriendRepository();
    sender = FakeInviteSender();
    toasts = RecordingToast();
  });

  /// Like the open list.
  ProviderSubscription<RecentSquadActionsState> open() =>
      container.listen(recentSquadActionsProvider, (_, _) {});

  RecentSquadActions actions() =>
      container.read(recentSquadActionsProvider.notifier);

  Future<void> invite([String userId = 'a']) =>
      actions().invite(userId: userId, name: 'Kestrel', target: _target);

  test('a double tap sends one friend request', () async {
    start();
    open();
    friends.gate = Completer<void>();
    unawaited(actions().addFriend('a'));
    unawaited(actions().addFriend('a'));
    await settle();
    expect(friends.requested, <String>['a']);
    expect(
      container
          .read(recentSquadActionsProvider)
          .isRunning('a', RecentSquadAction.addFriend),
      isTrue,
    );
    friends.gate!.complete();
    await settle();
    expect(toasts.messages, <String>[testL10n.dmFriendRequestSentToast]);
    expect(
      container.read(recentSquadActionsProvider),
      const RecentSquadActionsState(),
    );
  });

  test('a failed request leaves the button usable', () async {
    start();
    open();
    friends.error = StateError('refused');
    await actions().addFriend('a');
    await actions().acceptRequest('a');
    expect(toasts.messages, isEmpty);
    expect(
      container.read(recentSquadActionsProvider),
      const RecentSquadActionsState(),
    );
    await actions().addFriend('a');
    expect(friends.requested, <String>['a', 'a']);
    expect(friends.accepted, <String>['a']);
  });

  test('closing the list does not stop a request or its toast', () async {
    start();
    final ProviderSubscription<RecentSquadActionsState> list = open();
    friends.gate = Completer<void>();
    unawaited(actions().addFriend('a'));
    unawaited(invite());
    list.close();
    await settle();
    friends.gate!.complete();
    sender.allowAll();
    await settle();
    expect(toasts.messages, <String>[
      testL10n.dmFriendRequestSentToast,
      testL10n.partyRecentSquadInviteSent('Kestrel'),
    ]);
    expect(container.read(recentSquadActionsProvider.exists), isFalse);
  });

  test('a request does not report to another account', () async {
    start();
    open();
    friends.gate = Completer<void>();
    unawaited(actions().addFriend('a'));
    container.read(currentUserIdProvider.notifier).set('second');
    friends.gate!.complete();
    await settle();
    expect(toasts.messages, isEmpty);
  });

  test('an invite opens the DM, then creates the link, then sends', () async {
    start();
    open();
    unawaited(invite());
    unawaited(invite());
    await settle();
    expect(sender.calls, <String>['dm a']);
    expect(
      container.read(recentSquadActionsProvider).inviteStateOf('a'),
      RecentSquadInviteState.sending,
    );
    sender.allowAll();
    await settle();
    expect(sender.calls, <String>[
      'dm a',
      'invite $kChannel',
      'send dm-1 https://invite.example/abc',
    ]);
    expect(
      container.read(recentSquadActionsProvider).inviteStateOf('a'),
      RecentSquadInviteState.sent,
    );
    await invite();
    expect(sender.calls, hasLength(3), reason: 'one invitation per call');

    session.sessionState = const VoiceSessionState();
    await settle();
    expect(
      container.read(recentSquadActionsProvider).inviteStateOf('a'),
      RecentSquadInviteState.none,
      reason: 'the next call can be invited to again',
    );
  });

  test('a refused DM creates no invitation and says so', () async {
    start();
    open();
    sender.dm.completeError(StateError('refused'));
    await invite();
    expect(sender.calls, <String>['dm a']);
    expect(toasts.messages, <String>[testL10n.dmInviteSendFailed]);
    expect(
      container.read(recentSquadActionsProvider).inviteStateOf('a'),
      RecentSquadInviteState.none,
    );
  });

  final Map<String, Future<void> Function()> changes =
      <String, Future<void> Function()>{
        'leaving the call': () async =>
            session.sessionState = const VoiceSessionState(),
        'moving to another channel': () async =>
            session.sessionState = const VoiceSessionState(
              isConnected: true,
              guildId: kGuild,
              channelId: 'vc-2',
            ),
        'blocking them': () async =>
            friends.updates.add(<Friend>[friendOf('a', FriendStatus.blocked)]),
        'switching accounts': () async =>
            container.read(currentUserIdProvider.notifier).set('second'),
      };
  for (final MapEntry<String, Future<void> Function()> change
      in changes.entries) {
    test('${change.key} after the DM opened sends nothing', () async {
      start();
      open();
      await settle();
      unawaited(invite());
      await settle();
      await change.value();
      await settle();
      sender.allowAll();
      await settle();
      expect(sender.calls, <String>['dm a']);
      expect(toasts.messages, <String>[testL10n.partyRecentSquadInviteNotSent]);
    });

    test('${change.key} after the link was made sends nothing', () async {
      start();
      open();
      await settle();
      unawaited(invite());
      sender.dm.complete('dm-1');
      await settle();
      expect(sender.calls, hasLength(2));
      await change.value();
      await settle();
      sender.link.complete('https://invite.example/abc');
      await settle();
      expect(sender.calls, hasLength(2));
    });
  }

  group('the real sender', () {
    RecentSquadInviteSender senderFor(_CapturingAdapter adapter) {
      final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.example/v1'))
        ..httpClientAdapter = adapter;
      final ProviderContainer real = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          fluxerClientProvider.overrideWithValue(FluxerClient(dio)),
          fluxerDioProvider.overrideWithValue(dio),
          instanceInviteBaseUrlProvider.overrideWithValue(
            'https://invite.example',
          ),
        ],
      );
      addTearDown(real.dispose);
      real.read(currentUserIdProvider.notifier).set(kMe);
      return real.listen(recentSquadInviteSenderProvider, (_, _) {}).read();
    }

    test('asks for one use within an hour, never a reused link', () async {
      expect(kRecentSquadInviteRequest.maxAge, 3600);
      expect(kRecentSquadInviteRequest.maxUses, 1);
      expect(kRecentSquadInviteRequest.unique, isTrue);

      final _CapturingAdapter adapter = _CapturingAdapter();
      final RecentSquadInviteSender api = senderFor(adapter);
      await expectLater(api.createInviteLink(kChannel), throwsA(anything));
      final (:String method, :String path, :Object? body) =
          adapter.requests.single;
      expect(method, 'POST');
      expect(path, endsWith('/channels/$kChannel/invites'));
      expect(
        body,
        allOf(
          containsPair('max_age', 3600),
          containsPair('max_uses', 1),
          containsPair('unique', true),
        ),
      );
    });

    test('opens the DM, makes the link and posts exactly that link', () async {
      final _CapturingAdapter adapter = _CapturingAdapter(
        <String, Map<String, Object?>>{
          '/users/@me/channels': <String, Object?>{
            'id': '555',
            'type': 1,
            'recipients': <Object?>[_user('77')],
          },
          '/channels/$kChannel/invites': <String, Object?>{'code': 'aBc123'},
          '/channels/555/messages': <String, Object?>{
            'id': '900',
            'channel_id': '555',
            'author': _user('1'),
            'type': 0,
            'flags': 0,
            'content': 'https://invite.example/aBc123',
            'timestamp': '2026-01-01T00:00:00.000Z',
            'pinned': false,
            'mention_everyone': false,
            'tts': false,
          },
        },
      );
      final RecentSquadInviteSender api = senderFor(adapter);

      final String dm = await api.openDm('77');
      expect(dm, '555');
      final String link = await api.createInviteLink(kChannel);
      expect(link, 'https://invite.example/aBc123');
      await api.sendLink(dmChannelId: dm, link: link);

      expect(
        <String>[
          for (final (:String method, :String path, body: _)
              in adapter.requests)
            '$method ${path.replaceFirst('/v1', '')}',
        ],
        <String>[
          'POST /users/@me/channels',
          'POST /channels/$kChannel/invites',
          'POST /channels/555/messages',
        ],
      );
      expect(adapter.requests.first.body, containsPair('recipient_id', '77'));
      expect(adapter.requests.last.body, containsPair('content', link));
    });

    test('an answer without a code sends no broken link', () async {
      final RecentSquadInviteSender api = senderFor(
        _CapturingAdapter(<String, Map<String, Object?>>{
          '/channels/$kChannel/invites': <String, Object?>{},
        }),
      );
      await expectLater(api.createInviteLink(kChannel), throwsStateError);
    });
  });

  group('the channel to invite to', () {
    Future<RecentSquadInviteTarget?> target({
      required VoiceSessionState state,
      Permission permission = Permission.createInstantInvite,
      bool dmsDisabled = false,
    }) {
      session = FakeVoiceSession(state);
      start(
        extra: <Override>[
          instanceRuntimeConfigOverride(_config(dmsDisabled: dmsDisabled)),
          channelPermissionCacheProvider(kMe).overrideWithBuild(
            (Ref ref, ChannelPermissionCache cache) => ChannelPermissionCaches(
              effective: <String, int>{kChannel: permission.value},
            ),
          ),
        ],
      );
      container.listen(recentSquadInviteTargetProvider, (_, _) {});
      return container.read(recentSquadInviteTargetProvider.future);
    }

    test('is the connected community channel', () async {
      expect(await target(state: _connected), _target);
    });

    test('needs the permission', () async {
      expect(
        await target(state: _connected, permission: Permission.connect),
        isNull,
      );
    });

    test('needs a connection', () async {
      expect(await target(state: const VoiceSessionState()), isNull);
    });

    test('needs a community', () async {
      expect(
        await target(
          state: const VoiceSessionState(isConnected: true, channelId: 'dm'),
        ),
        isNull,
      );
    });

    test('needs direct messages', () async {
      expect(await target(state: _connected, dmsDisabled: true), isNull);
    });
  });
}
