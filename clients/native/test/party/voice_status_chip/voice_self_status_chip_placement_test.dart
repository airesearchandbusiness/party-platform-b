import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_call_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_status.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/chip_test_support.dart';

class _Channels extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: Guild(id: kChipGuildId, name: 'Test Guild'),
    categories: <ChannelCategory>[
      ChannelCategory(
        id: kUncategorizedCategoryId,
        name: '',
        channels: <Channel>[
          Channel(
            id: kChipChannelId,
            guildId: kChipGuildId,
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
    guilds: <Guild>[Guild(id: kChipGuildId, name: 'Test Guild')],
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

typedef _Surface = ({String name, Widget widget, Finder steadyChild});

final List<_Surface> _surfaces = <_Surface>[
  (
    name: 'VoiceConnectionStatus',
    widget: const VoiceConnectionStatus(),
    steadyChild: find.text(testL10n.voiceInChat),
  ),
  (
    name: 'VoiceCallBar',
    widget: const VoiceCallBar(),
    steadyChild: find.text('Test Guild'),
  ),
  (
    name: 'VoiceDesktopControlBar',
    widget: const VoiceDesktopControlBar(),
    steadyChild: find.byType(VoiceHudControlButton).first,
  ),
];

Future<ChipTestSession> _pump(
  WidgetTester tester, {
  required VoiceSessionState state,
  required Widget child,
  bool canScreenShare = false,
  bool scroll = true,
}) async {
  final ChipTestSession session = ChipTestSession(state);
  await tester.pumpWidget(
    chipTestApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ...chipCallOverrides(session: session, keybinds: kPttBoundToT),
        voiceConnectionStatsProvider.overrideWithValue(
          const VoiceConnectionStats(currentLatencyMs: 45),
        ),
        voicePipOnSessionCallRouteProvider.overrideWithValue(true),
        channelByIdProvider(kChipChannelId).overrideWith(
          (Ref ref) => Stream<Channel?>.value(
            const Channel(
              id: kChipChannelId,
              guildId: kChipGuildId,
              name: 'general',
              type: ChannelType.guildVoice,
            ),
          ),
        ),
        channelListViewModelProvider.overrideWith(_Channels.new),
        guildListViewModelProvider.overrideWith(_Guilds.new),
        dmViewModelProvider.overrideWith(_Dms.new),
        activeSelfVoiceStateProvider.overrideWith((Ref ref) => null),
        screenShareCapabilityProvider.overrideWith(
          (Ref ref) => Future<bool>.value(canScreenShare),
        ),
      ],
      child: scroll ? SingleChildScrollView(child: child) : child,
    ),
  );
  await tester.pump();
  return session;
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
}

void main() {
  for (final _Surface surface in _surfaces) {
    group(surface.name, () {
      testWidgets('shows the chip in a call', (WidgetTester tester) async {
        await _pump(tester, state: kChipConnected, child: surface.widget);

        expect(
          find.descendant(
            of: find.byWidget(surface.widget),
            matching: find.byType(VoiceSelfStatusChip),
          ),
          findsOneWidget,
        );
        expect(
          find.text(testL10n.partyVoiceSelfStatusPushToTalk),
          findsOneWidget,
        );
        await _unmount(tester);
      });

      testWidgets('shows no chip outside a call', (WidgetTester tester) async {
        await _pump(
          tester,
          state: const VoiceSessionState(),
          child: surface.widget,
        );

        expect(find.byType(VoiceSelfStatusChip), findsNothing);
        expect(
          find.text(testL10n.partyVoiceSelfStatusPushToTalk),
          findsNothing,
        );
        await _unmount(tester);
      });

      testWidgets('the gate changes the chip without rebuilding the surface', (
        WidgetTester tester,
      ) async {
        await _pump(tester, state: kChipConnected, child: surface.widget);
        final Widget before = tester.widget(surface.steadyChild);

        ProviderScope.containerOf(
          tester.element(find.byWidget(surface.widget)),
        ).read(voiceTransmitHoldProvider.notifier).pressPushToTalk();
        await tester.pump();

        expect(find.text(testL10n.partyVoiceSelfStatusTalking), findsOneWidget);
        expect(identical(tester.widget(surface.steadyChild), before), isTrue);
        await _unmount(tester);
      });
    });
  }

  testWidgets('a session that ended takes the chip away', (
    WidgetTester tester,
  ) async {
    final ChipTestSession session = await _pump(
      tester,
      state: kChipConnected,
      child: const VoiceConnectionStatus(),
    );
    expect(find.byType(VoiceSelfStatusChip), findsOneWidget);

    session.set(const VoiceSessionState());
    await tester.pump();

    expect(find.byType(VoiceSelfStatusChip), findsNothing);
    await _unmount(tester);
  });

  testWidgets('the call bar keeps the chip through a session error that does '
      'not end the call', (WidgetTester tester) async {
    await _pump(
      tester,
      state: kChipConnected.copyWith(
        errorMessage: kVoiceSessionErrorScreenShareToggle,
      ),
      child: const VoiceCallBar(),
    );

    expect(find.byType(VoiceSelfStatusChip), findsOneWidget);
    expect(find.text(testL10n.partyVoiceSelfStatusPushToTalk), findsOneWidget);
    await _unmount(tester);
  });

  group('call screen control bar', () {
    for (final double width in <double>[360, 1024]) {
      testWidgets('at $width px the call buttons keep their size and the '
          'chip stays readable', (WidgetTester tester) async {
        tester.view.physicalSize = Size(width, 720);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await _pump(
          tester,
          state: kChipConnected,
          canScreenShare: true,
          scroll: false,
          child: const VoiceDesktopStage(child: SizedBox.expand()),
        );
        await tester.pump();

        final Finder mute = find.byType(VoiceHudControlButton).first;
        final Rect painted = tester.getRect(mute);
        expect(painted.width, greaterThanOrEqualTo(43.9), reason: '$painted');
        expect(painted.height, greaterThanOrEqualTo(43.9), reason: '$painted');

        final Finder label = find.descendant(
          of: find.byType(VoiceSelfStatusChip),
          matching: find.text(testL10n.partyVoiceSelfStatusPushToTalk),
        );
        expect(label, findsOneWidget);
        final double scale =
            tester.getRect(label).width / tester.getSize(label).width;
        final double fontSize = tester
            .renderObject<RenderParagraph>(label)
            .text
            .style!
            .fontSize!;
        expect(fontSize * scale, greaterThanOrEqualTo(13));

        // The chip sits above the bar, over the mute button, inside the
        // stage.
        final Rect chip = tester.getRect(
          find.byKey(const ValueKey<String>('voice-self-status-chip')),
        );
        expect(chip.bottom, lessThanOrEqualTo(painted.top));
        expect(chip.left, closeTo(painted.left - 6, 1.5));
        expect(chip.right, lessThanOrEqualTo(width));
        await _unmount(tester);
      });
    }
  });
}
