enum FluxerSfxClip {
  cameraOff('assets/sounds/camera-off.mp3'),
  cameraOn('assets/sounds/camera-on.mp3'),
  deaf('assets/sounds/deaf.mp3'),
  undeaf('assets/sounds/undeaf.mp3'),
  incomingRing('assets/sounds/incoming-ring.mp3'),
  message('assets/sounds/message.mp3'),
  directMessage('assets/sounds/party-direct-message.mp3'),
  mention('assets/sounds/party-mention.mp3'),
  sameChannelMessage('assets/sounds/in-channel-notification.ogg'),
  mute('assets/sounds/mute.mp3'),
  unmute('assets/sounds/unmute.mp3'),
  unmutePending('assets/sounds/party-unmute-pending.mp3'),
  pttActive('assets/sounds/ptt-active.mp3'),
  pttInactive('assets/sounds/ptt-inactive.mp3'),
  streamStart('assets/sounds/stream-start.mp3'),
  streamStop('assets/sounds/stream-stop.mp3'),
  userJoin('assets/sounds/user-join.mp3'),
  userLeave('assets/sounds/user-leave.mp3'),
  userMove('assets/sounds/user-move.mp3'),
  viewerJoin('assets/sounds/viewer-join.mp3'),
  viewerLeave('assets/sounds/viewer-leave.mp3'),
  voiceDisconnect('assets/sounds/voice-disconnect.mp3'),
  voiceConnectionLost('assets/sounds/party-voice-lost.mp3'),
  voiceReconnected('assets/sounds/party-voice-back.mp3'),
  // Party: whether a quick message sent with a key went out.
  quickMessageSent('assets/sounds/party-quick-sent.mp3'),
  quickMessageNotSent('assets/sounds/party-quick-not-sent.mp3');

  const FluxerSfxClip(this.assetKey);

  final String assetKey;

  bool get respectsRinger => switch (this) {
    FluxerSfxClip.message ||
    FluxerSfxClip.directMessage ||
    FluxerSfxClip.mention ||
    FluxerSfxClip.sameChannelMessage ||
    FluxerSfxClip.incomingRing => true,
    _ => false,
  };

  /// Which output lane this clip belongs to. Lanes decide which clips may
  /// interrupt each other; routing itself lives in the player.
  SfxLane get lane => switch (this) {
    FluxerSfxClip.mute ||
    FluxerSfxClip.unmute ||
    FluxerSfxClip.unmutePending ||
    FluxerSfxClip.deaf ||
    FluxerSfxClip.undeaf ||
    FluxerSfxClip.pttActive ||
    FluxerSfxClip.pttInactive ||
    FluxerSfxClip.cameraOn ||
    FluxerSfxClip.cameraOff ||
    FluxerSfxClip.streamStart ||
    FluxerSfxClip.streamStop ||
    FluxerSfxClip.voiceDisconnect ||
    FluxerSfxClip.voiceConnectionLost ||
    FluxerSfxClip.voiceReconnected ||
    FluxerSfxClip.quickMessageSent ||
    FluxerSfxClip.quickMessageNotSent => SfxLane.feedback,
    FluxerSfxClip.message ||
    FluxerSfxClip.directMessage ||
    FluxerSfxClip.mention ||
    FluxerSfxClip.sameChannelMessage => SfxLane.notification,
    FluxerSfxClip.userJoin ||
    FluxerSfxClip.userLeave ||
    FluxerSfxClip.userMove ||
    FluxerSfxClip.viewerJoin ||
    FluxerSfxClip.viewerLeave => SfxLane.presence,
    FluxerSfxClip.incomingRing => SfxLane.ring,
  };

  /// Higher wins when notification clips compete; 0 for non-notification
  /// clips.
  int get notificationPriority => switch (this) {
    FluxerSfxClip.mention || FluxerSfxClip.directMessage => 3,
    FluxerSfxClip.message => 2,
    FluxerSfxClip.sameChannelMessage => 1,
    _ => 0,
  };
}

/// Output lanes for sound effects.
enum SfxLane {
  /// Confirms the player's own voice actions and connection state.
  feedback,

  /// New messages.
  notification,

  /// Other people joining, leaving or moving.
  presence,

  /// The looping incoming-call ring.
  ring,
}
