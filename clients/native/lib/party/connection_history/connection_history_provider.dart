import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/connection_history/history_recorder.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

/// The connection history of this session, in memory only.
///
/// Its state is a snapshot, published when a call starts or ends, when
/// something happens and on [refresh], never per reading. An account switch,
/// a sign-out and switching the setting off drop everything, also while no
/// shell is mounted: Riverpod replays the missed change on the next read.
class ConnectionHistoryNotifier extends Notifier<ConnectionHistoryState> {
  CallRecorder? _recorder;

  /// Where the running call is. Kept only to tell calls apart; it never gets
  /// into a [CallHistory].
  String? _channelId;
  List<CallHistory> _finished = const <CallHistory>[];

  /// Nobody has watched the running call since [suspend]. Until [onSession]
  /// has told whether it still goes on, nothing else is taken in: that would
  /// count the unwatched time as part of a call that may be over.
  bool _suspended = false;
  bool _enabled = false;

  @override
  ConnectionHistoryState build() {
    final String? userId = ref.watch(currentUserIdProvider);
    final bool signedIn = ref.watch(authStateProvider);
    final bool on = ref.watch(partySettingProvider(kPartyConnectionHistory));
    _recorder = null;
    _channelId = null;
    _finished = const <CallHistory>[];
    _suspended = false;
    _enabled = userId != null && signedIn && on;
    return ConnectionHistoryState.empty;
  }

  void _publish(DateTime now) {
    final CallRecorder? recorder = _recorder;
    state = ConnectionHistoryState(
      calls: List<CallHistory>.unmodifiable(
        <CallHistory>[
          if (recorder != null)
            recorder.snapshot(_suspended ? recorder.lastObservedAt : now),
          ..._finished,
        ].take(kHistoryMaxCalls),
      ),
    );
  }

  /// Takes in what the voice session looks like. A call starts when it is
  /// first connected, lasts through every reconnect to the same channel and
  /// ends when the session leaves it.
  ///
  /// [callStartedAt] is the start the call timer shows, null when it has
  /// none. The record counts from there, so that both tell the same time in
  /// the call; what came before the record is not known.
  void onSession({
    required VoiceConnectionPhase phase,
    required String? channelId,
    required bool mesh,
    required bool server,
    DateTime? callStartedAt,
  }) {
    if (!_enabled) {
      return;
    }
    final DateTime now = clock.now();
    final CallRecorder? running = _recorder;
    final bool over =
        phase == VoiceConnectionPhase.idle ||
        phase == VoiceConnectionPhase.failed ||
        channelId != _channelId ||
        // Left and joined again while nobody watched.
        (_suspended &&
            running != null &&
            (callStartedAt?.isAfter(running.lastObservedAt) ?? false));
    bool changed = false;
    if (running != null && over) {
      // After a suspension nobody saw it end: it ends where it was last
      // seen, not now.
      running.end(_suspended ? running.lastObservedAt : now);
      _finished = <CallHistory>[
        running.snapshot(now),
        ..._finished.take(kHistoryMaxCalls - 1),
      ];
      _recorder = null;
      _channelId = null;
      changed = true;
    }
    _suspended = false;

    CallRecorder? recorder = _recorder;
    if (recorder == null &&
        phase == VoiceConnectionPhase.connected &&
        channelId != null) {
      recorder = _recorder = CallRecorder(startedAt: callStartedAt ?? now)
        ..advanceTo(now);
      _channelId = channelId;
      changed = true;
    }
    if (recorder != null) {
      recorder.onTransport(mesh: mesh, server: server);
      if (phase.isRestoring) {
        changed = changed || !recorder.isRestoring;
        recorder.onDropStart(now);
      } else if (phase == VoiceConnectionPhase.connected) {
        changed = changed || recorder.isRestoring;
        recorder.onDropEnd(now);
      } else if (!recorder.isRestoring) {
        // Joining the same channel anew: nothing is known meanwhile.
        recorder.markUnobserved(now);
      }
    }
    if (changed) {
      _publish(now);
    }
  }

  /// The running call while it is being watched.
  CallRecorder? get _watched => _suspended ? null : _recorder;

  void onServerMoved() {
    final CallRecorder? recorder = _watched;
    if (recorder != null) {
      final DateTime now = clock.now();
      recorder.onServerMoved(now);
      _publish(now);
    }
  }

  /// A device change of [kind] during a call.
  void onDevice(HistoryEventKind kind) {
    final CallRecorder? recorder = _watched;
    if (recorder != null) {
      final DateTime now = clock.now();
      recorder.onDevice(now, kind);
      _publish(now);
    }
  }

  void onSample(PartyLinkSample sample) =>
      _watched?.onSample(clock.now(), sample);

  void onRatings({
    required ConnectionQuality own,
    required int othersRated,
    required int othersPoor,
  }) => _watched?.onRatings(
    clock.now(),
    own: own,
    othersRated: othersRated,
    othersPoor: othersPoor,
  );

  /// Nobody feeds the running call from now on. Writes no provider state, so
  /// it can be called while a provider is disposed.
  void suspend() {
    _recorder?.markUnobserved(clock.now());
    _suspended = _recorder != null;
  }

  /// Brings the snapshot of the running call up to now.
  void refresh() {
    if (_recorder != null) {
      _publish(clock.now());
    }
  }

  /// Forgets the finished calls and what happened in the running one, which
  /// goes on: only its length stays.
  void clear() {
    final DateTime now = clock.now();
    _finished = const <CallHistory>[];
    _recorder = _recorder?.successor(now);
    _publish(now);
  }
}

final NotifierProvider<ConnectionHistoryNotifier, ConnectionHistoryState>
connectionHistoryProvider =
    NotifierProvider<ConnectionHistoryNotifier, ConnectionHistoryState>(
      ConnectionHistoryNotifier.new,
      name: 'connectionHistory',
    );
