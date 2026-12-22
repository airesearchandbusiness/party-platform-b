import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_context_menu.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_menu_data.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_menu_capabilities.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_keep.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_settings.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

VoiceParticipantMenuCapabilities _capabilities({
  bool stream = true,
  bool own = false,
  bool watching = true,
}) => VoiceParticipantMenuCapabilities(
  isCurrentUser: false,
  canFocus: true,
  isFocused: false,
  showSelfMute: false,
  showSelfDeafen: false,
  showCommunityMute: false,
  showCommunityDeafen: false,
  showDisconnect: false,
  isSelfMuted: false,
  isSelfDeafened: false,
  isCommunityMuted: false,
  isCommunityDeafened: false,
  isScreenShareTile: stream,
  isOwnScreenShare: own,
  isWatching: watching,
  showVolume: false,
  volumePercent: 100,
  isLocallyMuted: false,
  showStreamControls: false,
  streamVolumePercent: 100,
  isStreamMuted: false,
  showDisplayPreferences: false,
  prioritizeSpeakingParticipants: false,
);

/// Builds the real groups for the current pump.
Future<(ProviderContainer, List<VoiceParticipantMenuGroup> Function())> _pump(
  WidgetTester tester, {
  required VoiceParticipantMenuCapabilities capabilities,
  required FluxerDatabase database,
  bool windows = true,
}) async {
  late List<VoiceParticipantMenuGroup> groups;
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(database),
        partyHiddenBudgetInVoiceProvider.overrideWithValue(true),
        osQuietProbeProvider.overrideWithValue(
          windows ? () => const OsQuietSample() : null,
        ),
        guildUserDisplayFromDbProvider.overrideWith(
          (Ref ref, (String, String?) args) =>
              const AsyncValue<GuildUserDisplay?>.data(null),
        ),
      ],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) {
          groups = VoiceParticipantContextMenu.buildGroups(
            ref: ref,
            context: context,
            target: VoiceParticipantMenuTarget(
              participant: const VoiceChannelParticipantData(
                userId: 'streamer',
                voice: VoiceState(
                  userId: 'streamer',
                  channelId: 'voice-1',
                  connectionId: 'c1',
                  selfStream: true,
                ),
              ),
              tileId: 'tile',
              channelId: 'voice-1',
              tileSource: capabilities.isScreenShareTile
                  ? VoiceParticipantTileSource.screenShare
                  : VoiceParticipantTileSource.camera,
            ),
            capabilities: capabilities,
            l10n: testL10n,
            close: () {},
          );
          return Material(
            child: ListView(
              children: VoiceParticipantContextMenu.buildDesktopItems(
                groups: groups,
              ),
            ),
          );
        },
      ),
    ),
  );
  await tester.pump();
  return (
    ProviderScope.containerOf(tester.element(find.byType(ListView))),
    () => groups,
  );
}

List<String> _labels(VoiceParticipantMenuGroup group) => <String>[
  for (final VoiceParticipantMenuEntry entry in group.entries)
    switch (entry) {
      VoiceParticipantMenuActionEntry(:final String label) => label,
      VoiceParticipantMenuCheckboxEntry(:final String label) => label,
      VoiceParticipantMenuVolumeEntry(:final String label) => label,
    },
];

bool _hasKeep(List<VoiceParticipantMenuGroup> groups) =>
    groups.expand(_labels).contains(testL10n.partyStreamSaverKeepLabel);

void main() {
  // One for the whole test: some pump more than one menu.
  late FluxerDatabase database;
  setUp(() => database = openTestDatabase());

  testWidgets('sits alone in the group before Report and toggles in place', (
    WidgetTester tester,
  ) async {
    final (
      ProviderContainer c,
      List<VoiceParticipantMenuGroup> Function() groups,
    ) = await _pump(
      tester,
      capabilities: _capabilities(),
      database: database,
    );
    expect(_labels(groups().last), <String>[
      testL10n.voiceParticipantMenuReport,
    ]);
    expect(_labels(groups()[groups().length - 2]), <String>[
      testL10n.partyStreamSaverKeepLabel,
    ]);

    bool checked() =>
        (groups()[groups().length - 2].entries.single
                as VoiceParticipantMenuCheckboxEntry)
            .isChecked;
    expect(checked(), isFalse);
    await tester.tap(find.text(testL10n.partyStreamSaverKeepLabel));
    await tester.pump();
    expect(c.read(partyKeepStreamProvider), <String>{'streamer'});
    expect(checked(), isTrue);
    await tester.tap(find.text(testL10n.partyStreamSaverKeepLabel));
    await tester.pump();
    expect(c.read(partyKeepStreamProvider), isEmpty);
    expect(checked(), isFalse);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('absent on any other tile and without a detector', (
    WidgetTester tester,
  ) async {
    for (final (VoiceParticipantMenuCapabilities capabilities, bool windows)
        in <(VoiceParticipantMenuCapabilities, bool)>[
          (_capabilities(stream: false), true),
          (_capabilities(own: true), true),
          (_capabilities(watching: false), true),
          (_capabilities(), false),
        ]) {
      final (
        _,
        List<VoiceParticipantMenuGroup> Function() groups,
      ) = await _pump(
        tester,
        capabilities: capabilities,
        database: database,
        windows: windows,
      );
      expect(_hasKeep(groups()), isFalse);
      expect(_labels(groups().last), <String>[
        testL10n.voiceParticipantMenuReport,
      ]);
      await releaseTestWidgetTree(tester);
    }
  });

  testWidgets('absent while the saver or the detection is off', (
    WidgetTester tester,
  ) async {
    final (
      ProviderContainer c,
      List<VoiceParticipantMenuGroup> Function() groups,
    ) = await _pump(
      tester,
      capabilities: _capabilities(),
      database: database,
    );
    for (final PartyBoolSetting setting in <PartyBoolSetting>[
      kPauseVideoUnderGame,
      kGameModeAutoFullScreen,
    ]) {
      expect(_hasKeep(groups()), isTrue);
      c.read(partySettingProvider(setting).notifier).set(false);
      await tester.pump();
      expect(_hasKeep(groups()), isFalse, reason: setting.name);
      c.read(partySettingProvider(setting).notifier).set(true);
      await tester.pump();
    }
    await releaseTestWidgetTree(tester);
  });
}
