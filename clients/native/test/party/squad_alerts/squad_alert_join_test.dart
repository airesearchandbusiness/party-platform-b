import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Channel;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_binding.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_join.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_presenter.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import '../desktop_toasts/support/fake_windows_notifications.dart';
import '../voice_rejoin/support/rejoin_fakes.dart'
    show FakeGatewayReady, FakeVoiceSession;
import 'support/squad_alert_fakes.dart';

final DateTime _now = DateTime.utc(2026, 1, 1, 20);

const Channel _squad = Channel(
  id: kSquadId,
  guildId: kGuildId,
  name: 'squad',
  type: ChannelType.guildVoice,
);

Map<String, String> _payload({
  Duration age = const Duration(minutes: 1),
  String account = kSelf,
}) => squadJoinPayload(
  guildId: kGuildId,
  channelId: kSquadId,
  accountUserId: account,
  issuedAt: _now.subtract(age),
);

final Provider<Ref> _refProvider = Provider<Ref>((Ref ref) => ref);

/// The steps of a join, recorded.
class _Steps {
  Channel? channel = _squad;
  bool joinable = true;
  VoiceJoinResult result = VoiceJoinResult.succeeded;
  Completer<void>? gate;
  final List<String> log = <String>[];

  SquadJoinSteps get steps => SquadJoinSteps(
    loadChannel: (String id) async => channel,
    canJoin: (String id) async {
      await gate?.future;
      return joinable;
    },
    join: (Channel channel) async {
      log.add('join ${channel.id}');
      return result;
    },
    open:
        ({
          required String guildId,
          required String channelId,
          Channel? channel,
        }) => log.add('open $guildId/$channelId'),
  );
}

ProviderContainer _container(List<Override> overrides) {
  final ProviderContainer c = ProviderContainer(
    overrides: <Override>[
      instanceRuntimeConfigOverride(),
      appLocalizationsProvider.overrideWithValue(testL10n),
      squadAlertClockProvider.overrideWithValue(() => _now),
      streamerModeProvider.overrideWith(FakeStreamer.new),
      ...overrides,
    ],
  );
  addTearDown(c.dispose);
  c.read(currentUserIdProvider.notifier).set(kSelf);
  return c;
}

void main() {
  group('the Join button of a notification', () {
    late List<String> joins;

    ProviderContainer container({bool ready = true}) {
      joins = <String>[];
      return _container(<Override>[
        gatewayReadyProvider.overrideWith(
          () => FakeGatewayReady(initial: ready),
        ),
        squadJoinActionProvider.overrideWithValue(({
          required String guildId,
          required String channelId,
        }) async {
          joins.add('$guildId/$channelId');
        }),
      ]);
    }

    bool tap(ProviderContainer c, Map<String, String> payload) =>
        handlePartyNotificationTap(c.read(_refProvider), payload);

    Future<void> mountNavigator(WidgetTester tester) => tester.pumpWidget(
      MaterialApp(navigatorKey: rootNavigatorKey, home: const SizedBox()),
    );

    testWidgets('joins when everything is right', (WidgetTester tester) async {
      await mountNavigator(tester);
      final ProviderContainer c = container();
      for (final Duration age in <Duration>[
        Duration.zero,
        const Duration(minutes: 1),
        kSquadJoinMaxAge,
      ]) {
        expect(tap(c, _payload(age: age)), isTrue);
      }
      expect(joins, <String>[
        for (int i = 0; i < 3; i++) '$kGuildId/$kSquadId',
      ]);
    });

    testWidgets('leaves everything else to the usual path', (
      WidgetTester tester,
    ) async {
      await mountNavigator(tester);
      final ProviderContainer c = container();
      Map<String, String> without(String key) => _payload()..remove(key);
      final Map<String, Map<String, String>> cases =
          <String, Map<String, String>>{
            'too old': _payload(
              age: kSquadJoinMaxAge + const Duration(milliseconds: 1),
            ),
            'from the future': _payload(age: const Duration(milliseconds: -1)),
            'no time': without(kSquadIssuedAtKey),
            'unreadable time': _payload()..[kSquadIssuedAtKey] = 'soon',
            'another account': _payload(account: 'other'),
            'no account': without('target_user_id'),
            'no channel': without('channel_id'),
            'no server': without('guild_id'),
            'empty channel': _payload()..['channel_id'] = '',
          };
      for (final MapEntry<String, Map<String, String>> e in cases.entries) {
        expect(tap(c, e.value), isFalse, reason: e.key);
      }
      expect(tap(container(ready: false), _payload()), isFalse);
      expect(joins, isEmpty);
    });

    test('does not join before there is an app on screen', () {
      expect(tap(container(), _payload()), isFalse);
      expect(joins, isEmpty);
    });

    test('a click on the notification itself does not join', () {
      expect(
        tap(
          container(),
          squadAlertPayload(
            guildId: kGuildId,
            channelId: kSquadId,
            accountUserId: kSelf,
          ),
        ),
        isFalse,
      );
    });
  });

  group('the join', () {
    late _Steps steps;
    late FakeVoiceSession session;

    ProviderContainer container() {
      steps = _Steps();
      session = FakeVoiceSession();
      return _container(<Override>[
        voiceSessionProvider.overrideWith(() => session),
        squadJoinStepsProvider.overrideWithValue(steps.steps),
      ]);
    }

    Future<void> join(ProviderContainer c) =>
        c.read(squadJoinActionProvider)(guildId: kGuildId, channelId: kSquadId);

    List<String> toasts(ProviderContainer c) => <String>[
      for (final ToastEntry e in c.read(toastProvider)) e.toast.message,
    ];

    const String opened = 'open $kGuildId/$kSquadId';

    test('joins, then opens the channel', () async {
      final ProviderContainer c = container();
      await join(c);
      expect(steps.log, <String>['join $kSquadId', opened]);
      expect(toasts(c), isEmpty);
    });

    test('a cancelled join opens nothing', () async {
      final ProviderContainer c = container();
      steps.result = VoiceJoinResult.cancelled;
      await join(c);
      expect(steps.log, <String>['join $kSquadId']);
    });

    test('already there: only opens it', () async {
      final ProviderContainer c = container()..read(voiceSessionProvider);
      session.sessionState = const VoiceSessionState(
        isConnected: true,
        guildId: kGuildId,
        channelId: kSquadId,
      );
      await join(c);
      expect(steps.log, <String>[opened]);
    });

    test('not joinable or gone: opens it and says why', () async {
      final ProviderContainer c = container();
      steps.joinable = false;
      await join(c);
      expect(steps.log, <String>[opened]);
      expect(toasts(c), <String>["Can't join #squad right now"]);

      final ProviderContainer gone = container();
      steps.channel = null;
      await join(gone);
      expect(steps.log, <String>[opened]);
      expect(toasts(gone), <String>["Can't join that channel right now"]);
    });

    test('streamer mode keeps the channel name out of the toast', () async {
      final ProviderContainer c = container();
      (c.read(streamerModeProvider.notifier) as FakeStreamer).set(
        const StreamerModeState(manualEnabled: true),
      );
      steps.joinable = false;
      await join(c);
      expect(toasts(c), <String>["Can't join that channel right now"]);
    });

    test('one at a time, and a failure does not block the next', () async {
      final ProviderContainer c = container();
      steps.gate = Completer<void>();
      final Future<void> first = join(c);
      await join(c);
      steps.gate!.completeError(StateError('offline'));
      await first;
      expect(steps.log, <String>[opened]);

      steps
        ..gate = null
        ..log.clear();
      await join(c);
      expect(steps.log, <String>['join $kSquadId', opened]);
    });

    test('an account switch during the check stops it', () async {
      final ProviderContainer c = container();
      steps.gate = Completer<void>();
      final Future<void> pending = join(c);
      await Future<void>.delayed(Duration.zero);
      c.read(currentUserIdProvider.notifier).set('other');
      steps.gate!.complete();
      await pending;
      expect(steps.log, isEmpty);
    });
  });

  group('the real steps', () {
    late FluxerDatabase database;
    late SquadJoinSteps steps;
    late ProviderContainer c;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues(<String, Object>{});
      database = openTestDatabase();
      await database.guildDao.upsertServer(
        ServersCompanion.insert(id: kGuildId, name: 'Night Raid'),
      );
      for (final (String id, int? limit, String? overwrites)
          in <(String, int?, String?)>[
            (kSquadId, null, null),
            ('full', 1, null),
            (
              'closed',
              null,
              jsonEncode(<Map<String, Object>>[
                <String, Object>{
                  'id': kGuildId,
                  'type': 0,
                  'allow': '0',
                  'deny': '${Permission.connect.value}',
                },
              ]),
            ),
          ]) {
        await database.channelDao.upsertChannel(
          ChannelsCompanion.insert(
            id: id,
            guildId: kGuildId,
            name: id == kSquadId ? 'squad' : id,
            type: const Value<int>(2),
            userLimit: Value<int?>(limit),
            permissionOverwritesJson: Value<String?>(overwrites),
          ),
        );
      }
      await database.roleDao.upsertRoles(<RolesCompanion>[
        RolesCompanion.insert(
          id: kGuildId,
          guildId: kGuildId,
          name: '@everyone',
          permissions: Value<String>(
            '${Permission.connect.value | Permission.viewChannel.value}',
          ),
        ),
      ]);
      await database.memberDao.upsertMember(
        MembersCompanion.insert(userId: 'test-user', guildId: kGuildId),
      );
      c = ProviderContainer(
        retry: (_, _) => null,
        overrides: coreTestProviderOverrides(database: database),
      );
      addTearDown(c.dispose);
      steps = c.read(squadJoinStepsProvider);
    });

    test('load the channel from this device', () async {
      expect((await steps.loadChannel(kSquadId))?.name, 'squad');
      expect(await steps.loadChannel('unknown'), isNull);
    });

    test('ask whether the player may join', () async {
      c.read(voiceStatesMapProvider(kTestAccountUserId).notifier).updateBulk(
        <VoiceState>[voiceState(kAda, channelId: 'full')],
      );
      expect(await steps.canJoin(kSquadId), isTrue);
      expect(await steps.canJoin('unknown'), isFalse);
      expect(await steps.canJoin('full'), isFalse);
      expect(await steps.canJoin('closed'), isFalse);
    });

    test('join nothing while there is no app on screen', () async {
      expect(await steps.join(_squad), VoiceJoinResult.cancelled);
    });
  });

  group('the Windows notification', () {
    final FakeWindowsNotifications plugin = FakeWindowsNotifications();

    setUpAll(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      FlutterLocalNotificationsPlatform.instance = plugin;
    });
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      plugin.reset();
    });
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    final SquadDesktopAlert alert = SquadDesktopAlert(
      guildId: kGuildId,
      channelId: kSquadId,
      accountUserId: kSelf,
      title: 'Ada is in #squad',
      body: 'Night Raid',
      joinLabel: 'Join',
      issuedAt: _now,
    );

    test('has one silent Join button that reaches the tap handler', () async {
      final ProviderContainer c = _container(const <Override>[]);
      final LocalSquadAlertPresenter presenter = LocalSquadAlertPresenter(
        toasts: c.read(toastProvider.notifier),
      );
      final List<Map<String, dynamic>> taps = <Map<String, dynamic>>[];
      await LocalPushNotifications().ensureInitialized(
        onNotificationTap: (String? payload) =>
            taps.add(jsonDecode(payload!) as Map<String, dynamic>),
      );

      expect(await presenter.showDesktop(alert), isTrue);
      final FakeShown shown = plugin.shown.single;
      expect(shown.id, squadAlertNotificationId(kSquadId));
      expect(shown.title, 'Ada is in #squad');
      expect(shown.details?.audio?.isSilent, isTrue);
      expect(jsonDecode(shown.payload!), <String, String>{
        'channel_id': kSquadId,
        'guild_id': kGuildId,
        'target_user_id': kSelf,
      });
      final WindowsAction action = shown.details!.actions.single;
      expect(action.content, 'Join');
      final Map<String, String> joinPayload = _payload(age: Duration.zero);
      expect(jsonDecode(action.arguments), joinPayload);

      plugin.onResponse!(
        NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotificationAction,
          actionId: action.arguments,
          payload: action.arguments,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(taps, <Map<String, dynamic>>[joinPayload]);

      presenter.withdrawDesktop(kSquadId);
      await Future<void>.delayed(Duration.zero);
      expect(plugin.live, isEmpty);
    });

    test('a failed show says so', () async {
      plugin.failShows = true;
      final ProviderContainer c = _container(const <Override>[]);
      expect(
        await LocalSquadAlertPresenter(
          toasts: c.read(toastProvider.notifier),
        ).showDesktop(alert),
        isFalse,
      );
    });

    test('other notifications have no button and the same payload', () async {
      await LocalPushNotifications().showDesktopMessage(
        id: 7,
        title: 't',
        body: 'b',
        payload: const <String, String>{'channel_id': 'c'},
      );
      expect(plugin.shown.single.details?.actions, isEmpty);
      expect(jsonDecode(plugin.shown.single.payload!), <String, String>{
        'channel_id': 'c',
      });
    });
  });

  test('the toast has Join and can be taken back', () {
    final ProviderContainer c = _container(const <Override>[]);
    int joins = 0;
    final LocalSquadAlertPresenter presenter =
        LocalSquadAlertPresenter(toasts: c.read(toastProvider.notifier))
          ..showInApp(
            message: 'Ada is in #squad',
            joinLabel: 'Join',
            onJoin: () => joins++,
          );
    final ToastEntry entry = c.read(toastProvider).single;
    expect(entry.toast.duration, kSquadAlertToastDuration);
    expect(entry.toast.action?.label, 'Join');
    entry.toast.action!.onPressed();
    expect(joins, 1);
    presenter.hideInApp();
    expect(c.read(toastProvider).where((ToastEntry e) => e.isVisible), isEmpty);
  });

  test('tells another toast from its own', () {
    ProviderContainer c = _container(const <Override>[]);
    SquadAlertPresenter presenter = c.read(squadAlertPresenterProvider);
    expect(presenter.otherToastUp, isFalse);
    presenter.showInApp(message: 'Ada is in #squad', joinLabel: 'Join');
    expect(c.read(toastProvider).single.isVisible, isTrue);
    expect(presenter.otherToastUp, isFalse);

    c = _container(const <Override>[]);
    presenter = c.read(squadAlertPresenterProvider);
    c
        .read(toastProvider.notifier)
        .show(const FluxerToast(message: 'While in Game mode: 2 DMs'));
    expect(presenter.otherToastUp, isTrue);
  });
}
