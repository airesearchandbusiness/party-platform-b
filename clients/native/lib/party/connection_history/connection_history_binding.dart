import 'dart:async';

import 'package:flutter/foundation.dart' show VoidCallback;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/call_time/call_clock.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/connection_history/call_rating_source.dart';
import 'package:fluxer_app/party/connection_history/connection_history_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:livekit_client/livekit_client.dart'
    show ConnectionQuality, Room;

/// Feeds the connection history. Registered in `partyShellBindings`.
///
/// It has to be autoDispose. A kept-alive provider that loses its last
/// listener only pauses what it listens to: the link sampler would then be
/// neither disposed nor rebuilt, and its timer would go on reading an old
/// room while a loading or reconnecting page has the shell unmounted.
///
/// Signed out or with the setting off it listens to nothing else.
final Provider<void> connectionHistoryBindingProvider =
    Provider.autoDispose<void>((Ref ref) {
      _HistoryFeeder? feeder;
      ref.onDispose(() => feeder?.dispose());
      try {
        final String? userId = ref.watch(currentUserIdProvider);
        final bool signedIn = ref.watch(authStateProvider);
        final bool on = ref.watch(
          partySettingProvider(kPartyConnectionHistory),
        );
        if (userId == null || !signedIn || !on) {
          // Nobody listens to the store now, so it would keep what it has
          // until somebody opens the history. Reading it drops that at once.
          ref.read(connectionHistoryProvider);
          return;
        }
        feeder = _HistoryFeeder(ref);
        // ignore: cascade_invocations -- a failure half way must be undone
        feeder.start();
      } on Object catch (error, stackTrace) {
        // Optional: a bug here must not break the shell.
        feeder?.dispose();
        talker.warning('[Party][History] Unavailable', error, stackTrace);
      }
    }, name: 'connectionHistoryBinding');

/// The parts of the voice session a call record depends on.
typedef _Session = ({
  VoiceConnectionPhase phase,
  bool regionSwap,
  Room? room,
  String? channelId,
  bool mesh,
});

_Session _sessionOf(VoiceSessionState s) => (
  phase: voiceConnectionPhaseOf(s),
  regionSwap: s.reconnectKind == VoiceReconnectKind.regionSwap,
  room: s.liveKitRoom,
  channelId: s.channelId,
  mesh: s.mesh != null,
);

class _HistoryFeeder {
  _HistoryFeeder(this._ref)
    : _store = _ref.read(connectionHistoryProvider.notifier);

  final Ref _ref;
  final ConnectionHistoryNotifier _store;

  CallRatingSource? _source;
  StreamSubscription<void>? _ratingChanges;
  VoidCallback? _stopSamples;
  bool _disposed = false;

  void start() {
    // The value is not used. Listening keeps the store's own gates active,
    // so what it drops is dropped at once.
    _listen(connectionHistoryProvider, (_, _) {});
    // Nor is this one: the call timer stays right only while followed.
    _listen(partyCallClockProvider, (_, _) {});
    // Nor is this one: it keeps the one sampler alive while its icon is not
    // on screen. It has no timer outside a server call.
    _listen(partyLinkQualityProvider, (_, _) {});
    _stopSamples = _ref
        .read(partyLinkSampleHubProvider)
        .listen(
          (PartyLinkSample sample) => _guarded(() {
            _readRatings();
            _store.onSample(sample);
          }),
        );
    _listen(voiceSessionProvider.select(_sessionOf), _onSession);
    _listen(
      callRatingSourceProvider,
      (_, CallRatingSource? source) => _followRatings(source),
      fireImmediately: true,
    );
    _listen(audioDeviceNoticesProvider, (_, DeviceNotice? notice) {
      // The kind only: a notice also carries device names and ids.
      final DeviceNoticeKind? kind = notice?.kind;
      if (kind != null) {
        _store.onDevice(_eventFor(kind));
      }
    });
    _listen(
      voiceSettingsProvider.select(
        (VoiceSettingsState s) => (s.inputDeviceId, s.outputDeviceId),
      ),
      _onDeviceChoice,
    );
    // Riverpod does not allow writing another provider while this one is
    // being built.
    scheduleMicrotask(() {
      if (!_disposed && _ref.mounted) {
        _guarded(
          () => _reportSession(_sessionOf(_ref.read(voiceSessionProvider))),
        );
      }
    });
  }

  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _stopSamples?.call();
    unawaited(_ratingChanges?.cancel());
    _store.suspend();
  }

  void _listen<T>(
    ProviderListenable<T> provider,
    void Function(T? previous, T next) onChange, {
    bool fireImmediately = false,
  }) => _ref.listen<T>(
    provider,
    (T? previous, T next) => _guarded(() => onChange(previous, next)),
    onError: _logError,
    fireImmediately: fireImmediately,
  );

  void _guarded(void Function() body) {
    if (_disposed) {
      return;
    }
    try {
      body();
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    }
  }

  void _logError(Object error, StackTrace stackTrace) =>
      talker.warning('[Party][History] Failed', error, stackTrace);

  void _onSession(_Session? previous, _Session next) {
    // The session says "region swap" before the new link works, and it may
    // never work. Only a new room while it still says so is a move.
    final bool moved =
        next.regionSwap &&
        next.room != null &&
        previous?.room != null &&
        !identical(previous?.room, next.room);
    _reportSession(next);
    if (moved) {
      _store.onServerMoved();
    }
  }

  void _reportSession(_Session session) {
    final String? channelId = session.channelId;
    // The timer may hear of a new call only after this does. Then it still
    // has none, or the one of the channel before.
    final CallClock? timer = _ref.read(partyCallClockProvider);
    _store.onSession(
      phase: session.phase,
      channelId: channelId == null || channelId.isEmpty ? null : channelId,
      mesh: session.mesh,
      server: session.room != null,
      callStartedAt: timer?.channelId == channelId ? timer?.startedAt : null,
    );
    _readRatings();
  }

  void _followRatings(CallRatingSource? source) {
    unawaited(_ratingChanges?.cancel());
    _ratingChanges = null;
    _source = source;
    _readRatings();
    _ratingChanges = source?.changes.listen(
      (_) => _guarded(_readRatings),
      onError: _logError,
    );
  }

  /// Reads both ratings again, so that people who left do not linger.
  void _readRatings() {
    final CallRatingSource? source = _source;
    ConnectionQuality own = ConnectionQuality.unknown;
    ({int rated, int poor}) others = (rated: 0, poor: 0);
    if (source != null) {
      try {
        own = source.own;
        others = source.others;
      } on Object catch (error, stackTrace) {
        // Given up until the next room, or it would fail every 2 seconds.
        _source = null;
        _logError(error, stackTrace);
      }
    }
    _store.onRatings(
      own: own,
      othersRated: others.rated,
      othersPoor: others.poor,
    );
  }

  void _onDeviceChoice((String?, String?)? previous, (String?, String?) next) {
    if (previous == null ||
        voiceConnectionPhaseOf(_ref.read(voiceSessionProvider)) !=
            VoiceConnectionPhase.connected) {
      return;
    }
    if (previous.$1 != next.$1) {
      _store.onDevice(HistoryEventKind.microphoneChanged);
    }
    if (previous.$2 != next.$2) {
      _store.onDevice(HistoryEventKind.outputChanged);
    }
  }

  static HistoryEventKind _eventFor(DeviceNoticeKind kind) => switch (kind) {
    DeviceNoticeKind.inputLost => HistoryEventKind.microphoneLost,
    DeviceNoticeKind.outputLost ||
    DeviceNoticeKind.outputLostToSpeaker => HistoryEventKind.outputLost,
    DeviceNoticeKind.headsetLost => HistoryEventKind.headsetLost,
    DeviceNoticeKind.inputReturned ||
    DeviceNoticeKind.outputReturned => HistoryEventKind.deviceReturned,
  };
}
