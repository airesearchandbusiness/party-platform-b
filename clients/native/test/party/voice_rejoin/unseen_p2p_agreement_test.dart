import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_connect_failed_target.dart';
import 'package:fluxer_app/features/voice/providers/voice_p2p_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_needs_answer_notice.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import 'support/rejoin_fakes.dart';

class _Shown extends DesktopWindowShown {
  _Shown(this._shown);

  final bool? _shown;

  @override
  bool? build() => _shown;
}

class _Attention extends Notifier<WindowAttention> {
  @override
  WindowAttention build() => WindowAttention.focused;

  // ignore: use_setters_to_change_properties -- test control, not a property.
  void set(WindowAttention next) => state = next;
}

final NotifierProvider<_Attention, WindowAttention> _attention =
    NotifierProvider<_Attention, WindowAttention>(_Attention.new);

/// The server refuses a join that did not say yes to peer-to-peer; returns
/// how often the "needs an answer" cue played.
Future<({ProviderContainer container, int Function() cues})> _refuse(
  WidgetTester tester, {
  required WindowAttention attention,
  bool desktop = true,
  String? guildId = kTestGuildId,
}) async {
  final FluxerDatabase db = openTestDatabase();
  await tester.runAsync(() => seedSquadChannel(db));
  int cues = 0;
  final FakeVoiceSession session = FakeVoiceSession();
  final FakeConnectingGateway gateway = FakeConnectingGateway();
  addTearDown(gateway.dispose);
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(db),
      currentUserIdProvider.overrideWithValue(kTestAccountUserId),
      voiceSessionProvider.overrideWith(() => session),
      desktopWindowShownProvider.overrideWith(
        () => _Shown(desktop ? attention != WindowAttention.hidden : null),
      ),
      rawWindowAttentionProvider.overrideWith(
        (Ref ref) => ref.watch(_attention),
      ),
      gatewayConnectionProvider.overrideWithValue(gateway),
      gatewayReadyProvider.overrideWith(FakeGatewayReady.new),
      partyRejoinNeedsAnswerCueProvider.overrideWithValue(() => cues++),
    ],
  );
  addTearDown(container.dispose);
  container.read(_attention.notifier).set(attention);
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
        home: const Scaffold(),
      ),
    ),
  );
  container
    ..read(voiceP2pConsentRetryProvider)
    ..read(voiceSessionProvider);
  session.sessionState = VoiceSessionState(
    errorMessage: kVoiceSessionErrorP2pConsentRequired,
    connectFailedTarget: VoiceConnectFailedTarget(
      channelId: kTestChannelId,
      guildId: guildId,
    ),
  );
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 50)),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  return (container: container, cues: () => cues);
}

void main() {
  for (final WindowAttention attention in <WindowAttention>[
    WindowAttention.hidden,
    WindowAttention.visibleUnfocused,
  ]) {
    testWidgets('${attention.name}: no agreement opens behind a game, a '
        'notice waits', (WidgetTester tester) async {
      final result = await _refuse(tester, attention: attention);

      expect(find.text(testL10n.voiceP2pJoinTitle), findsNothing);
      expect(result.cues(), 1);
      expect(
        result.container
            .read(partyRejoinNeedsAnswerNoticeProvider)
            .waitingForFocus,
        isTrue,
      );
    });
  }

  testWidgets('Rejoin on the notice waits for the connection like any '
      'rejoin', (WidgetTester tester) async {
    final result = await _refuse(tester, attention: WindowAttention.hidden);
    final ProviderContainer container = result.container;

    container.read(_attention.notifier).set(WindowAttention.focused);
    await tester.pump(const Duration(seconds: 1));
    container.read(toastProvider).last.toast.action!.onPressed();
    await tester.pump();

    final pending = container.read(partyPendingVoiceJoinProvider);
    expect(pending?.channelId, kTestChannelId);
    expect(pending?.channelName, kTestChannelName);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 31));
  });

  for (final (
        String name,
        WindowAttention attention,
        bool desktop,
        String? guildId,
      )
      in <(String, WindowAttention, bool, String?)>[
        ('in the focused window', WindowAttention.focused, true, kTestGuildId),
        ('on a phone', WindowAttention.hidden, false, kTestGuildId),
        // No system-wide key starts one, so the player just clicked in Party.
        ('for a direct call', WindowAttention.visibleUnfocused, true, null),
      ]) {
    testWidgets('$name the agreement opens', (WidgetTester tester) async {
      final result = await _refuse(
        tester,
        attention: attention,
        desktop: desktop,
        guildId: guildId,
      );

      expect(find.text(testL10n.voiceP2pJoinTitle), findsOneWidget);
      expect(result.cues(), 0);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  }
}
