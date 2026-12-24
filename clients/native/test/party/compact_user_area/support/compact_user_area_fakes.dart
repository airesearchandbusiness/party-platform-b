// Fakes for the compact voice user area tests: an in-voice session that
// records the controls without running voice code, the names the status
// line jumps to, fixed link quality, and a router that records where a jump
// went. Built on the narrow shell's own fakes.
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:go_router/go_router.dart';

import '../../narrow_shell/support/narrow_shell_fakes.dart';
import '../../narrow_shell/support/user_area_fakes.dart';

const String kCompactTestGuildId = 'g1';
const String kCompactTestChannelId = 'voice-1';
const String kCompactTestChannelName = 'Lobby';
const String kCompactTestGuildName = 'Squad';

/// Connected to `Lobby / Squad`, on the connection the user area fakes
/// know ('conn-1').
const VoiceSessionState kCompactTestConnected = VoiceSessionState(
  isConnected: true,
  guildId: kCompactTestGuildId,
  channelId: kCompactTestChannelId,
  activeConnectionId: 'conn-1',
);

/// The same call while a dropped connection is being restored.
const VoiceSessionState kCompactTestRestoring = VoiceSessionState(
  isConnected: true,
  isReconnecting: true,
  reconnectKind: VoiceReconnectKind.sdkReconnecting,
  guildId: kCompactTestGuildId,
  channelId: kCompactTestChannelId,
  activeConnectionId: 'conn-1',
);

/// A voice session whose state the test sets; the controls only count.
class CompactTestVoiceSession extends VoiceSession {
  CompactTestVoiceSession([this._sessionState = kCompactTestConnected]);

  VoiceSessionState _sessionState;
  int muteToggles = 0;
  int deafenToggles = 0;
  int leaves = 0;

  @override
  VoiceSessionState build() => _sessionState;

  void setSession(VoiceSessionState next) {
    _sessionState = next;
    state = next;
  }

  @override
  Future<void> toggleSelfMute() async => muteToggles++;

  @override
  Future<void> toggleSelfDeafen() async => deafenToggles++;

  @override
  Future<void> leaveVoice({bool endCall = true}) async => leaves++;

  @override
  void updateViewerStreamKeys(List<String> viewerStreamKeys) {}
}

class _FakeChannelList extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: null,
    selectedChannelId: null,
    categories: <ChannelCategory>[
      ChannelCategory(
        id: 'cat1',
        name: 'Voice',
        channels: <Channel>[
          Channel(
            id: kCompactTestChannelId,
            guildId: kCompactTestGuildId,
            name: kCompactTestChannelName,
            type: ChannelType.guildVoice,
            parentId: 'cat1',
          ),
        ],
      ),
    ],
  );

  @override
  bool loadActiveGuild(String guildId) => true;
}

class _FakeGuildList extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[
      Guild(id: kCompactTestGuildId, name: kCompactTestGuildName),
    ],
  );
}

/// A fixed measured link, so the slot never starts the stats timer.
class FixedLinkQuality extends PartyLinkQualityNotifier {
  FixedLinkQuality([this._view = LinkQualityView.hidden]);

  final LinkQualityView _view;

  @override
  LinkQualityView build() => _view;
}

/// A router that records each location it is sent to and goes nowhere.
class RecordingRouter extends GoRouter {
  RecordingRouter() : super.routingConfig(routingConfig: _NoRoutes());

  final List<String> visited = <String>[];

  @override
  void go(String location, {Object? extra}) => visited.add(location);
}

class _NoRoutes extends ValueNotifier<RoutingConfig> {
  _NoRoutes()
    : super(
        RoutingConfig(
          routes: <RouteBase>[
            GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
          ],
        ),
      );
}

/// What the narrow shell with the real UserArea needs, in [session].
/// [selfAudio] replaces the resolved mute and deafen state when given.
List<Override> compactUserAreaOverrides({
  required CompactTestVoiceSession session,
  SelfAudioState? selfAudio,
  RecordingRouter? router,
  LinkQualityView linkQuality = LinkQualityView.hidden,
}) => <Override>[
  ...narrowShellOverrides(location: '/channels/g1/text'),
  ...userAreaOverrides(),
  voiceSessionProvider.overrideWith(() => session),
  channelListViewModelProvider.overrideWith(_FakeChannelList.new),
  guildListViewModelProvider.overrideWith(_FakeGuildList.new),
  partyLinkQualityProvider.overrideWith(() => FixedLinkQuality(linkQuality)),
  if (selfAudio != null) selfAudioStateProvider.overrideWithValue(selfAudio),
  if (router != null) fluxerRouterProvider.overrideWithValue(router),
];
