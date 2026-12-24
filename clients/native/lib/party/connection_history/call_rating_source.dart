import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:livekit_client/livekit_client.dart';

/// The voice server's ratings of the people in the current call. The server
/// pushes them, so following them costs no reading, and they arrive while
/// Party is hidden too.
abstract interface class CallRatingSource {
  /// The rating of the player's own connection.
  ConnectionQuality get own;

  /// How many others are rated, and how many of them poor or lost. Counts
  /// only: who it was never leaves this class.
  ({int rated, int poor}) get others;

  /// Fires when a rating may have changed.
  Stream<void> get changes;

  void dispose();
}

/// Reads a LiveKit [Room] through public API only.
class LiveKitCallRatingSource implements CallRatingSource {
  LiveKitCallRatingSource(this._room) : _listener = _room.createListener() {
    _listener
      ..on<ParticipantConnectionQualityUpdatedEvent>((_) => _changed())
      // Someone who left with a poor rating is no longer in trouble.
      ..on<ParticipantDisconnectedEvent>((_) => _changed());
  }

  final Room _room;
  final EventsListener<RoomEvent> _listener;
  final StreamController<void> _changes = StreamController<void>.broadcast(
    sync: true,
  );

  void _changed() {
    if (!_changes.isClosed) {
      _changes.add(null);
    }
  }

  @override
  ConnectionQuality get own =>
      _room.localParticipant?.connectionQuality ?? ConnectionQuality.unknown;

  @override
  ({int rated, int poor}) get others {
    int rated = 0;
    int poor = 0;
    for (final RemoteParticipant participant
        in _room.remoteParticipants.values) {
      switch (participant.connectionQuality) {
        case ConnectionQuality.unknown:
          break;
        case ConnectionQuality.excellent:
        case ConnectionQuality.good:
          rated++;
        case ConnectionQuality.poor:
        case ConnectionQuality.lost:
          rated++;
          poor++;
      }
    }
    return (rated: rated, poor: poor);
  }

  @override
  Stream<void> get changes => _changes.stream;

  @override
  void dispose() {
    unawaited(_changes.close());
    unawaited(_disposeListener());
  }

  Future<void> _disposeListener() async {
    try {
      await _listener.dispose();
    } on Object catch (error, stackTrace) {
      talker.debug('[Party][History] Room listener', error, stackTrace);
    }
  }
}

/// The ratings of the current call; null without a LiveKit room, in a
/// direct call, or when they cannot be read.
final Provider<CallRatingSource?> callRatingSourceProvider =
    Provider.autoDispose<CallRatingSource?>((Ref ref) {
      try {
        final (Room? room, bool mesh, bool connected) = ref.watch(
          voiceSessionProvider.select(
            (VoiceSessionState s) =>
                (s.liveKitRoom, s.mesh != null, s.isConnected),
          ),
        );
        if (room == null || mesh || !connected) {
          return null;
        }
        final CallRatingSource source = LiveKitCallRatingSource(room);
        ref.onDispose(source.dispose);
        return source;
      } on Object catch (error, stackTrace) {
        talker.warning('[Party][History] No ratings', error, stackTrace);
        return null;
      }
    }, name: 'callRatingSource');
