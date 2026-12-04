// Family-provider overrides in this widget test do not need dependencies:
// the providers are not scoped.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_sidebar_icon_connect_bits_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_settings.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_slot.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import 'support/rejoin_fakes.dart';

const int _now = 1700000000000;

const LastVoiceChannel _record = LastVoiceChannel(
  guildId: kTestGuildId,
  channelId: kTestChannelId,
  channelName: kTestChannelName,
  guildName: kTestGuildName,
  connectedAtMs: _now - 3600000,
);

typedef _Join = ({
  String guildId,
  String channelId,
  Channel? channel,
  bool skipConfirmation,
  bool Function()? blockPrompt,
});

class _SlotHarness {
  _SlotHarness(this.container, this.session, this.joins);

  final ProviderContainer container;
  final FakeVoiceSession session;
  final List<_Join> joins;
}

Future<_SlotHarness> _pumpSlot(
  WidgetTester tester, {
  LastVoiceChannel? record = _record,
  bool ready = true,
  bool rejoinOnLaunch = false,
  bool launchedAtLogin = false,
  bool seedChannel = true,
  int? connectBits,
  VoiceSessionState session = const VoiceSessionState(),
  WindowAttention attention = WindowAttention.focused,
}) async {
  final FluxerDatabase db = openTestDatabase();
  if (seedChannel) {
    await tester.runAsync(() => seedSquadChannel(db));
  }
  final FakeVoiceSession voice = FakeVoiceSession(session);
  final List<_Join> joins = <_Join>[];
  Future<VoiceJoinResult> join({
    required WidgetRef ref,
    required String guildId,
    required String channelId,
    BuildContext? context,
    Channel? channel,
    bool skipConfirmation = false,
    bool Function()? blockPrompt,
  }) async {
    joins.add((
      guildId: guildId,
      channelId: channelId,
      channel: channel,
      skipConfirmation: skipConfirmation,
      blockPrompt: blockPrompt,
    ));
    return VoiceJoinResult.succeeded;
  }

  final FakeConnectingGateway gateway = FakeConnectingGateway();
  addTearDown(gateway.dispose);
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(db),
      gatewayConnectionProvider.overrideWithValue(gateway),
      currentUserIdProvider.overrideWithValue(kTestAccountUserId),
      voiceSessionProvider.overrideWith(() => voice),
      gatewayReadyProvider.overrideWith(() => FakeGatewayReady(initial: ready)),
      partyRejoinClockProvider.overrideWithValue(() => _now),
      partyVoiceJoinerProvider.overrideWithValue(join),
      partyLaunchedAtLoginProvider.overrideWithValue(launchedAtLogin),
      rawWindowAttentionProvider.overrideWithValue(attention),
      channelSidebarIconConnectBitsProvider(
        kTestChannelId,
      ).overrideWith((Ref ref) => Future<int?>.value(connectBits)),
    ],
  );
  addTearDown(container.dispose);
  if (record != null) {
    container.read(partyLastVoiceChannelProvider.notifier).remember(record);
  }
  container
      .read(partySettingProvider(kPartyRejoinOnLaunch).notifier)
      .set(rejoinOnLaunch);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: pumpFluxerApp(
        child: const Scaffold(
          body: Align(
            alignment: Alignment.bottomLeft,
            child: SizedBox(width: 320, child: PartyVoiceRejoinSlot()),
          ),
        ),
      ),
    ),
  );
  await _settle(tester);
  return _SlotHarness(container, voice, joins);
}

Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 4; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
  }
}

final Finder _rejoinLabel = find.text(
  testL10n.partyVoiceRejoinLabel(kTestChannelName),
);

void main() {
  testWidgets('offers "Rejoin #channel" with the guild name after READY', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pumpSlot(tester);
    expect(_rejoinLabel, findsOneWidget);
    expect(find.text(kTestGuildName), findsOneWidget);
    expect(find.text(testL10n.partyVoiceRejoinWhenConnected), findsNothing);
    expect(
      find.bySemanticsLabel(
        testL10n.partyVoiceRejoinSemantics(kTestChannelName, kTestGuildName),
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('before READY it says it will rejoin when connected', (
    WidgetTester tester,
  ) async {
    final _SlotHarness h = await _pumpSlot(tester, ready: false);
    expect(_rejoinLabel, findsOneWidget);
    expect(find.text(testL10n.partyVoiceRejoinWhenConnected), findsOneWidget);
    h.container.read(gatewayReadyProvider.notifier).setReady();
    await tester.pump();
    expect(find.text(testL10n.partyVoiceRejoinWhenConnected), findsNothing);
    expect(find.text(kTestGuildName), findsOneWidget);
  });

  testWidgets('a waiting join shows "Joining #channel…" and Cancel', (
    WidgetTester tester,
  ) async {
    final _SlotHarness h = await _pumpSlot(tester, ready: false);
    h.container
        .read(partyPendingVoiceJoinProvider.notifier)
        .begin(channelId: kTestChannelId, channelName: kTestChannelName);
    await tester.pump();
    expect(_rejoinLabel, findsNothing);
    expect(
      find.text(testL10n.partyVoiceJoinPendingLabel(kTestChannelName)),
      findsOneWidget,
    );
    await tester.tap(find.text(testL10n.cancel));
    await _settle(tester);
    expect(h.container.read(partyPendingVoiceJoinProvider), isNull);
    expect(_rejoinLabel, findsOneWidget);
  });

  testWidgets('a waiting direct call has a generic label', (
    WidgetTester tester,
  ) async {
    final _SlotHarness h = await _pumpSlot(tester, record: null);
    h.container
        .read(partyPendingVoiceJoinProvider.notifier)
        .begin(channelId: 'dm-1');
    await tester.pump();
    expect(
      find.text(testL10n.partyVoiceJoinPendingLabelNoChannel),
      findsOneWidget,
    );
  });

  testWidgets('a tap joins the last channel through the join seam', (
    WidgetTester tester,
  ) async {
    final _SlotHarness h = await _pumpSlot(tester);
    await tester.tap(_rejoinLabel);
    await _settle(tester);
    expect(h.joins, hasLength(1));
    expect(h.joins.single.guildId, kTestGuildId);
    expect(h.joins.single.channelId, kTestChannelId);
    expect(h.joins.single.channel?.name, kTestChannelName);
    expect(
      h.joins.single.skipConfirmation,
      isFalse,
      reason: 'a click in the focused window keeps the confirmation sheet',
    );
  });

  testWidgets('a click is never taken for the global key: with the window '
      'not focused it still keeps every prompt', (WidgetTester tester) async {
    final _SlotHarness h = await _pumpSlot(
      tester,
      attention: WindowAttention.visibleUnfocused,
    );
    await tester.tap(_rejoinLabel);
    await _settle(tester);
    expect(h.joins, hasLength(1));
    expect(h.joins.single.skipConfirmation, isFalse);
    expect(h.joins.single.blockPrompt, isNull);
  });

  testWidgets('Dismiss hides the offer', (WidgetTester tester) async {
    final _SlotHarness h = await _pumpSlot(tester);
    await tester.tap(find.byTooltip(testL10n.partyVoiceRejoinDismiss));
    await tester.pump();
    expect(_rejoinLabel, findsNothing);
    expect(h.container.read(partyLastVoiceChannelProvider).dismissedAtMs, _now);
    expect(h.joins, isEmpty);
  });

  testWidgets('hidden in voice', (WidgetTester tester) async {
    await _pumpSlot(
      tester,
      session: const VoiceSessionState(
        isConnected: true,
        guildId: kTestGuildId,
        channelId: 'vc-elsewhere',
      ),
    );
    expect(_rejoinLabel, findsNothing);
  });

  testWidgets('hidden when the channel was deleted', (
    WidgetTester tester,
  ) async {
    await _pumpSlot(tester, seedChannel: false);
    expect(_rejoinLabel, findsNothing);
  });

  testWidgets('hidden without permission to connect', (
    WidgetTester tester,
  ) async {
    await _pumpSlot(tester, connectBits: Permission.viewChannel.value);
    expect(_rejoinLabel, findsNothing);
  });

  testWidgets('shown with permission to connect', (WidgetTester tester) async {
    await _pumpSlot(
      tester,
      connectBits: Permission.viewChannel.value | Permission.connect.value,
    );
    expect(_rejoinLabel, findsOneWidget);
  });

  testWidgets('a stale record is not offered', (WidgetTester tester) async {
    await _pumpSlot(
      tester,
      record: const LastVoiceChannel(
        guildId: kTestGuildId,
        channelId: kTestChannelId,
        channelName: kTestChannelName,
        guildName: kTestGuildName,
        connectedAtMs: _now - 8 * 24 * 3600000,
      ),
    );
    expect(_rejoinLabel, findsNothing);
  });

  group('rejoin on launch', () {
    testWidgets('never auto-joins with the setting off', (
      WidgetTester tester,
    ) async {
      final _SlotHarness h = await _pumpSlot(tester);
      await tester.pump(const Duration(seconds: 1));
      expect(h.joins, isEmpty);
    });

    testWidgets('not triggered when started with the computer', (
      WidgetTester tester,
    ) async {
      final _SlotHarness h = await _pumpSlot(
        tester,
        rejoinOnLaunch: true,
        launchedAtLogin: true,
      );
      await tester.pump(const Duration(seconds: 1));
      expect(h.joins, isEmpty);
    });

    testWidgets('before READY it waits visibly, then joins once', (
      WidgetTester tester,
    ) async {
      final _SlotHarness h = await _pumpSlot(
        tester,
        ready: false,
        rejoinOnLaunch: true,
      );
      expect(
        find.text(testL10n.partyVoiceJoinPendingLabel(kTestChannelName)),
        findsOneWidget,
      );
      expect(h.joins, isEmpty);

      h.container.read(gatewayReadyProvider.notifier).setReady();
      await tester.pump(const Duration(milliseconds: 300));
      await _settle(tester);
      expect(h.joins, hasLength(1));
      expect(h.joins.single.channelId, kTestChannelId);
      expect(h.container.read(partyPendingVoiceJoinProvider), isNull);
    });

    testWidgets('gives up quietly when the connection does not come up', (
      WidgetTester tester,
    ) async {
      final _SlotHarness h = await _pumpSlot(
        tester,
        ready: false,
        rejoinOnLaunch: true,
      );
      expect(h.container.read(partyPendingVoiceJoinProvider), isNotNull);

      await tester.pump(const Duration(seconds: 31));
      await _settle(tester);
      expect(h.joins, isEmpty);
      expect(h.container.read(partyPendingVoiceJoinProvider), isNull);
      // No error dialog for a join the player did not ask for just now;
      // the offer stays, still saying it will rejoin when connected.
      expect(find.text(testL10n.voiceJoinFailedTitle), findsNothing);
      expect(_rejoinLabel, findsOneWidget);
      expect(find.text(testL10n.partyVoiceRejoinWhenConnected), findsOneWidget);
    });

    testWidgets('triggered once on an interactive launch when on', (
      WidgetTester tester,
    ) async {
      final _SlotHarness h = await _pumpSlot(tester, rejoinOnLaunch: true);
      expect(h.joins, hasLength(1));
      expect(h.joins.single.channelId, kTestChannelId);

      // A remount of the user area in the same launch does not join again.
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: h.container,
          child: pumpFluxerApp(child: const SizedBox.shrink()),
        ),
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: h.container,
          child: pumpFluxerApp(
            child: const Scaffold(body: PartyVoiceRejoinSlot()),
          ),
        ),
      );
      await _settle(tester);
      expect(h.joins, hasLength(1));
    });
  });
}
