import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/now_playing/now_playing_binding.dart';
import 'package:fluxer_app/party/now_playing/windows_process_identity.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../triage/support/triage_test_support.dart';

/// Eight in the evening, local time.
final DateTime kQuietTestStart = DateTime(2026, 3, 4, 20);

const MatchQuietTarget kGeneral = MatchQuietTarget(
  kind: MatchQuietKind.channel,
  id: 'c1',
  guildId: 'g1',
  name: 'general',
);
const MatchQuietTarget kGuild = MatchQuietTarget(
  kind: MatchQuietKind.guild,
  id: 'g1',
  name: 'Raiders',
);
const MatchQuietTarget kBob = MatchQuietTarget(
  kind: MatchQuietKind.dm,
  id: 'd1',
  name: 'Bob',
);
const MatchQuietTarget kSquad = MatchQuietTarget(
  kind: MatchQuietKind.groupDm,
  id: 'd2',
  name: 'Squad',
);

/// A quiet of [target] as the provider would make it.
MatchQuiet quietOf(
  MatchQuietTarget target, {
  bool game = true,
  DateTime? startedAt,
  DateTime? endsAt,
  bool gameSeen = false,
  MatchQuietHeld held = MatchQuietHeld.none,
}) {
  final DateTime from = startedAt ?? kQuietTestStart;
  return MatchQuiet(
    target: target,
    until: game ? const UntilGameEnds() : const UntilTime(),
    startedAt: from,
    endsAt:
        endsAt ??
        from.add(game ? kMatchQuietSafetyMax : const Duration(hours: 1)),
    gameSeen: gameSeen,
    held: held,
  );
}

MatchQuietState stateOf(
  List<MatchQuiet> quiets, {
  List<WatchedGame> games = const <WatchedGame>[],
  DateTime? goneSince,
}) => MatchQuietState(
  quiets: <String, MatchQuiet>{
    for (final MatchQuiet quiet in quiets) quiet.target.key: quiet,
  },
  games: games,
  goneSince: goneSince,
);

/// [triageMessage] with a server id, as the gateway sends it.
MessageCreated quietMessage(
  String id, {
  String channelId = 'c1',
  String? guildId = 'g1',
  bool isDm = false,
  List<String> mentions = const <String>[],
}) {
  final MessageCreated plain = triageMessage(
    id,
    channelId: channelId,
    isDm: isDm,
    mentions: mentions,
  );
  return MessageCreated(
    event: MessageCreateEvent(
      message: plain.event.message,
      guildId: isDm ? null : guildId,
    ),
    snapshot: plain.snapshot,
  );
}

/// Processes the test starts, stops and puts in front.
class FakeGameProbe {
  int? frontPid;
  final Map<int, ProcessIdentity?> identities = <int, ProcessIdentity?>{};
  final Set<int> runningPids = <int>{};
  int foregroundCalls = 0;
  int identityCalls = 0;
  Object? error;

  /// Total calls of any kind.
  int calls = 0;

  void start(int pid, String path) {
    identities[pid] = (
      exePath: path,
      exeName: exeNameFromPath(path),
      productName: null,
    );
    runningPids.add(pid);
    frontPid = pid;
  }

  /// A process that refuses to be read.
  void startUnreadable(int pid) {
    identities[pid] = null;
    runningPids.add(pid);
    frontPid = pid;
  }

  void exit(int pid) {
    runningPids.remove(pid);
    if (frontPid == pid) {
      frontPid = null;
    }
  }

  void _count() {
    calls++;
    if (error case final Object e) {
      // The test decides what goes wrong.
      // ignore: only_throw_errors
      throw e;
    }
  }

  late final NowPlayingProbe probe = (
    foreground: () {
      foregroundCalls++;
      _count();
      final int? pid = frontPid;
      return pid == null
          ? kNoForegroundProcessReading
          : (fullScreen: true, pid: pid);
    },
    identity: (int pid) {
      identityCalls++;
      _count();
      return identities[pid];
    },
    running: (int pid, String path) {
      _count();
      return runningPids.contains(pid) &&
          identities[pid]?.exePath.toLowerCase() == path.toLowerCase();
    },
  );
}

class _FakeTimer implements Timer {
  _FakeTimer(this.due, this.onDone);

  final DateTime due;
  final void Function() onDone;

  @override
  bool isActive = true;

  @override
  int tick = 0;

  @override
  void cancel() => isActive = false;
}

/// A clock and the one-shot timers that run on it.
class FakeQuietTime {
  DateTime now = kQuietTestStart;
  final List<_FakeTimer> _timers = <_FakeTimer>[];

  /// How many timers were ever started.
  int started = 0;

  int get active => _timers.where((_FakeTimer t) => t.isActive).length;

  DateTime clock() => now;

  Timer factory(Duration delay, void Function() onDone) {
    started++;
    final _FakeTimer timer = _FakeTimer(now.add(delay), onDone);
    _timers.add(timer);
    return timer;
  }

  /// Moves the clock on, running every timer when it is due.
  void elapse(Duration by) {
    final DateTime end = now.add(by);
    while (true) {
      final List<_FakeTimer> due =
          _timers
              .where((_FakeTimer t) => t.isActive && !t.due.isAfter(end))
              .toList()
            ..sort((_FakeTimer a, _FakeTimer b) => a.due.compareTo(b.due));
      if (due.isEmpty) {
        break;
      }
      final _FakeTimer next = due.first..isActive = false;
      if (next.due.isAfter(now)) {
        now = next.due;
      }
      next.onDone();
    }
    now = end;
    _timers.removeWhere((_FakeTimer t) => !t.isActive);
  }
}

/// Runs this test as if on a phone.
void useQuietTestPhone() {
  debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
  addTearDown(() => debugPartySettingsPlatformOverride = null);
}

/// The held counts of [target].
MatchQuietHeld heldOf(ProviderContainer container, MatchQuietTarget target) =>
    container.read(matchQuietProvider).quiets[target.key]!.held;
