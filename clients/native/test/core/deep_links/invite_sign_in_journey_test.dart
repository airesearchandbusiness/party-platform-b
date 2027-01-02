import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide AuthSession;
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/app/app_startup_provider.dart';
import 'package:fluxer_app/core/providers/app/splash_exit_allowed_provider.dart';
import 'package:fluxer_app/core/providers/app_runtime_info_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_mode.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/auth_token_storage.dart';
import 'package:fluxer_app/features/auth/data/browser_sign_in_service.dart';
import 'package:fluxer_app/features/auth/domain/auth_failure.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';
import 'package:fluxer_app/features/auth/domain/login_result.dart';
import 'package:fluxer_app/features/auth/domain/mfa_challenge.dart';
import 'package:fluxer_app/features/auth/domain/registration_result.dart';
import 'package:fluxer_app/features/auth/providers/auth_instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/auth/providers/pending_invite_code_provider.dart';
import 'package:fluxer_app/features/guilds/providers/invite_accept_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/well_known_fixture.dart';

const MethodChannel _linkMessages = MethodChannel(
  'com.llfbandit.app_links/messages',
);
const EventChannel _linkEvents = EventChannel('com.llfbandit.app_links/events');

const String _guildId = '900';
const String _pastedInvite = 'https://65.109.219.246:8443/invite/abc';

/// Delivers [link] the way the plugin does: as the initial link and again on
/// the stream.
void _launchFrom(String? link) {
  final TestDefaultBinaryMessenger messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        ..setMockMethodCallHandler(_linkMessages, (MethodCall call) async {
          return link;
        })
        ..setMockStreamHandler(
          _linkEvents,
          MockStreamHandler.inline(
            onListen: (Object? arguments, MockStreamHandlerEventSink events) {
              if (link != null) {
                events.success(link);
              }
            },
          ),
        );
  addTearDown(
    () => messenger
      ..setMockMethodCallHandler(_linkMessages, null)
      ..setMockStreamHandler(_linkEvents, null),
  );
}

class _WellKnown extends WellKnown {
  _WellKnown({this.accountIdentity, this.delay = Duration.zero});

  final String? accountIdentity;
  final Duration delay;

  @override
  Future<WellKnownFluxerResponse> build() async {
    await Future<void>.delayed(delay);
    return wellKnownFixture(
      media: 'https://chat.example/media',
      staticCdn: 'https://chat.example/static',
      accountIdentity: accountIdentity,
    );
  }
}

/// Signs players in and registers them as the server does: an invite sent along
/// is used at once, and the last use deletes it. Everything else fails.
class _Server implements HttpClientAdapter {
  final Set<String> oneUseInvites = <String>{'abc'};
  final Set<String> groupInvites = <String>{};
  String entryMode = 'member';
  bool lookupFails = false;

  /// The community every new account joins, whatever its invite did.
  String? singleCommunityGuildId;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final List<String> path = options.uri.pathSegments;
    return switch (path.last) {
      'login' => _signedIn(await _useInvite(requestStream) ? _guildId : null),
      'register' => _signedIn(
        await _useInvite(requestStream) ? _guildId : singleCommunityGuildId,
      ),
      final String code
          when path[path.length - 2] == 'invites' && !lookupFails =>
        groupInvites.contains(code)
            ? _json(_groupInvite(code))
            : oneUseInvites.contains(code)
            ? _json(_invite(code))
            : _json(<String, Object?>{'code': 'UNKNOWN_INVITE'}, status: 404),
      _ => ResponseBody.fromString('error', 500),
    };
  }

  Future<bool> _useInvite(Stream<Uint8List>? requestStream) async {
    final String body = await utf8.decodeStream(requestStream!);
    final Object? code =
        (jsonDecode(body) as Map<String, Object?>)['invite_code'];
    if (entryMode == 'visit') {
      return oneUseInvites.contains(code);
    }
    return oneUseInvites.remove(code);
  }

  ResponseBody _signedIn(String? guildId) => _json(<String, Object?>{
    'token': 'token-user-1',
    'user_id': 'user-1',
    'user': <String, Object?>{
      'id': 'user-1',
      'username': 'nova',
      'discriminator': '0001',
      'flags': 0,
    },
    'entry': guildId == null
        ? null
        : <String, Object?>{'guild_id': guildId, 'mode': entryMode},
  });

  Map<String, Object?> _groupInvite(String code) => <String, Object?>{
    'code': code,
    'type': 1,
    'temporary': false,
    'channel': <String, Object?>{'id': '902', 'type': 3},
    'member_count': 2,
  };

  Map<String, Object?> _invite(String code) => <String, Object?>{
    'code': code,
    'type': 0,
    'temporary': false,
    'guild': <String, Object?>{
      'id': _guildId,
      'name': 'Squad',
      'splash_card_alignment': 0,
      'features': <String>[],
      'badge_ids': <String>[],
    },
    'channel': <String, Object?>{'id': '901', 'type': 0},
    'member_count': 1,
    'presence_count': 1,
  };

  ResponseBody _json(Object body, {int status = 200}) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: <String, List<String>>{
          Headers.contentTypeHeader: <String>[Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

class _Accounts extends AuthRepository {
  _Accounts(FluxerClient client, this.db, this.tokens)
    : super(
        client,
        db,
        tokens,
        readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
      );

  final FluxerDatabase db;
  final MapAuthTokenStorage tokens;

  /// Asks the [_Server] when empty.
  final List<Object> loginResults = <Object>[];
  final List<String?> registerInvites = <String?>[];

  /// Asks the [_Server] when null.
  RegistrationResult? registerResult = const RegistrationPendingApproval(
    'user-new',
  );

  Future<AuthSession> save(
    String userId, {
    InstanceConfigSnapshot? instance,
  }) async {
    await tokens.saveToken(userId: userId, token: 'token-$userId');
    await db.authSessionDao.saveSessionMetadata(
      userId: userId,
      instanceSnapshotJson: instance?.toJson(),
    );
    return AuthSession(token: 'token-$userId', userId: userId);
  }

  @override
  Future<LoginResult> login({
    required String email,
    required String password,
    bool usernameSignIn = false,
  }) async {
    if (loginResults.isEmpty) {
      return await super.login(
        email: email,
        password: password,
        usernameSignIn: usernameSignIn,
      );
    }
    switch (loginResults.removeAt(0)) {
      case final LoginResult result:
        return result;
      case final String userId:
        return LoginSuccess(await save(userId));
      case final Exception error:
        throw error;
      case final Object other:
        throw StateError('Unexpected result $other');
    }
  }

  @override
  Future<RegistrationResult> register({
    required String? email,
    required String password,
    required FluxerThemeMode theme,
    String? dateOfBirth,
    String? username,
    String? displayName,
    String? inviteCode,
    String? registrationUrlCode,
  }) async {
    registerInvites.add(inviteCode);
    final RegistrationResult? result = registerResult;
    if (result == null) {
      return await super.register(
        email: email,
        password: password,
        theme: theme,
        inviteCode: inviteCode,
      );
    }
    if (result case RegistrationSuccess(:final session)) {
      await save(session.userId);
    }
    return result;
  }
}

class _BrowserSignIn implements BrowserSignInService {
  const _BrowserSignIn(this.accounts);

  final _Accounts Function() accounts;

  @override
  Future<AuthSession> signIn({
    required InstanceConfigSnapshot instance,
    required String identifier,
    required bool usernameSignIn,
  }) => accounts().save('user-1');
}

/// Runs the real router, redirects included, without building its pages.
class _PagelessDelegate extends RouterDelegate<RouteMatchList> {
  _PagelessDelegate(this.router);

  final GoRouter router;

  @override
  void addListener(VoidCallback listener) =>
      router.routerDelegate.addListener(listener);

  @override
  void removeListener(VoidCallback listener) =>
      router.routerDelegate.removeListener(listener);

  @override
  RouteMatchList get currentConfiguration =>
      router.routerDelegate.currentConfiguration;

  @override
  Future<void> setNewRoutePath(RouteMatchList configuration) =>
      router.routerDelegate.setNewRoutePath(configuration);

  @override
  Future<bool> popRoute() async => false;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _Journey {
  _Journey(this.tester, this.container, this.visited, this.server);

  final WidgetTester tester;
  final ProviderContainer container;
  final List<String> visited;
  final _Server server;

  LoginViewModel get login => container.read(loginViewModelProvider.notifier);

  _Accounts get accounts => container.read(authRepositoryProvider) as _Accounts;

  String get location => visited.last;

  Iterable<String> get invitesOpened =>
      visited.where((String path) => path.startsWith('/invite/'));

  Future<void> settle() async {
    for (int i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  /// Pumps while [work] runs, because its timers only move with the clock.
  Future<T> run<T>(Future<T> work) async {
    bool done = false;
    final Future<T> watched = work.whenComplete(() => done = true);
    for (int i = 0; i < 500 && !done; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
    expect(done, isTrue);
    return await watched;
  }

  Future<void> paste(String address) async {
    await run(container.read(instanceSelectorProvider.future));
    expect(
      await run(
        container.read(instanceSelectorProvider.notifier).connectToUrl(address),
      ),
      isTrue,
    );
  }

  Future<void> signIn() async {
    login
      ..updateEmail('player@example.com')
      ..updatePassword('hunter2hunter2');
    await run(login.login());
    await settle();
  }

  Future<void> register() async {
    await run(
      login.submitRegister(
        email: 'player@example.com',
        password: 'hunter2hunter2',
      ),
    );
    await settle();
  }

  Future<void> addGuild() => run(
    accounts.db.guildDao.upsertServer(
      ServersCompanion.insert(id: _guildId, name: 'Squad'),
    ),
  );

  /// What the invite page finds for the invite.
  Future<InviteAcceptState> lookUpInvite() => run(
    container.listen(inviteAcceptProvider('abc').future, (_, _) {}).read(),
  );

  /// READY reaches the app while the splash is still up, then it ends.
  Future<void> openShell() async {
    container.read(splashExitAllowedProvider.notifier).reset();
    container.read(gatewayReadyProvider.notifier).setReady();
    await settle();
    container.read(splashExitAllowedProvider.notifier).allow();
    await settle();
  }
}

Future<_Journey> _start(
  WidgetTester tester, {
  String? link,
  String? accountIdentity,
  Duration wellKnownDelay = Duration.zero,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  _launchFrom(link);
  final FluxerDatabase db = openTestDatabase();
  final MapAuthTokenStorage tokens = MapAuthTokenStorage();
  final _Server server = _Server();
  final Dio dio = Dio(BaseOptions(baseUrl: InstanceConstants.defaultApiBaseUrl))
    ..httpClientAdapter = server;
  late final ProviderContainer container;
  container = ProviderContainer(
    retry: (int retryCount, Object error) => null,
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      authTokenStorageProvider.overrideWithValue(tokens),
      wellKnownProvider.overrideWith(
        () =>
            _WellKnown(accountIdentity: accountIdentity, delay: wellKnownDelay),
      ),
      appRuntimeInfoProvider.overrideWith(
        (Ref ref) => AppRuntimeInfo(
          packageName: 'com.fluxer',
          version: '1.0.0',
          buildNumber: '1',
          environment: AppBuildConfig.environment,
          pushProvider: AppBuildConfig.pushProvider,
          buildTimestamp: '',
        ),
      ),
      fluxerDioProvider.overrideWithValue(dio),
      authFluxerDioProvider.overrideWithValue(dio),
      authenticatedSessionBindingsProvider.overrideWith((Ref ref) {}),
      authInstanceRuntimeConfigProvider.overrideWithValue(
        InstanceRuntimeConfig.defaults,
      ),
      authRepositoryProvider.overrideWith(
        (Ref ref) => _Accounts(ref.watch(authFluxerClientProvider), db, tokens),
      ),
      browserSignInServiceProvider.overrideWith(
        (Ref ref) =>
            _BrowserSignIn(() => ref.read(authRepositoryProvider) as _Accounts),
      ),
    ],
  );
  // Listened to, as the app does: its own listeners sleep otherwise.
  final GoRouter router = container
      .listen(fluxerRouterProvider, (_, _) {})
      .read();
  final List<String> visited = <String>[];
  router.routerDelegate.addListener(() {
    final String path = router.routerDelegate.currentConfiguration.uri.path;
    if (visited.isEmpty || visited.last != path) {
      visited.add(path);
    }
  });
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    container.dispose();
    await tester.pump(const Duration(minutes: 1));
  });
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: Router<RouteMatchList>(
        routerDelegate: _PagelessDelegate(router),
        routeInformationParser: router.routeInformationParser,
        routeInformationProvider: router.routeInformationProvider,
      ),
    ),
  );
  final _Journey journey = _Journey(tester, container, visited, server);
  await journey.run(container.read(appStartupProvider.future));
  await journey.settle();
  return journey;
}

void main() {
  testWidgets('an invite link that starts a signed-out app opens once after '
      'signing in', (WidgetTester tester) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    expect(journey.location, '/login');

    journey.accounts.loginResults.add('user-1');
    await journey.signIn();
    await journey.openShell();

    expect(journey.location, '/invite/abc');
    expect(journey.invitesOpened, <String>['/invite/abc']);
    expect(journey.container.read(pendingInviteCodeProvider), isNull);
    expect(journey.container.read(pendingPushNotificationPathProvider), isNull);

    journey.container.read(fluxerRouterProvider).go('/channels/@me');
    await journey.settle();
    journey.container
        .read(pendingPushNotificationPathProvider.notifier)
        .flushIfReady();
    await journey.settle();
    expect(journey.invitesOpened, hasLength(1));
  });

  for (final String path in <String>['/gift/abc', '/settings/user']) {
    testWidgets('a queued $path link survives the end of the splash', (
      WidgetTester tester,
    ) async {
      final _Journey journey = await _start(tester);
      journey.accounts.loginResults.add('user-1');
      await journey.signIn();
      final List<String> opened = <String>[];
      journey.container.listen(pendingPushNotificationPathProvider, (
        previous,
        next,
      ) {
        if (next == null && previous != null) {
          opened.add('${previous.path} on ${journey.location}');
        }
      });
      journey.container
          .read(pendingPushNotificationPathProvider.notifier)
          .store(path);

      await journey.openShell();

      expect(opened, <String>['$path on /channels/@me']);
    });
  }

  testWidgets('a channel link that starts a signed-out app waits for the '
      'sign-in', (WidgetTester tester) async {
    final _Journey journey = await _start(
      tester,
      link: 'party://channels/@discover',
    );
    journey.accounts.loginResults.add('user-1');

    await journey.signIn();
    await journey.openShell();

    expect(journey.location, startsWith('/channels/@'));
    expect(journey.location, isNot('/channels/@me'));
  });

  testWidgets('a link is registered with before any sign-in', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');

    await journey.register();

    expect(journey.accounts.registerInvites, <String?>['abc']);

    // The server keeps the code for the account it approves; whoever signs in
    // next is someone else.
    journey.accounts.loginResults.add('user-2');
    await journey.signIn();
    await journey.openShell();
    expect(journey.location, '/channels/@me');
    expect(journey.invitesOpened, isEmpty);
  });

  testWidgets('a new account opens the invite it registered with', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester);
    await journey.paste(_pastedInvite);
    journey.accounts.registerResult = const RegistrationSuccess(
      AuthSession(token: 'token-user-1', userId: 'user-1'),
    );

    await journey.register();
    await journey.openShell();

    expect(journey.accounts.registerInvites, <String?>['abc']);
    expect(journey.invitesOpened, <String>['/invite/abc']);
  });

  testWidgets('signing in leaves a one-use invite for its page to use', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');

    await journey.signIn();
    await journey.openShell();

    expect(journey.location, '/invite/abc');
    expect(await journey.lookUpInvite(), isA<InviteAcceptGuild>());
  });

  testWidgets('registering with a one-use invite opens the community it '
      'joined', (WidgetTester tester) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.registerResult = null;

    await journey.register();
    expect(journey.server.oneUseInvites, isEmpty);
    await journey.addGuild();
    await journey.openShell();

    expect(journey.invitesOpened, isEmpty);
    expect(journey.location, '/channels/$_guildId');
    expect(journey.container.read(pendingInviteCodeProvider), isNull);
    expect(journey.container.read(pendingPushNotificationPathProvider), isNull);
  });

  testWidgets('the community one account joined never opens for another', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.registerResult = null;
    await journey.register();

    await journey.run(journey.accounts.save('user-2'));
    await journey.run(journey.accounts.db.authSessionDao.markInvalid('user-1'));
    journey.container.invalidate(appStartupProvider);
    await journey.run(journey.container.read(appStartupProvider.future));
    await journey.addGuild();
    await journey.openShell();

    expect(journey.container.read(currentUserIdProvider), 'user-2');
    expect(journey.location, '/channels/@me');
    expect(journey.invitesOpened, isEmpty);
  });

  testWidgets('registering with an expired invite still says so', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.registerResult = null;
    journey.server.oneUseInvites.clear();

    await journey.register();
    await journey.openShell();

    expect(journey.location, '/invite/abc');
    expect(await journey.lookUpInvite(), isA<InviteAcceptNotFound>());
  });

  testWidgets('registering with a group invite opens it, not the community '
      'every account joins', (WidgetTester tester) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.registerResult = null;
    journey.server
      ..oneUseInvites.clear()
      ..groupInvites.add('abc')
      ..singleCommunityGuildId = '800';

    await journey.register();
    await journey.openShell();

    expect(journey.location, '/invite/abc');
    expect(await journey.lookUpInvite(), isA<InviteAcceptGroupDm>());
  });

  testWidgets('an expired invite still says so where every account joins one '
      'community', (WidgetTester tester) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.registerResult = null;
    journey.server
      ..oneUseInvites.clear()
      ..singleCommunityGuildId = '800';

    await journey.register();
    await journey.openShell();

    expect(journey.location, '/invite/abc');
    expect(await journey.lookUpInvite(), isA<InviteAcceptNotFound>());
  });

  testWidgets('registering works when the invite cannot be looked up', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.registerResult = null;
    journey.server.lookupFails = true;

    await journey.register();
    await journey.openShell();

    expect(journey.accounts.registerInvites, <String?>['abc']);
    expect(journey.location, '/invite/abc');
  });

  testWidgets('registering as a visitor keeps the invite to join with', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.registerResult = null;
    journey.server.entryMode = 'visit';

    await journey.register();
    await journey.openShell();

    expect(journey.location, '/invite/abc');
    expect(await journey.lookUpInvite(), isA<InviteAcceptGuild>());
  });

  testWidgets('a pasted invite survives a wrong password', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester);
    await journey.paste(_pastedInvite);
    journey.accounts.loginResults
      ..add(const AuthFailure('No.', kind: AuthFailureKind.invalidCredentials))
      ..add(Exception('offline'))
      ..add('user-1');

    await journey.signIn();
    await journey.signIn();
    await journey.signIn();
    await journey.openShell();

    expect(journey.accounts.loginResults, isEmpty);
    expect(journey.invitesOpened, <String>['/invite/abc']);
  });

  testWidgets('a pasted invite survives two-step sign-in', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester);
    await journey.paste(_pastedInvite);
    journey.accounts.loginResults.add(
      const LoginMfaRequired(
        MfaChallenge(ticket: 'ticket', totp: true, webauthn: false),
      ),
    );

    await journey.signIn();
    await journey.run(journey.accounts.save('user-1'));
    await journey.run(journey.login.completeMfa());
    await journey.openShell();

    expect(journey.invitesOpened, <String>['/invite/abc']);
  });

  testWidgets('a pasted invite survives browser sign-in', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester);
    await journey.paste(_pastedInvite);

    await journey.run(journey.login.signInWithBrowser());
    await journey.openShell();

    expect(journey.invitesOpened, <String>['/invite/abc']);
  });

  testWidgets('a pasted invite is not used on another server', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester);
    await journey.paste(_pastedInvite);
    const InstanceConfigSnapshot other = InstanceConfigSnapshot(
      apiBaseUrl: 'https://other.example/api',
      gatewayUrl: 'wss://other.example/gateway',
      displayDomain: 'other.example',
    );

    await journey.run(journey.accounts.save('user-other', instance: other));
    journey.container.invalidate(appStartupProvider);
    await journey.run(journey.container.read(appStartupProvider.future));
    expect(
      journey.container.read(activeInstanceProvider).apiBaseUrl,
      other.apiBaseUrl,
    );
    await journey.openShell();

    expect(journey.invitesOpened, isEmpty);
    expect(journey.container.read(pendingInviteCodeProvider), isNull);
  });

  testWidgets('an invite waiting for one account never opens for another', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(tester, link: 'party://invite/abc');
    journey.accounts.loginResults.add('user-1');
    await journey.signIn();

    await journey.run(journey.accounts.save('user-2'));
    await journey.run(journey.accounts.db.authSessionDao.markInvalid('user-1'));
    journey.container.invalidate(appStartupProvider);
    await journey.run(journey.container.read(appStartupProvider.future));
    await journey.openShell();

    expect(journey.container.read(currentUserIdProvider), 'user-2');
    expect(journey.location, '/channels/@me');
    expect(journey.invitesOpened, isEmpty);
  });

  testWidgets('a password reset link starts the signed-out app on its form', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(
      tester,
      link: 'party://reset?token=secret',
    );

    expect(journey.location, '/login');
    expect(journey.container.read(loginViewModelProvider).resetToken, 'secret');
  });

  testWidgets('a recovery link waits until the server is known', (
    WidgetTester tester,
  ) async {
    final _Journey journey = await _start(
      tester,
      link: 'party://recover#username=nova&key=secret',
      accountIdentity: 'username',
      wellKnownDelay: const Duration(seconds: 2),
    );
    expect(
      journey.container.read(loginViewModelProvider).showForgotPassword,
      isFalse,
    );

    await tester.pump(const Duration(seconds: 2));
    await journey.settle();

    expect(
      journey.container.read(loginViewModelProvider).showForgotPassword,
      isTrue,
    );
    expect(journey.login.takeRecoveryPrefill(), (
      login: 'nova',
      recoveryKey: 'secret',
    ));
  });
}
