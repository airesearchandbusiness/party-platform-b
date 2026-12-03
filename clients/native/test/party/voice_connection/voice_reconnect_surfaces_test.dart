import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/call_status_overlay.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_call_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_status.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_signal_strength_icon.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_connection/voice_reconnect_indicator.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';

const String _guildId = 'guild-1';
const String _channelId = 'voice-1';

const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  guildId: _guildId,
  channelId: _channelId,
  activeConnectionId: 'conn-1',
);

/// LiveKit's full reconnect: isConnected stays true.
final VoiceSessionState _sdkReconnecting = _connected.copyWith(
  isReconnecting: true,
);

/// The app's own recovery, after it has created the replacement room.
final VoiceSessionState _appRecovering = _connected
    .copyWith(
      isConnecting: true,
      isConnected: false,
      isReconnecting: true,
      reconnectKind: VoiceReconnectKind.appRecovery,
    )
    .copyWith(isReconnecting: false);

class _Session extends VoiceSession {
  _Session(this._initial);

  final VoiceSessionState _initial;

  @override
  VoiceSessionState build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(VoiceSessionState next) => state = next;
}

class _Settings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();
}

class _Channels extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: Guild(id: _guildId, name: 'Test Guild'),
    categories: <ChannelCategory>[
      ChannelCategory(
        id: kUncategorizedCategoryId,
        name: '',
        channels: <Channel>[
          Channel(
            id: _channelId,
            guildId: _guildId,
            name: 'general',
            type: ChannelType.guildVoice,
          ),
        ],
      ),
    ],
    selectedChannelId: null,
  );
}

class _Guilds extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[Guild(id: _guildId, name: 'Test Guild')],
  );
}

class _Dms extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: [],
    friendsList: [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

Future<_Session> _pump(
  WidgetTester tester, {
  required VoiceSessionState session,
  required Widget child,
}) async {
  final _Session notifier = _Session(session);
  final FluxerDatabase db = openTestDatabase();
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(db),
        voiceSessionProvider.overrideWith(() => notifier),
        voiceConnectionStatsProvider.overrideWithValue(
          const VoiceConnectionStats(currentLatencyMs: 45),
        ),
        voiceSettingsProvider.overrideWith(_Settings.new),
        voicePipOnSessionCallRouteProvider.overrideWithValue(true),
        channelByIdProvider(_channelId).overrideWith(
          (Ref ref) => Stream<Channel?>.value(
            const Channel(
              id: _channelId,
              guildId: _guildId,
              name: 'general',
              type: ChannelType.guildVoice,
            ),
          ),
        ),
        channelListViewModelProvider.overrideWith(_Channels.new),
        guildListViewModelProvider.overrideWith(_Guilds.new),
        dmViewModelProvider.overrideWith(_Dms.new),
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pump();
  return notifier;
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
}

final Finder _phoneIcon = find.byWidgetPredicate(
  (Widget widget) =>
      widget is PhosphorIcon && widget.icon == PhosphorIconsBold.phone,
);

void main() {
  group('VoiceConnectionStatus', () {
    testWidgets('a settled call reads "In voice chat" with latency', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        session: _connected,
        child: const VoiceConnectionStatus(),
      );

      expect(find.text(testL10n.voiceInChat), findsOneWidget);
      expect(find.byType(VoiceSignalStrengthIcon), findsOneWidget);
      expect(find.byType(VoiceReconnectGlyph), findsNothing);
      await _unmount(tester);
    });

    testWidgets('an SDK reconnect reads "Reconnecting to voice" with the '
        'glyph and no latency icon', (WidgetTester tester) async {
      await _pump(
        tester,
        session: _sdkReconnecting,
        child: const VoiceConnectionStatus(),
      );

      expect(find.text(testL10n.voiceAnnounceReconnecting), findsOneWidget);
      expect(find.text(testL10n.voiceInChat), findsNothing);
      expect(find.byType(VoiceReconnectGlyph), findsOneWidget);
      expect(find.byType(VoiceSignalStrengthIcon), findsNothing);
      // Announced once: the glyph adds no second label.
      expect(
        find.bySemanticsLabel(testL10n.voiceAnnounceReconnecting),
        findsOneWidget,
      );
      await _unmount(tester);
    });

    testWidgets('the glyph sits in the latency slot, so the label does not '
        'move', (WidgetTester tester) async {
      final _Session session = await _pump(
        tester,
        session: _connected,
        child: const VoiceConnectionStatus(),
      );
      final double settledX = tester
          .getTopLeft(find.text(testL10n.voiceInChat))
          .dx;

      session.set(_sdkReconnecting);
      await tester.pump();

      expect(
        tester.getTopLeft(find.text(testL10n.voiceAnnounceReconnecting)).dx,
        settledX,
      );
      await _unmount(tester);
    });

    testWidgets('shows the attempt from the second one on', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        session: _sdkReconnecting.copyWith(
          reconnectKind: VoiceReconnectKind.sdkReconnecting,
          reconnectAttempt: 3,
        ),
        child: const VoiceConnectionStatus(),
      );

      expect(find.text(testL10n.partyVoiceReconnectAttempt(3)), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('the app recovery reads "Reconnecting to voice", not '
        '"Connecting"', (WidgetTester tester) async {
      await _pump(
        tester,
        session: _appRecovering,
        child: const VoiceConnectionStatus(),
      );

      expect(find.text(testL10n.voiceAnnounceReconnecting), findsOneWidget);
      expect(find.text(testL10n.voiceChannelStatusConnecting), findsNothing);
      expect(find.byType(VoiceReconnectGlyph), findsOneWidget);
      await _unmount(tester);
    });
  });

  group('VoiceCallBar', () {
    testWidgets('shows the phone for a settled call', (
      WidgetTester tester,
    ) async {
      await _pump(tester, session: _connected, child: const VoiceCallBar());

      expect(_phoneIcon, findsOneWidget);
      expect(find.byType(VoiceReconnectGlyph), findsNothing);
      await _unmount(tester);
    });

    testWidgets('swaps the phone for the reconnect glyph while dropped', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        session: _sdkReconnecting,
        child: const VoiceCallBar(),
      );

      expect(_phoneIcon, findsNothing);
      expect(find.byType(VoiceReconnectGlyph), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('says "Reconnecting to voice" in words while dropped', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        session: _sdkReconnecting.copyWith(
          reconnectKind: VoiceReconnectKind.sdkReconnecting,
          reconnectAttempt: 3,
        ),
        child: const VoiceCallBar(),
      );

      expect(find.text(testL10n.partyVoiceReconnectAttempt(3)), findsOneWidget);
      expect(find.text('Test Guild'), findsNothing);
      expect(find.text('general'), findsOneWidget, reason: 'the channel stays');
      await _unmount(tester);
    });

    testWidgets('the app recovery reads "Reconnecting to voice", not '
        '"Connecting", and keeps Leave', (WidgetTester tester) async {
      await _pump(tester, session: _appRecovering, child: const VoiceCallBar());

      expect(find.text(testL10n.voiceAnnounceReconnecting), findsOneWidget);
      expect(
        find.textContaining(testL10n.dmVoiceCallBarConnecting),
        findsNothing,
      );
      expect(find.text(testL10n.voiceChannelLeave), findsOneWidget);
      expect(find.byType(VoiceReconnectGlyph), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a settled call shows the guild name', (
      WidgetTester tester,
    ) async {
      await _pump(tester, session: _connected, child: const VoiceCallBar());

      expect(find.text('Test Guild'), findsOneWidget);
      expect(find.text(testL10n.voiceAnnounceReconnecting), findsNothing);
      await _unmount(tester);
    });
  });

  group('VoiceCallStatusOverlay', () {
    testWidgets('the pill says "Reconnecting to voice" while reconnecting', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        session: _sdkReconnecting,
        child: const VoiceCallStatusOverlay(
          channelId: _channelId,
          guildId: _guildId,
        ),
      );

      expect(find.text(testL10n.voiceAnnounceReconnecting), findsOneWidget);
      expect(find.text(testL10n.gatewayReconnectingToast), findsNothing);
      await _unmount(tester);
    });

    testWidgets('the pill keeps saying it through the app recovery', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        session: _appRecovering,
        child: const VoiceCallStatusOverlay(
          channelId: _channelId,
          guildId: _guildId,
        ),
      );

      expect(find.text(testL10n.voiceAnnounceReconnecting), findsOneWidget);
      expect(find.text(testL10n.voiceChannelStatusConnecting), findsNothing);
      await _unmount(tester);
    });
  });
}
