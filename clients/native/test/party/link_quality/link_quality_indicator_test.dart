import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show StatsReport;
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_status.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_signal_strength_icon.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_indicator.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

import '../../helpers/test_l10n.dart';

/// The Party tooltip keeps its message out of the semantics tree (the
/// Semantics label carries it), so find.byTooltip, which reads the
/// semantics tooltip, cannot see it.
Finder _partyTooltip(String message) => find.byWidgetPredicate(
  (Widget widget) => widget is Tooltip && widget.message == message,
);

const Key _fallbackKey = Key('upstream-fallback');

class _FixedLinkQuality extends PartyLinkQualityNotifier {
  _FixedLinkQuality(this._view);

  final LinkQualityView _view;

  @override
  LinkQualityView build() => _view;
}

class _FakeRoom implements PartyLinkRoomView {
  int reads = 0;

  @override
  ConnectionQuality get connectionQuality => ConnectionQuality.excellent;

  @override
  Future<List<StatsReport>?> readSenderStats() async {
    reads++;
    return <StatsReport>[
      StatsReport('OT1', 'outbound-rtp', 0, <dynamic, dynamic>{
        'kind': 'audio',
        'remoteId': 'RI1',
      }),
      StatsReport('RI1', 'remote-inbound-rtp', 0, <dynamic, dynamic>{
        'roundTripTime': 0.042,
      }),
    ];
  }
}

class _Foreground extends AppUiForeground {
  @override
  bool build() => true;
}

Widget _app({required List<Override> overrides, required Widget child}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

/// The real notifier over a fake room, with the setting at [settingOn].
List<Override> _liveOverrides(_FakeRoom room, {required bool settingOn}) =>
    <Override>[
      partyLinkRoomViewProvider.overrideWithValue(room),
      partyMeasuredLinkQualityEnabledProvider.overrideWithValue(settingOn),
      partyHiddenStatsPollingProvider.overrideWithValue(true),
      appUiForegroundProvider.overrideWith(_Foreground.new),
    ];

const Widget _indicator = PartyLinkQualityIndicator(
  fallback: SizedBox(key: _fallbackKey, width: 10, height: 10),
);

void main() {
  testWidgets('shows the fallback unchanged while hidden', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(
        overrides: <Override>[
          partyLinkQualityProvider.overrideWith(
            () => _FixedLinkQuality(LinkQualityView.hidden),
          ),
        ],
        child: _indicator,
      ),
    );
    expect(find.byKey(_fallbackKey), findsOneWidget);
    expect(find.byType(VoiceSignalStrengthIcon), findsNothing);
  });

  testWidgets('with no call the fallback shows and nothing is read', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(
        overrides: <Override>[
          voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
        ],
        child: _indicator,
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    expect(find.byKey(_fallbackKey), findsOneWidget);
  });

  testWidgets('with the setting off the fallback shows and nothing is read', (
    WidgetTester tester,
  ) async {
    final _FakeRoom room = _FakeRoom();
    await tester.pumpWidget(
      _app(
        overrides: _liveOverrides(room, settingOn: false),
        child: _indicator,
      ),
    );
    await tester.pump(const Duration(seconds: 5));
    expect(find.byKey(_fallbackKey), findsOneWidget);
    expect(room.reads, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('with the setting on a measured read replaces the fallback', (
    WidgetTester tester,
  ) async {
    final _FakeRoom room = _FakeRoom();
    await tester.pumpWidget(
      _app(overrides: _liveOverrides(room, settingOn: true), child: _indicator),
    );
    await tester.pump();
    await tester.pump();
    expect(room.reads, 1);
    expect(find.byKey(_fallbackKey), findsNothing);
    expect(_partyTooltip('Your connection: Good · 42 ms'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  const List<(LinkQualityLevel, VoiceLatencySignalTone, String)> levels =
      <(LinkQualityLevel, VoiceLatencySignalTone, String)>[
        (LinkQualityLevel.good, VoiceLatencySignalTone.green, 'Good'),
        (LinkQualityLevel.fair, VoiceLatencySignalTone.yellow, 'Fair'),
        (LinkQualityLevel.poor, VoiceLatencySignalTone.red, 'Poor'),
      ];
  for (final (LinkQualityLevel level, VoiceLatencySignalTone tone, String word)
      in levels) {
    testWidgets('$word shows its tone, tooltip and screen reader label', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await tester.pumpWidget(
        _app(
          overrides: <Override>[
            partyLinkQualityProvider.overrideWith(
              () => _FixedLinkQuality(LinkQualityView(level: level, rttMs: 42)),
            ),
          ],
          child: _indicator,
        ),
      );
      final String expected = 'Your connection: $word · 42 ms';
      expect(
        expected,
        testL10n.partyLinkQualityTooltip(
          word,
          testL10n.voiceConnectionLatencyMs(42),
        ),
      );
      expect(find.byKey(_fallbackKey), findsNothing);
      final VoiceSignalStrengthIcon icon = tester.widget(
        find.byType(VoiceSignalStrengthIcon),
      );
      expect(icon.tone, tone);
      expect(icon.size, 16);
      expect(_partyTooltip(expected), findsOneWidget);
      expect(find.bySemanticsLabel(expected), findsOneWidget);
      semantics.dispose();
    });
  }

  testWidgets('without a round trip the tooltip names the level only', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      _app(
        overrides: <Override>[
          partyLinkQualityProvider.overrideWith(
            () => _FixedLinkQuality(
              const LinkQualityView(level: LinkQualityLevel.poor),
            ),
          ),
        ],
        child: _indicator,
      ),
    );
    expect(_partyTooltip('Your connection: Poor'), findsOneWidget);
    expect(find.bySemanticsLabel('Your connection: Poor'), findsOneWidget);
    semantics.dispose();
  });

  group('call bar hook', () {
    List<Override> callBar(List<Override> extra) => <Override>[
      voiceSessionProvider.overrideWith(_ConnectedVoiceSession.new),
      voiceConnectionStatsProvider.overrideWithValue(
        const VoiceConnectionStats(currentLatencyMs: 45),
      ),
      voiceSettingsProvider.overrideWith(_FakeVoiceSettings.new),
      channelListViewModelProvider.overrideWith(_FakeChannelList.new),
      guildListViewModelProvider.overrideWith(_FakeGuildList.new),
      ...extra,
    ];

    testWidgets('setting off: the upstream Ping tooltip shows', (
      WidgetTester tester,
    ) async {
      final _FakeRoom room = _FakeRoom();
      await tester.pumpWidget(
        _app(
          overrides: callBar(_liveOverrides(room, settingOn: false)),
          child: const VoiceConnectionStatus(),
        ),
      );
      await tester.pump(const Duration(seconds: 3));
      expect(find.byTooltip('Ping: 45ms'), findsOneWidget);
      expect(room.reads, 0);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('a known level replaces the Ping tooltip', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(
          overrides: callBar(<Override>[
            partyLinkQualityProvider.overrideWith(
              () => _FixedLinkQuality(
                const LinkQualityView(
                  level: LinkQualityLevel.fair,
                  rttMs: 180,
                  measured: true,
                ),
              ),
            ),
          ]),
          child: const VoiceConnectionStatus(),
        ),
      );
      await tester.pump();
      expect(find.byTooltip('Ping: 45ms'), findsNothing);
      expect(_partyTooltip('Your connection: Fair · 180 ms'), findsOneWidget);
    });
  });
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _ConnectedVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    channelId: 'voice-1',
    guildId: 'guild-1',
    activeConnectionId: 'conn-1',
  );
}

class _FakeVoiceSettings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();
}

class _FakeChannelList extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: Guild(id: 'guild-1', name: 'Test Guild'),
    categories: <ChannelCategory>[
      ChannelCategory(
        id: kUncategorizedCategoryId,
        name: '',
        channels: <Channel>[
          Channel(
            id: 'voice-1',
            guildId: 'guild-1',
            name: 'general',
            type: ChannelType.guildVoice,
          ),
        ],
      ),
    ],
    selectedChannelId: null,
  );
}

class _FakeGuildList extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[Guild(id: 'guild-1', name: 'Test Guild')],
  );
}
