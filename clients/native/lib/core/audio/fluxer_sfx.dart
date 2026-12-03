import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart' as audio_session;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:fluxer_app/core/audio/app_audio_session_restore.dart';
import 'package:fluxer_app/core/audio/app_media_audio_session.dart';
import 'package:fluxer_app/core/audio/chat_attachment/chat_attachment_audio_session.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/notifications/system_notification_sound_policy.dart';

const double _kDefaultSfxVolume = 0.4;

final AudioContext kNotificationSfxContext = AudioContext(
  android: const AudioContextAndroid(
    contentType: AndroidContentType.sonification,
    usageType: AndroidUsageType.notification,
    audioFocus: AndroidAudioFocus.none,
  ),
  iOS: AudioContextIOS(category: AVAudioSessionCategory.ambient),
);

final AudioContext kSessionFeedbackSfxContext = AudioContext(
  android: const AudioContextAndroid(
    contentType: AndroidContentType.sonification,
    usageType: AndroidUsageType.assistanceSonification,
    audioFocus: AndroidAudioFocus.none,
  ),
  iOS: AudioContextIOS(
    options: const <AVAudioSessionOptions>{AVAudioSessionOptions.mixWithOthers},
  ),
);

final AudioContext kIncomingRingLoopContext = AudioContext(
  android: const AudioContextAndroid(
    contentType: AndroidContentType.sonification,
    usageType: AndroidUsageType.notificationRingtone,
    audioFocus: AndroidAudioFocus.gainTransient,
  ),
  iOS: AudioContextIOS(category: AVAudioSessionCategory.ambient),
);

AudioContext audioContextForSfxClip(
  FluxerSfxClip clip, {
  required bool ignoreRingerPolicy,
  required bool isIncomingRingLoop,
}) {
  if (isIncomingRingLoop) {
    return kIncomingRingLoopContext;
  }
  if (ignoreRingerPolicy || !clip.respectsRinger) {
    return kSessionFeedbackSfxContext;
  }
  return kNotificationSfxContext;
}

bool shouldRestorePreferredAudioAfterOneShot(AudioContext context) {
  return context == kIncomingRingLoopContext;
}

bool usesRingerRespectingAudioContext(AudioContext context) {
  return context == kNotificationSfxContext ||
      context == kIncomingRingLoopContext;
}

Future<void> prepareRingerRespectingAudioSession() async {
  if (!(Platform.isAndroid || Platform.isIOS)) {
    return;
  }
  if (voiceCallOwnsAudioSession()) {
    return;
  }
  try {
    final audio_session.AudioSession session =
        await audio_session.AudioSession.instance;
    await session.configure(kRingerRespectingSfxAudioSessionConfig);
    if (Platform.isIOS) {
      await session.setActive(true);
    }
  } on Object {
    return;
  }
}

/// Plays the app's sound effects.
///
/// Party: one-shots are routed by [FluxerSfxClip.lane] to one player per
/// lane, and a new clip stops only what is playing on its own lane, so a
/// teammate joining or a ping landing never cuts the player's own mute,
/// deafen or push-to-talk cue short (and the reverse). The notification
/// lane uses `oneShotPlayer`; the feedback and presence players are created
/// on first use unless injected. Cost: up to two more idle native players.
///
/// `suppress` is asked before every one-shot and loop; when it answers true
/// the clip is not played, unless the caller passes `bypassSuppression`
/// (settings previews). `feedbackVolumeScale` (0 to 1) is asked for each
/// feedback-lane clip and scales it: the player's own cue volume. Clips on
/// other lanes are never scaled.
class FluxerSFX {
  FluxerSFX({
    AudioPlayer? loopPlayer,
    AudioPlayer? oneShotPlayer,
    AudioPlayer? feedbackPlayer,
    AudioPlayer? presencePlayer,
    @visibleForTesting AudioPlayer Function()? createPlayer,
    this._suppress,
    this._feedbackVolumeScale,
  }) : _loopPlayer = loopPlayer ?? AudioPlayer(),
       _createPlayer = createPlayer ?? AudioPlayer.new {
    _lanes[SfxLane.notification] = _SfxLanePlayer(
      oneShotPlayer ?? AudioPlayer(),
    );
    if (feedbackPlayer != null) {
      _lanes[SfxLane.feedback] = _SfxLanePlayer(feedbackPlayer);
    }
    if (presencePlayer != null) {
      _lanes[SfxLane.presence] = _SfxLanePlayer(presencePlayer);
    }
  }

  final AudioPlayer _loopPlayer;
  final AudioPlayer Function() _createPlayer;
  final bool Function(FluxerSfxClip clip)? _suppress;
  final double Function(FluxerSfxClip clip)? _feedbackVolumeScale;
  final Map<SfxLane, _SfxLanePlayer> _lanes = <SfxLane, _SfxLanePlayer>{};
  FluxerSfxClip? _activeLoopClip;
  bool _loopPlaybackActive = false;
  AudioContext? _lastLoopContext;

  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = _kDefaultSfxVolume,
    bool ignoreRingerPolicy = false,
    bool bypassSuppression = false,
  }) async {
    if (!bypassSuppression && _isSuppressed(clip)) {
      return;
    }
    try {
      final _SfxLanePlayer lane = _laneFor(clip.lane);
      final AudioPlayer player = lane.player;
      final AudioContext context = audioContextForSfxClip(
        clip,
        ignoreRingerPolicy: ignoreRingerPolicy,
        isIncomingRingLoop: false,
      );
      await _applyOneShotAudioContext(lane, context);
      await player.setReleaseMode(ReleaseMode.release);
      await player.stop();
      final double scale = clip.lane == SfxLane.feedback
          ? _feedbackScale(clip)
          : 1;
      await player.setVolume(_clampVolume(volume * scale));
      final int generation = ++lane.generation;
      await player.play(AssetSource(_relativeAssetPath(clip.assetKey)));
      if (shouldRestorePreferredAudioAfterOneShot(context)) {
        unawaited(_restorePreferredAudioAfterOneShot(lane, generation));
      } else if (context == kNotificationSfxContext) {
        unawaited(_reactivateChatAttachmentAfterNotification(lane, generation));
      }
    } on Object {
      return;
    }
  }

  Future<bool> startLoop(
    FluxerSfxClip clip, {
    double volume = _kDefaultSfxVolume,
  }) async {
    if (_isSuppressed(clip)) {
      return false;
    }
    if (_activeLoopClip == clip && _loopPlaybackActive) {
      try {
        await _loopPlayer.setVolume(_clampVolume(volume));
      } on Object {
        return false;
      }
      return true;
    }
    _activeLoopClip = clip;
    try {
      if (await shouldSuppressRingerRespectingSfx(clip)) {
        _activeLoopClip = null;
        return false;
      }
      final AudioContext context = audioContextForSfxClip(
        clip,
        ignoreRingerPolicy: false,
        isIncomingRingLoop: clip == FluxerSfxClip.incomingRing,
      );
      await _applyLoopAudioContext(context);
      await _loopPlayer.setReleaseMode(ReleaseMode.loop);
      await _loopPlayer.stop();
      await _loopPlayer.setVolume(_clampVolume(volume));
      await _loopPlayer.play(AssetSource(_relativeAssetPath(clip.assetKey)));
      _loopPlaybackActive = true;
      return true;
    } on Object {
      _activeLoopClip = null;
      _loopPlaybackActive = false;
      return false;
    }
  }

  Future<void> stopLoop() async {
    _activeLoopClip = null;
    _loopPlaybackActive = false;
    try {
      await _loopPlayer.stop();
      _lastLoopContext = null;
      await _restoreAppMediaAudio();
    } on Object {
      return;
    }
  }

  Future<void> dispose() async {
    _lastLoopContext = null;
    await _loopPlayer.dispose();
    // A snapshot: a one-shot during an await here may add a lane.
    for (final _SfxLanePlayer lane in List<_SfxLanePlayer>.of(_lanes.values)) {
      lane.lastContext = null;
      await lane.player.dispose();
    }
  }

  _SfxLanePlayer _laneFor(SfxLane lane) {
    // The ring is only ever looped; a one-shot of it shares the
    // notification player, as before lanes existed.
    final SfxLane resolved = lane == SfxLane.ring ? SfxLane.notification : lane;
    return _lanes[resolved] ??= _SfxLanePlayer(_createPlayer());
  }

  bool _isSuppressed(FluxerSfxClip clip) {
    final bool Function(FluxerSfxClip clip)? suppress = _suppress;
    if (suppress == null) {
      return false;
    }
    try {
      return suppress(clip);
    } on Object {
      // A broken policy must not silence the player's own cues.
      return false;
    }
  }

  double _feedbackScale(FluxerSfxClip clip) {
    final double Function(FluxerSfxClip clip)? scale = _feedbackVolumeScale;
    if (scale == null) {
      return 1;
    }
    try {
      return _clampVolume(scale(clip));
    } on Object {
      return 1;
    }
  }

  Future<void> _applyOneShotAudioContext(
    _SfxLanePlayer lane,
    AudioContext context,
  ) async {
    final bool mustReapply =
        usesRingerRespectingAudioContext(context) ||
        lane.lastContext != context;
    if (!mustReapply) {
      return;
    }
    if (usesRingerRespectingAudioContext(context)) {
      await prepareRingerRespectingAudioSession();
    }
    if (await applyAudioPlayerContext(lane.player, context)) {
      lane.lastContext = context;
    }
  }

  Future<void> _applyLoopAudioContext(AudioContext context) async {
    final bool mustReapply =
        usesRingerRespectingAudioContext(context) ||
        _lastLoopContext != context;
    if (!mustReapply) {
      return;
    }
    if (usesRingerRespectingAudioContext(context)) {
      await prepareRingerRespectingAudioSession();
    }
    if (await applyAudioPlayerContext(_loopPlayer, context)) {
      _lastLoopContext = context;
    }
  }

  Future<void> _restorePreferredAudioAfterOneShot(
    _SfxLanePlayer lane,
    int generation,
  ) async {
    if (!await _waitForOneShotCompletion(lane, generation)) {
      return;
    }
    await restorePreferredAppAudioSession();
    lane.lastContext = null;
    await applyAudioPlayerContext(lane.player, kAppMediaAudioContext);
  }

  Future<void> _reactivateChatAttachmentAfterNotification(
    _SfxLanePlayer lane,
    int generation,
  ) async {
    if (!await _waitForOneShotCompletion(lane, generation)) {
      return;
    }
    await ChatAttachmentAudioSession.instance.reactivateAudioSessionIfActive();
  }

  Future<bool> _waitForOneShotCompletion(
    _SfxLanePlayer lane,
    int generation,
  ) async {
    try {
      await lane.player.onPlayerComplete.first;
    } on Object {
      return false;
    }
    if (generation != lane.generation || _loopPlaybackActive) {
      return false;
    }
    return true;
  }

  Future<void> _restoreAppMediaAudio() async {
    await restorePreferredAppAudioSession();
    // A snapshot: the first cue of a lane, played while this awaits, adds
    // that lane, and changing the map mid-loop would end the restore early.
    for (final _SfxLanePlayer lane in List<_SfxLanePlayer>.of(_lanes.values)) {
      lane.lastContext = null;
      await applyAudioPlayerContext(lane.player, kAppMediaAudioContext);
    }
    await applyAudioPlayerContext(_loopPlayer, kAppMediaAudioContext);
  }

  static double _clampVolume(double volume) {
    if (volume < 0) {
      return 0;
    }
    if (volume > 1) {
      return 1;
    }
    return volume;
  }

  static String _relativeAssetPath(String assetKey) {
    const String prefix = 'assets/';
    if (assetKey.startsWith(prefix)) {
      return assetKey.substring(prefix.length);
    }
    return assetKey;
  }
}

/// One one-shot player and the state kept per lane.
class _SfxLanePlayer {
  _SfxLanePlayer(this.player);

  final AudioPlayer player;
  AudioContext? lastContext;
  int generation = 0;
}
