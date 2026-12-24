// Family-provider overrides in this widget test do not need dependencies:
// the providers are not scoped.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_sidebar_icon_connect_bits_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_geo_provider.dart';
import 'package:fluxer_app/features/mature_content/utils/mature_access_utils.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_join_notice.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_slot.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import 'support/rejoin_fakes.dart';

const String _otherChannelId = 'vc-other';
const String _otherChannelName = 'duo';
const int _now = 1700000000000;

/// The same account in the same channel from another device (another
/// gateway session): the multi-device prompt's case.
VoiceState _otherDeviceInSquad() => const VoiceState(
  userId: kTestAccountUserId,
  channelId: kTestChannelId,
  guildId: kTestGuildId,
  connectionId: 'conn-other-device',
  sessionId: 'session-other-device',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    debugResetPartyGatewayNotReadyChannel();
    const MethodChannel permissionChannel = MethodChannel(
      'flutter.baseflow.com/permissions/methods',
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(permissionChannel, (MethodCall call) async {
          switch (call.method) {
            case 'checkPermissionStatus':
            case 'checkServiceStatus':
              return 1;
            case 'requestPermissions':
              return <int, int>{0: 1};
            default:
              return null;
          }
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(permissionChannel, null),
    );
  });

  group('partyWaitForGatewayReady', () {
    ProviderContainer containerFor(FakeConnectingGateway gateway) {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(gateway),
          gatewayReadyProvider.overrideWith(FakeGatewayReady.new),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    test('returns ready as soon as READY arrives', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = containerFor(
          FakeConnectingGateway(),
        );
        PartyGatewayWait? result;
        unawaited(partyWaitForGatewayReady(container).then((r) => result = r));
        async.elapse(const Duration(seconds: 2));
        expect(result, isNull);
        container.read(gatewayReadyProvider.notifier).setReady();
        async.flushMicrotasks();
        expect(result, PartyGatewayWait.ready);
      });
    });

    test('gives up after 20 s when the socket never connects', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = containerFor(
          FakeConnectingGateway(),
        );
        PartyGatewayWait? result;
        unawaited(partyWaitForGatewayReady(container).then((r) => result = r));
        async.elapse(const Duration(seconds: 19, milliseconds: 800));
        expect(result, isNull);
        async.elapse(const Duration(milliseconds: 400));
        expect(result, PartyGatewayWait.timedOut);
      });
    });

    test('allows 10 s for READY once the socket is connected', () {
      fakeAsync((FakeAsync async) {
        final FakeConnectingGateway gateway = FakeConnectingGateway();
        final ProviderContainer container = containerFor(gateway);
        PartyGatewayWait? result;
        unawaited(partyWaitForGatewayReady(container).then((r) => result = r));
        async.elapse(const Duration(seconds: 15));
        gateway.fakeState = GatewayState.connected;
        // Past the 20 s connect limit, but within 10 s of connecting.
        async.elapse(const Duration(seconds: 9));
        expect(result, isNull);
        async.elapse(const Duration(seconds: 2));
        expect(result, PartyGatewayWait.timedOut);
      });
    });

    test('asks a disconnected gateway to reconnect once', () {
      fakeAsync((FakeAsync async) {
        final FakeConnectingGateway gateway = FakeConnectingGateway(
          fakeState: GatewayState.disconnected,
        );
        final ProviderContainer container = containerFor(gateway);
        unawaited(partyWaitForGatewayReady(container));
        async.elapse(const Duration(seconds: 3));
        expect(gateway.reconnects, 1);
        container.read(gatewayReadyProvider.notifier).setReady();
        async.flushMicrotasks();
      });
    });

    test('ends with cancelled when asked to', () {
      fakeAsync((FakeAsync async) {
        final ProviderContainer container = containerFor(
          FakeConnectingGateway(),
        );
        final Completer<void> cancel = Completer<void>();
        PartyGatewayWait? result;
        unawaited(
          partyWaitForGatewayReady(
            container,
            cancelled: cancel.future,
          ).then((r) => result = r),
        );
        async.elapse(const Duration(seconds: 1));
        cancel.complete();
        async.flushMicrotasks();
        expect(result, PartyGatewayWait.cancelled);
      });
    });
  });

  group('partyJoinWhenGatewayReady and the account', () {
    late ProviderContainer container;
    late List<String?> joinedAs;

    Future<String> start() => partyJoinWhenGatewayReady<String>(
      container,
      channelId: kTestChannelId,
      channelName: kTestChannelName,
      join: () async {
        joinedAs.add(container.read(currentUserIdProvider));
        return 'joined';
      },
      onCancelled: 'cancelled',
      onTimedOut: () async => 'timedOut',
    );

    void setUser(String? id) {
      if (id == null) {
        container.invalidate(currentUserIdProvider);
      } else {
        container.read(currentUserIdProvider.notifier).set(id);
      }
    }

    setUp(() {
      joinedAs = <String?>[];
      container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(FakeConnectingGateway()),
          gatewayReadyProvider.overrideWith(FakeGatewayReady.new),
        ],
      );
      addTearDown(container.dispose);
    });

    for (final String? next in <String?>['account-b', null]) {
      test('a wait started as one account ends when the account becomes '
          '$next', () {
        fakeAsync((FakeAsync async) {
          setUser('account-a');
          String? result;
          unawaited(start().then((String r) => result = r));
          async.elapse(const Duration(seconds: 1));

          setUser(next);
          async.elapse(const Duration(seconds: 1));
          expect(result, 'cancelled');
          expect(container.read(partyPendingVoiceJoinProvider), isNull);

          container.read(gatewayReadyProvider.notifier).setReady();
          async.elapse(const Duration(seconds: 1));
          expect(joinedAs, isEmpty);
        });
      });
    }

    test('a switch in the same turn as READY joins nothing', () {
      fakeAsync((FakeAsync async) {
        setUser('account-a');
        String? result;
        unawaited(start().then((String r) => result = r));
        async.elapse(const Duration(seconds: 1));

        container.read(gatewayReadyProvider.notifier).setReady();
        container.read(gatewayReadyProvider);
        setUser('account-b');
        async.elapse(const Duration(seconds: 1));

        expect(result, 'cancelled');
        expect(joinedAs, isEmpty);
      });
    });

    test('a wait started before the account is known joins as the first '
        'account that loads', () {
      fakeAsync((FakeAsync async) {
        setUser(null);
        String? result;
        unawaited(start().then((String r) => result = r));
        async.elapse(const Duration(seconds: 1));
        setUser('account-a');
        async.elapse(const Duration(seconds: 1));
        container.read(gatewayReadyProvider.notifier).setReady();
        async.elapse(const Duration(seconds: 1));

        expect(result, 'joined');
        expect(joinedAs, <String?>['account-a']);
      });
    });
  });

  group('joinVoiceChannelWithConfirmation before READY', () {
    testWidgets('waits, shows the pending join, then joins exactly once', (
      WidgetTester tester,
    ) async {
      final _Harness h = await _Harness.pump(tester);
      final List<VoiceJoinResult> results = h.join(kTestChannelId);
      await tester.pump();
      await tester.pump();

      expect(
        find.text(testL10n.partyVoiceJoinPendingLabel(kTestChannelName)),
        findsOneWidget,
      );
      expect(find.text(testL10n.cancel), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      expect(h.session.joinedChannelIds, isEmpty);

      h.container.read(gatewayReadyProvider.notifier).setReady();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));

      expect(h.session.joinedChannelIds, <String>[kTestChannelId]);
      expect(results, <VoiceJoinResult>[VoiceJoinResult.succeeded]);
      expect(h.container.read(partyPendingVoiceJoinProvider), isNull);
      expect(
        find.text(testL10n.partyVoiceJoinPendingLabel(kTestChannelName)),
        findsNothing,
      );
      await h.dispose(tester);
    });

    testWidgets('a second request supersedes the first', (
      WidgetTester tester,
    ) async {
      final _Harness h = await _Harness.pump(tester);
      final List<VoiceJoinResult> first = h.join(kTestChannelId);
      await tester.pump(const Duration(seconds: 1));
      final List<VoiceJoinResult> second = h.join(_otherChannelId);
      await tester.pump();
      await tester.pump();

      expect(first, <VoiceJoinResult>[VoiceJoinResult.cancelled]);
      expect(
        find.text(testL10n.partyVoiceJoinPendingLabel(_otherChannelName)),
        findsOneWidget,
      );

      h.container.read(gatewayReadyProvider.notifier).setReady();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));

      expect(h.session.joinedChannelIds, <String>[_otherChannelId]);
      expect(second, <VoiceJoinResult>[VoiceJoinResult.succeeded]);
      await h.dispose(tester);
    });

    testWidgets('Cancel ends the wait with cancelled and joins nothing', (
      WidgetTester tester,
    ) async {
      final _Harness h = await _Harness.pump(tester);
      final List<VoiceJoinResult> results = h.join(kTestChannelId);
      await tester.pump();
      await tester.pump();

      await tester.tap(find.text(testL10n.cancel));
      await tester.pump();
      await tester.pump();

      expect(results, <VoiceJoinResult>[VoiceJoinResult.cancelled]);
      expect(h.container.read(partyPendingVoiceJoinProvider), isNull);

      h.container.read(gatewayReadyProvider.notifier).setReady();
      await tester.pump(const Duration(seconds: 1));
      expect(h.session.joinedChannelIds, isEmpty);
      await h.dispose(tester);
    });

    testWidgets('a timeout fails with the gateway error, naming the channel', (
      WidgetTester tester,
    ) async {
      final _Harness h = await _Harness.pump(tester);
      final List<VoiceJoinResult> results = h.join(kTestChannelId);
      await tester.pump();
      await tester.pump();

      await tester.pump(const Duration(seconds: 21));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final String message = testL10n.partyVoiceJoinGatewayNotReady(
        kTestChannelName,
      );
      expect(
        message,
        "Couldn't connect to the server in time, so you weren't put in "
        '#squad. Check your connection and try again.',
      );
      expect(
        h.container.read(voiceSessionProvider).errorMessage,
        kVoiceSessionErrorGatewayNotReady,
      );
      expect(
        kVoiceSessionErrorGatewayNotReady,
        isNot(kVoiceSessionErrorTimedOut),
      );
      expect(
        resolveVoiceSessionErrorMessage(
          kVoiceSessionErrorGatewayNotReady,
          testL10n,
        ),
        message,
      );
      // The existing join-failure modal shows it.
      expect(find.text(testL10n.voiceJoinFailedTitle), findsOneWidget);
      expect(find.text(message), findsOneWidget);
      expect(h.session.joinedChannelIds, isEmpty);
      expect(h.container.read(partyPendingVoiceJoinProvider), isNull);

      await tester.tap(find.text(testL10n.uiUnderstood).last);
      await tester.pumpAndSettle();
      expect(results, <VoiceJoinResult>[VoiceJoinResult.failed]);
      await h.dispose(tester);
    });

    for (final bool unattended in <bool>[true, false]) {
      testWidgets(
        unattended
            ? 'a full channel opens nothing behind a game'
            : 'a full channel says so after a click',
        (WidgetTester tester) async {
          final _Harness h = await _Harness.pump(tester, ready: true);
          h.session.connectError = kVoiceSessionErrorUserLimit;
          int asked = 0;
          final List<VoiceJoinResult> results = <VoiceJoinResult>[];
          unawaited(
            joinVoiceChannelWithConfirmation(
              ref: h.ref,
              guildId: kTestGuildId,
              channelId: kTestChannelId,
              context: h.context(),
              blockPrompt: unattended
                  ? () {
                      asked++;
                      return true;
                    }
                  : null,
            ).then(results.add),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));
          await tester.pump(const Duration(milliseconds: 300));

          expect(h.session.joinedChannelIds, <String>[kTestChannelId]);
          expect(asked, unattended ? 1 : 0);
          expect(
            find.text(testL10n.voiceJoinFailedTitle),
            unattended ? findsNothing : findsOneWidget,
          );
          if (!unattended) {
            await tester.tap(find.text(testL10n.uiUnderstood).last);
            await tester.pumpAndSettle();
          }
          expect(results, <VoiceJoinResult>[VoiceJoinResult.failed]);
          await h.dispose(tester);
        },
      );
    }

    testWidgets('keeps the indicator up, without Cancel, until the join '
        'returns', (WidgetTester tester) async {
      final _Harness h = await _Harness.pump(tester);
      final Completer<void> connect = Completer<void>();
      h.session.connectGate = connect;
      final List<VoiceJoinResult> results = h.join(kTestChannelId);
      await tester.pump();
      await tester.pump();

      h.container.read(gatewayReadyProvider.notifier).setReady();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));

      // READY arrived and the join is connecting, but has not returned.
      expect(h.session.joinedChannelIds, <String>[kTestChannelId]);
      expect(results, isEmpty);
      expect(h.container.read(partyPendingVoiceJoinProvider)?.connecting, true);
      expect(
        find.text(testL10n.partyVoiceJoinConnectingLabel(kTestChannelName)),
        findsOneWidget,
      );
      expect(
        find.text(testL10n.partyVoiceRejoinLabel(kTestChannelName)),
        findsNothing,
      );
      expect(find.text(testL10n.cancel), findsNothing);

      connect.complete();
      await tester.pump();
      await tester.pump();
      expect(results, <VoiceJoinResult>[VoiceJoinResult.succeeded]);
      expect(h.container.read(partyPendingVoiceJoinProvider), isNull);
      await h.dispose(tester);
    });

    testWidgets('a join from a widget gone by READY still asks about the '
        'other device', (WidgetTester tester) async {
      final _Harness h = await _Harness.pump(tester);
      h.addVoiceState(_otherDeviceInSquad());
      final List<VoiceJoinResult> results = h.join(
        kTestChannelId,
        fromEphemeralWidget: true,
      );
      await tester.pump();
      await tester.pump();
      // The widget that started the join was replaced while it waits.
      expect(h.ephemeralContext, isNull);

      h.container.read(gatewayReadyProvider.notifier).setReady();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();

      expect(find.text(testL10n.voiceConnectionConfirmTitle), findsWidgets);
      expect(results, isEmpty);
      expect(h.session.joinedChannelIds, isEmpty);
      await h.dispose(tester);
    });

    testWidgets('"Rejoin #channel" before READY asks about the other device '
        'after READY', (WidgetTester tester) async {
      final _Harness h = await _Harness.pump(tester, withRecord: true);
      h.addVoiceState(_otherDeviceInSquad());
      final Finder rejoin = find.text(
        testL10n.partyVoiceRejoinLabel(kTestChannelName),
      );
      expect(rejoin, findsOneWidget);
      await tester.tap(rejoin);
      for (int i = 0; i < 4; i++) {
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
        await tester.pump();
      }
      expect(
        find.text(testL10n.partyVoiceJoinPendingLabel(kTestChannelName)),
        findsOneWidget,
      );

      h.container.read(gatewayReadyProvider.notifier).setReady();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();

      expect(find.text(testL10n.voiceConnectionConfirmTitle), findsWidgets);
      expect(h.session.joinedChannelIds, isEmpty);
      await h.dispose(tester);
    });

    testWidgets('adds no notice where the rejoin slot shows the wait', (
      WidgetTester tester,
    ) async {
      final _Harness h = await _Harness.pump(tester);
      h.container.listen<void>(partyPendingJoinNoticeProvider, (_, _) {});
      h.join(kTestChannelId);
      await tester.pump();
      await tester.pump();
      expect(h.container.read(partyPendingVoiceJoinProvider), isNotNull);
      expect(h.container.read(toastProvider), isEmpty);
      h.container.read(partyPendingVoiceJoinProvider.notifier).cancel();
      await h.dispose(tester);
    });

    testWidgets('joins at once, with no pending state, when READY', (
      WidgetTester tester,
    ) async {
      final _Harness h = await _Harness.pump(tester, ready: true);
      final List<VoiceJoinResult> results = h.join(kTestChannelId);
      await tester.pump();
      expect(h.container.read(partyPendingVoiceJoinProvider), isNull);
      await tester.pump(const Duration(milliseconds: 300));
      expect(h.session.joinedChannelIds, <String>[kTestChannelId]);
      expect(results, <VoiceJoinResult>[VoiceJoinResult.succeeded]);
      await h.dispose(tester);
    });
  });
}

class _Harness {
  _Harness(this.container, this.session, this.context);

  final ProviderContainer container;
  final FakeVoiceSession session;
  final BuildContext Function() context;
  late WidgetRef ref;

  /// A widget shown only while no join waits, like the offer row that the
  /// pending row replaces; null while it is gone.
  BuildContext? ephemeralContext;

  static Future<_Harness> pump(
    WidgetTester tester, {
    bool ready = false,
    bool withRecord = false,
  }) async {
    final FluxerDatabase db = openTestDatabase();
    await tester.runAsync(() async {
      await seedSquadChannel(db);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: _otherChannelId,
          guildId: kTestGuildId,
          name: _otherChannelName,
        ),
      );
    });
    final FakeVoiceSession session = FakeVoiceSession();
    final FakeConnectingGateway gateway = FakeConnectingGateway();
    addTearDown(gateway.dispose);
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(db),
        currentUserIdProvider.overrideWithValue(kTestAccountUserId),
        gatewayConnectionProvider.overrideWithValue(gateway),
        gatewayReadyProvider.overrideWith(
          () => FakeGatewayReady(initial: ready),
        ),
        voiceSessionProvider.overrideWith(() => session),
        matureContentAgreementsProvider.overrideWith(_LoadedAgreements.new),
        channelListViewModelProvider.overrideWith(_NoOpChannelList.new),
        guildListViewModelProvider.overrideWith(_FakeGuildList.new),
        for (final String id in <String>[kTestChannelId, _otherChannelId])
          shouldShowMatureContentGateProvider(id).overrideWith((ref) => false),
        partyRejoinClockProvider.overrideWithValue(() => _now),
        // A join with a resolved channel reads the content policy, which
        // would otherwise look the location up over the network.
        matureGeoStatusProvider.overrideWith(
          (Ref ref) => Future<MatureGeoStatus>.value(MatureGeoStatus.none),
        ),
        channelSidebarIconConnectBitsProvider(
          kTestChannelId,
        ).overrideWith((Ref ref) => Future<int?>.value()),
      ],
    );
    addTearDown(container.dispose);
    if (withRecord) {
      container
          .read(partyLastVoiceChannelProvider.notifier)
          .remember(
            const LastVoiceChannel(
              guildId: kTestGuildId,
              channelId: kTestChannelId,
              channelName: kTestChannelName,
              guildName: kTestGuildName,
              connectedAtMs: _now - 3600000,
            ),
          );
    }
    late _Harness harness;
    BuildContext? buttonContext;
    harness = _Harness(container, session, () => buttonContext!);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          navigatorKey: rootNavigatorKey,
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Scaffold(
            body: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                harness.ref = ref;
                buttonContext = context;
                final bool waiting =
                    ref.watch(partyPendingVoiceJoinProvider) != null;
                harness.ephemeralContext = null;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    if (!waiting)
                      Builder(
                        builder: (BuildContext context) {
                          harness.ephemeralContext = context;
                          return const SizedBox(height: 1);
                        },
                      ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: SizedBox(
                        width: 320,
                        child: PartyVoiceRejoinSlot(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return harness;
  }

  List<VoiceJoinResult> join(
    String channelId, {
    bool fromEphemeralWidget = false,
  }) {
    final List<VoiceJoinResult> results = <VoiceJoinResult>[];
    unawaited(
      joinVoiceChannelWithConfirmation(
        ref: ref,
        guildId: kTestGuildId,
        channelId: channelId,
        context: fromEphemeralWidget ? ephemeralContext! : context(),
      ).then(results.add),
    );
    return results;
  }

  void addVoiceState(VoiceState state) {
    container
        .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
        .update(state);
  }

  Future<void> dispose(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 31));
  }
}

class _LoadedAgreements extends MatureContentAgreements {
  @override
  MatureContentAgreementsState build() =>
      const MatureContentAgreementsState(isLoaded: true);
}

class _NoOpChannelList extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: null,
    categories: [],
    selectedChannelId: null,
  );

  @override
  bool loadActiveGuild(String guildId) => true;
}

class _FakeGuildList extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[Guild(id: kTestGuildId, name: kTestGuildName)],
  );
}
