import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart'
    show RTCRtpSender, StatsReport;
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_settings.dart';
import 'package:fluxer_app/party/link_quality/link_stats_parser.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:livekit_client/livekit_client.dart';

/// Time between two stats reads. The SDK already reads the same sender
/// every 2 seconds for its own monitor; reading faster would double the
/// cost for no gain.
const Duration kLinkQualityTick = Duration(seconds: 2);

/// How long one stats read may take before it counts as "no stats".
const Duration kLinkStatsReadTimeout = Duration(milliseconds: 1500);

/// What Party reads from a LiveKit call: the server's quality bucket for
/// the local participant and the raw stats of the microphone's sender.
abstract interface class PartyLinkRoomView {
  ConnectionQuality get connectionQuality;

  /// The audio sender's `getStats()` reports, or null when there is no
  /// published microphone or the read failed.
  Future<List<StatsReport>?> readSenderStats();
}

/// Reads a LiveKit [Room] through public API only.
@immutable
final class _LiveKitLinkRoomView implements PartyLinkRoomView {
  const _LiveKitLinkRoomView(this._room);

  final Room _room;

  @override
  ConnectionQuality get connectionQuality =>
      _room.localParticipant?.connectionQuality ?? ConnectionQuality.unknown;

  @override
  Future<List<StatsReport>?> readSenderStats() async {
    try {
      final LocalParticipant? participant = _room.localParticipant;
      if (participant == null) {
        return null;
      }
      // The microphone by its source, as the session's microphone gate
      // finds it (VoiceSessionNotifier._applyMicrophoneGate): screen-share
      // audio is a LocalAudioTrack too and must not be measured instead.
      final LocalTrack? local = participant
          .getTrackPublicationBySource(TrackSource.microphone)
          ?.track;
      final LocalAudioTrack? track = local is LocalAudioTrack ? local : null;
      final RTCRtpSender? sender = track?.sender;
      if (sender == null) {
        return null;
      }
      return await sender.getStats();
    } on Object catch (_) {
      return null;
    }
  }

  @override
  bool operator ==(Object other) =>
      other is _LiveKitLinkRoomView && identical(other._room, _room);

  @override
  int get hashCode => identityHashCode(_room);
}

/// The LiveKit call to measure, or null when there is none: not connected,
/// or a direct (mesh) call, which keeps the upstream estimate.
final Provider<PartyLinkRoomView?> partyLinkRoomViewProvider =
    Provider<PartyLinkRoomView?>((Ref ref) {
      final (Room? room, bool mesh, bool connected) = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) =>
              (s.liveKitRoom, s.mesh != null, s.isConnected),
        ),
      );
      if (room == null || mesh || !connected) {
        return null;
      }
      return _LiveKitLinkRoomView(room);
    }, name: 'partyLinkRoomView');

/// Whether measuring is allowed by the setting. Its own provider so tests
/// can drive the setting without a settings store.
final Provider<bool> partyMeasuredLinkQualityEnabledProvider = Provider<bool>(
  (Ref ref) => ref.watch(partySettingProvider(kPartyMeasuredLinkQuality)),
  name: 'partyMeasuredLinkQualityEnabled',
);

/// The measured quality of the player's own voice link.
@immutable
class LinkQualityView {
  const LinkQualityView({
    this.level = LinkQualityLevel.hidden,
    this.rttMs,
    this.lossPercent,
    this.jitterMs,
    this.measured = false,
    this.serverQuality = ConnectionQuality.unknown,
  });

  static const LinkQualityView hidden = LinkQualityView();

  final LinkQualityLevel level;
  final int? rttMs;
  final double? lossPercent;
  final double? jitterMs;

  /// Whether any number came from the sender's stats. False means [level]
  /// is the voice server's estimate alone.
  final bool measured;

  /// The voice server's own rating of the connection, shown next to the
  /// measured values so a Poor level from the server alone is explained.
  final ConnectionQuality serverQuality;

  @override
  bool operator ==(Object other) =>
      other is LinkQualityView &&
      other.level == level &&
      other.rttMs == rttMs &&
      other.lossPercent == lossPercent &&
      other.jitterMs == jitterMs &&
      other.measured == measured &&
      other.serverQuality == serverQuality;

  @override
  int get hashCode =>
      Object.hash(level, rttMs, lossPercent, jitterMs, measured, serverQuality);

  @override
  String toString() =>
      'LinkQualityView($level, rtt: $rttMs, loss: $lossPercent, '
      'jitter: $jitterMs, measured: $measured, server: $serverQuality)';
}

/// One reading of the player's own link, before the hysteresis and the
/// deduplication of the displayed [LinkQualityView].
@immutable
class PartyLinkSample {
  const PartyLinkSample({
    required this.level,
    this.rttMs,
    this.lossPercent,
    this.jitterMs,
    this.serverQuality = ConnectionQuality.unknown,
    this.sending,
  });

  /// The level this reading shows on its own.
  final LinkQualityLevel level;
  final int? rttMs;
  final double? lossPercent;
  final double? jitterMs;
  final ConnectionQuality serverQuality;

  /// Whether the microphone sent audio since the reading before; null when
  /// that cannot be told. While it did not, the round trip, loss and jitter
  /// are left over from the last receiver report.
  final bool? sending;
}

/// Hands every reading of [PartyLinkQualityNotifier] to whoever listens.
/// The displayed state cannot do that: equal states are not announced and
/// its level lags on purpose. Listening here starts no reading.
class PartyLinkSampleHub {
  final List<void Function(PartyLinkSample)> _listeners =
      <void Function(PartyLinkSample)>[];

  /// Calls [listener] for each reading until the returned callback is run.
  VoidCallback listen(void Function(PartyLinkSample) listener) {
    // Wrapped, so that adding the same function twice gives two entries.
    void entry(PartyLinkSample sample) => listener(sample);
    _listeners.add(entry);
    return () => _listeners.remove(entry);
  }

  void publish(PartyLinkSample sample) {
    for (final void Function(PartyLinkSample) listener in _listeners.toList(
      growable: false,
    )) {
      try {
        listener(sample);
      } on Object catch (error, stackTrace) {
        // The sampler feeds the signal icon: a listener must not stop it.
        talker.warning('[Party][LinkQuality] Listener', error, stackTrace);
      }
    }
  }
}

/// The hub of the one sampler. Kept alive: it holds only its listeners.
final Provider<PartyLinkSampleHub> partyLinkSampleHubProvider =
    Provider<PartyLinkSampleHub>(
      (Ref ref) => PartyLinkSampleHub(),
      name: 'partyLinkSampleHub',
    );

/// Whether audio packets left between two readings; null when a count is
/// missing or went down (a new sender).
bool? linkIsSending(LinkStatsSnapshot? prev, LinkStatsSnapshot? next) {
  final int? before = prev?.packetsSent;
  final int? now = next?.packetsSent;
  if (before == null || now == null || now < before) {
    return null;
  }
  return now > before;
}

/// Polls the microphone sender's stats while a LiveKit call is on screen.
///
/// Alive only while something listens to it: a widget that shows it, or the
/// connection history's shell binding. Gates, read in this order: a call
/// to measure ([partyLinkRoomViewProvider]), the setting, then the same
/// visibility gates as the upstream connection stats (foreground, and not
/// hidden with the resource saver on). Any gate closing stops the timer and
/// resets to [LinkQualityView.hidden].
class PartyLinkQualityNotifier extends Notifier<LinkQualityView> {
  Timer? _timer;

  /// True while a tick waits for its read, at most [kLinkStatsReadTimeout].
  bool _inFlight = false;

  /// The native read still running, which can outlive the tick's timeout,
  /// and the call it belongs to. No new native read starts on that call
  /// until it completes, so a stalled stats thread never piles up calls.
  (PartyLinkRoomView, Future<List<StatsReport>?>)? _nativeRead;
  DateTime? _lastReadAt;
  int _generation = 0;
  LinkStatsSnapshot? _previous;
  LinkQualityHysteresis _hysteresis = LinkQualityHysteresis.initial;

  @override
  LinkQualityView build() {
    final int generation = ++_generation;
    _timer?.cancel();
    _timer = null;
    _previous = null;
    _hysteresis = LinkQualityHysteresis.initial;
    ref.onDispose(() {
      _timer?.cancel();
      _timer = null;
      if (_generation == generation) {
        _generation++;
      }
    });

    final PartyLinkRoomView? view = ref.watch(partyLinkRoomViewProvider);
    if (view == null) {
      return LinkQualityView.hidden;
    }
    if (!ref.watch(partyMeasuredLinkQualityEnabledProvider)) {
      return LinkQualityView.hidden;
    }
    final bool visible =
        ref.watch(appUiForegroundProvider) &&
        ref.watch(partyHiddenStatsPollingProvider);
    if (!visible) {
      return LinkQualityView.hidden;
    }

    assert(
      kLinkQualityTick >= const Duration(seconds: 2),
      'Reading faster than the SDK monitor doubles the stats cost.',
    );
    _timer = Timer.periodic(
      kLinkQualityTick,
      (_) => unawaited(_tick(generation, view)),
    );
    final DateTime? last = _lastReadAt;
    if (last == null || clock.now().difference(last) >= kLinkQualityTick) {
      scheduleMicrotask(() => unawaited(_tick(generation, view)));
    }
    return LinkQualityView.hidden;
  }

  Future<void> _tick(int generation, PartyLinkRoomView view) async {
    if (_inFlight || generation != _generation) {
      return;
    }
    final (PartyLinkRoomView, Future<List<StatsReport>?>)? running =
        _nativeRead;
    if (running != null && running.$1 == view) {
      // The last native read has not come back yet: do not stack another
      // one on it. The level follows the voice server's rating meanwhile.
      _apply(view.connectionQuality, null);
      return;
    }
    _inFlight = true;
    _lastReadAt = clock.now();
    List<StatsReport>? reports;
    try {
      final Future<List<StatsReport>?> read = view.readSenderStats();
      final (PartyLinkRoomView, Future<List<StatsReport>?>) entry = (
        view,
        read,
      );
      _nativeRead = entry;
      unawaited(
        read.then<void>((_) {}, onError: (Object _) {}).whenComplete(() {
          if (identical(_nativeRead, entry)) {
            _nativeRead = null;
          }
        }),
      );
      reports = await read.timeout(kLinkStatsReadTimeout);
    } on Object catch (_) {
      reports = null;
    } finally {
      _inFlight = false;
    }
    if (generation != _generation || !ref.mounted) {
      return;
    }
    _apply(view.connectionQuality, reports);
  }

  void _apply(ConnectionQuality quality, List<StatsReport>? reports) {
    final LinkStatsSnapshot? snapshot = reports == null
        ? null
        : parseLinkStatsReports(reports);
    final LinkStatsSnapshot? previous = _previous;
    final double? loss = snapshot == null
        ? null
        : lossPercentBetween(previous, snapshot);
    _previous = snapshot;
    final int? rtt = snapshot?.rttMs?.round();
    final double? jitter = snapshot?.jitterMs;
    final LinkQualityLevel raw = rawLinkLevel(
      quality: quality,
      rttMs: rtt,
      lossPercent: loss,
      jitterMs: jitter,
    );
    _hysteresis = stepLinkLevel(
      _hysteresis,
      raw,
      immediate: quality == ConnectionQuality.lost,
    );
    final LinkQualityLevel level = _hysteresis.shown;
    state = level == LinkQualityLevel.hidden
        ? LinkQualityView.hidden
        : LinkQualityView(
            level: level,
            rttMs: rtt,
            lossPercent: loss,
            jitterMs: jitter,
            measured: rtt != null || loss != null || jitter != null,
            serverQuality: quality,
          );
    ref
        .read(partyLinkSampleHubProvider)
        .publish(
          PartyLinkSample(
            level: raw,
            rttMs: rtt,
            lossPercent: loss,
            jitterMs: jitter,
            serverQuality: quality,
            sending: linkIsSending(previous, snapshot),
          ),
        );
  }
}

/// The measured link quality; see [PartyLinkQualityNotifier].
final NotifierProvider<PartyLinkQualityNotifier, LinkQualityView>
partyLinkQualityProvider =
    NotifierProvider.autoDispose<PartyLinkQualityNotifier, LinkQualityView>(
      PartyLinkQualityNotifier.new,
      name: 'partyLinkQuality',
    );
