import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/utils/media/video_subscription.dart';
import 'package:livekit_client/livekit_client.dart';

class VoiceVideoClaim {
  VoiceVideoClaim._(this._owner, this._source, this._quality);

  final VoiceVideoClaims _owner;
  final TrackSource _source;
  VideoQuality _quality;
  bool _released = false;

  void update(VideoQuality quality) {
    if (_released || quality == _quality) {
      return;
    }
    _quality = quality;
    _owner._sync();
  }

  void release() {
    if (_released) {
      return;
    }
    _released = true;
    _owner._release(this);
  }
}

typedef _ClaimSignature = ({
  bool published,
  bool hasTrack,
  VideoQuality quality,
  bool audioPublished,
  bool hasAudioTrack,
});

// Party: what the last stream audio request saw. See
// VoiceVideoClaims._syncSuspendedAudio.
typedef _AudioSignature = ({bool published, bool hasTrack});

class _SourceClaims {
  final List<VoiceVideoClaim> claims = <VoiceVideoClaim>[];
  Timer? grace;
  Timer? suspend;
  _ClaimSignature? signature;
  _AudioSignature? audioSignature;

  bool get isIdle => claims.isEmpty && grace == null;
}

class VoiceVideoClaims {
  VoiceVideoClaims._(this._participant);

  factory VoiceVideoClaims.of(VoiceMediaParticipant participant) {
    return _byParticipant[participant] ??= VoiceVideoClaims._(participant);
  }

  static final Expando<VoiceVideoClaims> _byParticipant =
      Expando<VoiceVideoClaims>();

  static final Set<VoiceVideoClaims> _live = <VoiceVideoClaims>{};
  static bool _backgrounded = false;
  static VoiceMediaParticipant? _focusParticipant;
  static TrackSource? _focusSource;
  static VideoQuality? _focusQuality;
  // Party: see setHiddenSuspend.
  static bool _hiddenSuspended = false;
  // Party: see setGameSuspend.
  static bool _gameSuspended = false;
  static Set<String> _gameKeepStreamsOf = const <String>{};

  static void setBackgroundFocus({
    required bool backgrounded,
    VoiceMediaParticipant? participant,
    TrackSource? source,
    VideoQuality? quality,
  }) {
    if (_backgrounded == backgrounded &&
        identical(_focusParticipant, participant) &&
        _focusSource == source &&
        _focusQuality == quality) {
      return;
    }
    _backgrounded = backgrounded;
    _focusParticipant = participant;
    _focusSource = source;
    _focusQuality = quality;
    for (final VoiceVideoClaims claims in _live.toList()) {
      claims._sync();
    }
  }

  /// Party: while the window is hidden behind a game, camera and
  /// screen-share video nobody can see is unsubscribed after the grace.
  /// Screen-share audio stays subscribed; live claims resubscribe when it
  /// ends. Set by lib/party/background/hidden_video_suspend_binding.dart.
  static void setHiddenSuspend({required bool suspended}) {
    if (_hiddenSuspended == suspended) {
      return;
    }
    _hiddenSuspended = suspended;
    for (final VoiceVideoClaims claims in _live.toList()) {
      claims._sync();
    }
  }

  /// Party: while a full-screen game covers the whole window, camera and
  /// screen-share video is unsubscribed the same way, except the streams of
  /// the user ids in [keepStreamsOf], which the player chose to keep.
  /// Separate from [setHiddenSuspend]: lifting one leaves the other. Set by
  /// lib/party/stream_saver/stream_saver_binding.dart.
  static void setGameSuspend({
    required bool suspended,
    Set<String> keepStreamsOf = const <String>{},
  }) {
    if (_gameSuspended == suspended &&
        setEquals(_gameKeepStreamsOf, keepStreamsOf)) {
      return;
    }
    _gameSuspended = suspended;
    _gameKeepStreamsOf = Set<String>.unmodifiable(keepStreamsOf);
    for (final VoiceVideoClaims claims in _live.toList()) {
      claims._sync();
    }
  }

  @visibleForTesting
  static void debugResetBackgroundFocus() {
    _hiddenSuspended = false;
    _gameSuspended = false;
    _gameKeepStreamsOf = const <String>{};
    setBackgroundFocus(backgrounded: false);
  }

  final VoiceMediaParticipant _participant;
  final Map<TrackSource, _SourceClaims> _sources =
      <TrackSource, _SourceClaims>{};
  bool _listening = false;

  VoiceVideoClaim claim(TrackSource source, {required VideoQuality quality}) {
    final _SourceClaims state = _sources.putIfAbsent(source, _SourceClaims.new);
    state.grace?.cancel();
    state.grace = null;
    final VoiceVideoClaim claim = VoiceVideoClaim._(this, source, quality);
    state.claims.add(claim);
    if (!_listening) {
      _listening = true;
      _live.add(this);
      _participant.addListener(_sync);
    }
    _sync();
    return claim;
  }

  void _release(VoiceVideoClaim claim) {
    final _SourceClaims state = _sources[claim._source]!;
    state.claims.remove(claim);
    if (state.claims.isNotEmpty) {
      _sync();
      return;
    }
    state.suspend?.cancel();
    state.suspend = null;
    state.grace = Timer(kVoiceVideoUnsubscribeGrace, () {
      state
        ..grace = null
        ..signature = null
        ..audioSignature = null;
      _unsubscribe(claim._source);
      _stopListeningIfIdle();
    });
  }

  bool _isFocus(TrackSource source) {
    return identical(_participant, _focusParticipant) && source == _focusSource;
  }

  bool _isSuspended(TrackSource source) {
    return ((_backgrounded && source == TrackSource.camera) ||
            (_hiddenSuspended &&
                (source == TrackSource.camera ||
                    source == TrackSource.screenShareVideo)) ||
            _isGameSuspended(source)) &&
        !_isFocus(source);
  }

  bool _isGameSuspended(TrackSource source) {
    return _gameSuspended &&
        (source == TrackSource.camera ||
            (source == TrackSource.screenShareVideo &&
                !_gameKeepStreamsOf.contains(_participant.userId)));
  }

  void _suspend(TrackSource source, _SourceClaims state) {
    if (state.signature == null || state.suspend != null) {
      return;
    }
    state.suspend = Timer(kVoiceVideoUnsubscribeGrace, () {
      state.suspend = null;
      if (state.claims.isEmpty || !_isSuspended(source)) {
        return;
      }
      state.signature = null;
      // Party: a suspension keeps screen-share audio playing.
      _unsubscribe(source, keepScreenShareAudio: true);
    });
  }

  // Party: a suspension stops the video only. A stream claimed, or whose
  // audio is published again, while suspended still gets its audio here;
  // the ordinary path subscribes it together with the video. Sends nothing
  // while nothing changed.
  void _syncSuspendedAudio(TrackSource source, _SourceClaims state) {
    if (source != TrackSource.screenShareVideo) {
      return;
    }
    final _AudioSignature audio = _audioSignature();
    if (!audio.published) {
      // The same audio published again must read as a change.
      state.audioSignature = null;
      return;
    }
    if (audio == state.audioSignature) {
      return;
    }
    state.audioSignature = audio;
    unawaited(
      _run(
        () => _participant.setScreenShareAudioWanted(wanted: true),
        onError: () => _clearAudioSignature(state, audio),
      ),
    );
  }

  _AudioSignature _audioSignature() => (
    published: _participant.hasScreenShareAudio,
    hasTrack: _participant.screenShareAudioTrack != null,
  );

  void _clearAudioSignature(_SourceClaims state, _AudioSignature? audio) {
    if (state.audioSignature == audio) {
      state.audioSignature = null;
    }
  }

  void _sync() {
    _sources.forEach((TrackSource source, _SourceClaims state) {
      if (state.claims.isEmpty) {
        return;
      }
      if (_isSuspended(source)) {
        _suspend(source, state);
        _syncSuspendedAudio(source, state);
        return;
      }
      state.suspend?.cancel();
      state.suspend = null;
      final VideoQuality quality = _backgrounded && _isFocus(source)
          ? _focusQuality ?? _highestQuality(state.claims)
          : _highestQuality(state.claims);
      final _ClaimSignature signature = _signature(source, quality);
      if (signature == state.signature) {
        return;
      }
      state.signature = signature;
      _subscribe(source, quality, state, signature);
    });
  }

  VideoQuality _highestQuality(List<VoiceVideoClaim> claims) {
    VideoQuality highest = claims.first._quality;
    for (final VoiceVideoClaim claim in claims) {
      if (claim._quality.index > highest.index) {
        highest = claim._quality;
      }
    }
    return highest;
  }

  _ClaimSignature _signature(TrackSource source, VideoQuality quality) {
    if (source == TrackSource.screenShareVideo) {
      return (
        published: _participant.hasScreenShare,
        hasTrack: _participant.screenShareTrack != null,
        quality: quality,
        audioPublished: _participant.hasScreenShareAudio,
        hasAudioTrack: _participant.screenShareAudioTrack != null,
      );
    }
    return (
      published: _participant.hasCamera,
      hasTrack: _participant.cameraTrack != null,
      quality: quality,
      audioPublished: false,
      hasAudioTrack: false,
    );
  }

  void _subscribe(
    TrackSource source,
    VideoQuality quality,
    _SourceClaims state,
    _ClaimSignature signature,
  ) {
    final _AudioSignature? audio = source == TrackSource.screenShareVideo
        ? _audioSignature()
        : null;
    state.audioSignature = audio;
    unawaited(
      _run(
        () async {
          await _participant.setVideoWanted(
            source,
            wanted: true,
            quality: quality,
          );
          if (source == TrackSource.screenShareVideo) {
            await _participant.setScreenShareAudioWanted(wanted: true);
          }
        },
        onError: () {
          if (state.signature == signature) {
            state.signature = null;
          }
          _clearAudioSignature(state, audio);
        },
      ),
    );
  }

  void _unsubscribe(TrackSource source, {bool keepScreenShareAudio = false}) {
    unawaited(
      _run(() async {
        await _participant.setVideoWanted(source, wanted: false);
        if (source == TrackSource.screenShareVideo && !keepScreenShareAudio) {
          await _participant.setScreenShareAudioWanted(wanted: false);
        }
      }),
    );
  }

  Future<void> _run(
    Future<void> Function() operation, {
    void Function()? onError,
  }) async {
    await Future<void>.value();
    try {
      await operation();
    } on Object {
      onError?.call();
    }
  }

  void _stopListeningIfIdle() {
    if (!_listening ||
        _sources.values.any((_SourceClaims state) => !state.isIdle)) {
      return;
    }
    _listening = false;
    _live.remove(this);
    _participant.removeListener(_sync);
  }
}
