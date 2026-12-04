import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

/// Game mode switched on by the player (the switch, the indicator, the key).
const PartyBoolSetting kGameModeManual = PartyBoolSetting(
  'party_game_mode_on',
  defaultValue: false,
);

/// What Game mode still lets through.
const PartyEnumSetting<GameModeLetThrough> kGameModeLetThrough =
    PartyEnumSetting<GameModeLetThrough>(
      'party_game_mode_let_through',
      values: GameModeLetThrough.values,
      defaultValue: GameModeLetThrough.callsDmsMentions,
    );

/// Turn Game mode on automatically while connected to voice.
const PartyBoolSetting kGameModeAutoInVoice = PartyBoolSetting(
  'party_game_mode_auto_in_voice',
  defaultValue: false,
);

/// In streamer mode, still show a redacted notification for DMs and
/// @mentions of the player. On by default: a streamer behind a game would
/// otherwise miss a friend's DM entirely.
const PartyBoolSetting kStreamerBreakthrough = PartyBoolSetting(
  'party_streamer_dm_mention_alerts',
  defaultValue: true,
);

/// Why Game mode is on.
enum GameModeSource {
  /// The player turned it on.
  manual,

  /// The player is in voice and asked for Game mode while in voice.
  inVoice,

  /// A full-screen game has focus (written by the full-screen detector).
  fullScreen,
}

/// Automatic sources that other code reports, such as [GameModeSource.
/// fullScreen]. [GameModeSource.manual] and [GameModeSource.inVoice] are
/// derived from settings and voice state and are ignored here.
class GameModeAutoSources extends Notifier<Set<GameModeSource>> {
  @override
  Set<GameModeSource> build() => const <GameModeSource>{};

  /// Reports whether [source] currently applies.
  void setSource(GameModeSource source, {required bool active}) {
    if (source == GameModeSource.manual || source == GameModeSource.inVoice) {
      return;
    }
    if (state.contains(source) == active) {
      return;
    }
    state = Set<GameModeSource>.unmodifiable(<GameModeSource>{
      ...state.where((GameModeSource s) => s != source),
      if (active) source,
    });
  }
}

/// Automatic Game mode sources reported by detectors.
final NotifierProvider<GameModeAutoSources, Set<GameModeSource>>
gameModeAutoSourcesProvider =
    NotifierProvider<GameModeAutoSources, Set<GameModeSource>>(
      GameModeAutoSources.new,
      name: 'gameModeAutoSources',
    );

/// Whether Game mode is active, and why.
@immutable
class GameModeState {
  const GameModeState({
    this.sources = const <GameModeSource>{},
    this.pausedSources = const <GameModeSource>{},
  });

  /// Every source that currently applies, paused or not.
  final Set<GameModeSource> sources;

  /// Automatic sources the player turned off for now. A paused source counts
  /// again only after it has stopped applying once (for example after
  /// leaving voice and joining again).
  final Set<GameModeSource> pausedSources;

  /// Sources that keep Game mode on.
  Set<GameModeSource> get effectiveSources => sources.difference(pausedSources);

  bool get active => effectiveSources.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      other is GameModeState &&
      setEquals(other.sources, sources) &&
      setEquals(other.pausedSources, pausedSources);

  @override
  int get hashCode => Object.hash(
    Object.hashAllUnordered(sources),
    Object.hashAllUnordered(pausedSources),
  );

  @override
  String toString() =>
      'GameModeState(active: $active, sources: $sources, '
      'paused: $pausedSources)';
}

/// The voice channel the player is in, or null. A transport recovery
/// (LiveKit reconnecting after a network blip, or the app's own recovery
/// rejoining the call, including while it connects the replacement room)
/// keeps the channel: the player never left, so Game mode must neither
/// drop out for the blip nor treat the recovery as a new join. A recovery
/// that gives up leaves voice and ends both.
String? _voiceChannelOf(VoiceSessionState s) {
  final String? channelId = s.channelId;
  if (channelId == null || channelId.isEmpty) {
    return null;
  }
  return (s.isConnected ||
          s.isReconnecting ||
          effectiveVoiceReconnectKind(s) == VoiceReconnectKind.appRecovery)
      ? channelId
      : null;
}

/// Holds [GameModeState]; pauses survive rebuilds until their source stops.
class GameModeStateNotifier extends Notifier<GameModeState> {
  Set<GameModeSource> _paused = const <GameModeSource>{};

  /// The voice channel the player was in when they paused
  /// [GameModeSource.inVoice]. The pause ends on a real leave or a move to
  /// another channel, not on a reconnect to the same one.
  String? _pausedVoiceChannel;

  @override
  GameModeState build() {
    // Game mode is desktop only. On a phone the game is in front, so Party
    // is in the background and alerts arrive as push notifications, which
    // never read Game mode; and nothing can tell that a phone game is
    // running. A switch or "in voice" saved before the section became
    // desktop only must not keep it on with no way to turn it off.
    // The gate follows the settings form factor, not only the OS: a desktop
    // OS that starts in a small (phone-sized) window, or a LINUX_MOBILE
    // build, counts as mobile here, exactly as it hides every other
    // desktop-only settings section.
    if (currentPartySettingsPlatform != PartySettingsPlatform.desktop) {
      _paused = const <GameModeSource>{};
      _pausedVoiceChannel = null;
      return const GameModeState();
    }
    final bool manual = ref.watch(partySettingProvider(kGameModeManual));
    final bool autoInVoice = ref.watch(
      partySettingProvider(kGameModeAutoInVoice),
    );
    // Watched only while the switch is on, so Game mode never builds the
    // voice session on its own.
    final String? voiceChannel = autoInVoice
        ? ref.watch(voiceSessionProvider.select(_voiceChannelOf))
        : null;
    final Set<GameModeSource> sources =
        Set<GameModeSource>.unmodifiable(<GameModeSource>{
          if (manual) GameModeSource.manual,
          if (voiceChannel != null) GameModeSource.inVoice,
          ...ref.watch(gameModeAutoSourcesProvider),
        });
    // A pause lasts until its source stops applying once. For voice that
    // means leaving the channel the pause was set in.
    Set<GameModeSource> paused = _paused.intersection(sources);
    if (paused.contains(GameModeSource.inVoice) &&
        voiceChannel != _pausedVoiceChannel) {
      paused = paused.difference(<GameModeSource>{GameModeSource.inVoice});
    }
    if (!paused.contains(GameModeSource.inVoice)) {
      _pausedVoiceChannel = null;
    }
    _paused = Set<GameModeSource>.unmodifiable(paused);
    return GameModeState(sources: sources, pausedSources: _paused);
  }

  /// Pauses every automatic source that applies now. Manual is turned off
  /// through its setting instead.
  void pauseAutomaticSources() {
    final Set<GameModeSource> toPause = state.sources
        .where((GameModeSource s) => s != GameModeSource.manual)
        .toSet();
    if (toPause.difference(_paused).isEmpty) {
      return;
    }
    if (toPause.contains(GameModeSource.inVoice)) {
      _pausedVoiceChannel = _voiceChannelOf(ref.read(voiceSessionProvider));
    }
    _paused = Set<GameModeSource>.unmodifiable(<GameModeSource>{
      ..._paused,
      ...toPause,
    });
    state = GameModeState(sources: state.sources, pausedSources: _paused);
  }

  /// Ends every pause, so the automatic sources that still apply turn Game
  /// mode back on. Nothing is saved: they end as they would have without
  /// the pause (when the game closes, when the player leaves voice).
  void resumeAutomaticSources() {
    if (_paused.isEmpty) {
      return;
    }
    _paused = const <GameModeSource>{};
    _pausedVoiceChannel = null;
    state = GameModeState(sources: state.sources, pausedSources: _paused);
  }
}

/// Whether Game mode is on, and why. Read [GameModeState.active] for the
/// triage; change it through `gameModeControllerProvider`.
final NotifierProvider<GameModeStateNotifier, GameModeState>
gameModeStateProvider = NotifierProvider<GameModeStateNotifier, GameModeState>(
  GameModeStateNotifier.new,
  name: 'gameModeState',
);
