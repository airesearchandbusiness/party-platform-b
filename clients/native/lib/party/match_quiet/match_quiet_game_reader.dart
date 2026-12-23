import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/now_playing/now_playing_binding.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/now_playing/windows_process_identity.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';

/// The Windows reads that tell whether a game runs; null where Party cannot
/// see one. Shares the reads of "What I'm playing", not its switch.
final Provider<NowPlayingProbe?> matchQuietProbeProvider =
    Provider<NowPlayingProbe?>(
      (Ref ref) => ref.watch(nowPlayingProbeProvider),
      name: 'matchQuietProbe',
    );

/// Whether the exe called [exeName] is a game as far as this feature goes.
/// Uses the built-in list, not the player's own: hiding a game from friends
/// must not stop Party from seeing it close.
bool _isGame(String exeName) =>
    !kNowPlayingDefaultIgnored.contains(nowPlayingAppKey(exeName));

/// Looks for games. Never logs an exe path or a name: both tell what the
/// player plays.
class MatchQuietGameReader {
  MatchQuietGameReader(this._probe);

  final NowPlayingProbe _probe;

  /// Who the app in front is, kept while it stays in front, so a process
  /// that refuses to be read (anti-cheat) is not opened at every look.
  ({int pid, ProcessIdentity? identity})? _front;

  final Set<String> _logged = <String>{};

  /// One look, given the [games] already watched; null when it failed.
  GameReading? read(List<WatchedGame> games) {
    try {
      final Set<int> running = <int>{
        for (final WatchedGame game in games)
          if (game.exePath case final String path)
            if (_probe.running(game.pid, path)) game.pid,
      };
      return (inFront: _inFront(games, running), running: running);
    } on Object catch (error) {
      final String kind = '${error.runtimeType}';
      if (_logged.add(kind)) {
        talker.warning('[MatchQuiet] looking for a game failed: $kind');
      }
      return null;
    }
  }

  ({int pid, String? exePath})? _inFront(
    List<WatchedGame> games,
    Set<int> running,
  ) {
    final ForegroundProcessReading reading = _probe.foreground();
    final int? pid = reading.pid;
    if (!reading.fullScreen || pid == null) {
      _front = null;
      return null;
    }
    for (final WatchedGame game in games) {
      if (game.pid == pid && running.contains(pid)) {
        _front = null;
        return (pid: pid, exePath: game.exePath);
      }
    }
    ({int pid, ProcessIdentity? identity})? front = _front;
    if (front == null || front.pid != pid) {
      front = (pid: pid, identity: _probe.identity(pid));
      _front = front;
    }
    final ProcessIdentity? identity = front.identity;
    if (identity != null && !_isGame(identity.exeName)) {
      return null;
    }
    return (pid: pid, exePath: identity?.exePath);
  }
}
