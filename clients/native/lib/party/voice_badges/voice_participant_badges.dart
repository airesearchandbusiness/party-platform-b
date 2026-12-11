import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

/// One state badge of another person in voice. The declaration order is the
/// display and reading order on every surface.
enum VoiceParticipantBadge {
  /// Muted by a moderator or the server: the person cannot lift it.
  serverMuted,

  /// Muted by the person.
  selfMuted,

  /// Deafened by a moderator or the server.
  serverDeafened,

  /// Deafened by the person.
  selfDeafened,

  /// Camera on.
  video,

  /// Sharing their screen (the Live badge).
  streaming,
}

/// The voice flags of one person that decide their badges.
@immutable
class VoiceBadgeInput {
  const VoiceBadgeInput({
    this.selfMute = false,
    this.selfDeaf = false,
    this.serverMute = false,
    this.serverDeaf = false,
    this.video = false,
    this.streaming = false,
  });

  /// From one connection's [VoiceState]. A suppressed person counts as
  /// server muted, the same rule as `isVoiceStateMuted` and the channel
  /// list's aggregate.
  factory VoiceBadgeInput.fromVoiceState(VoiceState v) => VoiceBadgeInput(
    selfMute: v.selfMute,
    selfDeaf: v.selfDeaf,
    serverMute: v.mute || v.suppress,
    serverDeaf: v.deaf,
    video: v.selfVideo,
    streaming: v.selfStream,
  );

  /// From the channel list's per-person flags (aggregated over all of that
  /// person's connections).
  factory VoiceBadgeInput.fromSidebarFlags(VoiceSidebarVoiceFlags f) =>
      VoiceBadgeInput(
        selfMute: f.selfMute,
        selfDeaf: f.selfDeaf,
        serverMute: f.guildMute,
        serverDeaf: f.guildDeaf,
        video: f.selfVideo,
        streaming: f.selfStream,
      );

  final bool selfMute;
  final bool selfDeaf;
  final bool serverMute;
  final bool serverDeaf;
  final bool video;
  final bool streaming;

  @override
  bool operator ==(Object other) =>
      other is VoiceBadgeInput &&
      other.selfMute == selfMute &&
      other.selfDeaf == selfDeaf &&
      other.serverMute == serverMute &&
      other.serverDeaf == serverDeaf &&
      other.video == video &&
      other.streaming == streaming;

  @override
  int get hashCode =>
      Object.hash(selfMute, selfDeaf, serverMute, serverDeaf, video, streaming);
}

/// The badges for [i], in [VoiceParticipantBadge] order: at most one mic
/// badge and one deafen badge, the server one winning over the person's
/// own. A deafen badge does not hide the mic badge. Camera and streaming
/// only when [includeMedia] is true.
List<VoiceParticipantBadge> resolveVoiceParticipantBadges(
  VoiceBadgeInput i, {
  bool includeMedia = true,
}) {
  return <VoiceParticipantBadge>[
    if (i.serverMute)
      VoiceParticipantBadge.serverMuted
    else if (i.selfMute)
      VoiceParticipantBadge.selfMuted,
    if (i.serverDeaf)
      VoiceParticipantBadge.serverDeafened
    else if (i.selfDeaf)
      VoiceParticipantBadge.selfDeafened,
    if (includeMedia && i.video) VoiceParticipantBadge.video,
    if (includeMedia && i.streaming) VoiceParticipantBadge.streaming,
  ];
}

/// The glyph of [b], or null for [VoiceParticipantBadge.streaming], which
/// keeps the existing Live badge.
PhosphorIconData? voiceParticipantBadgeGlyph(VoiceParticipantBadge b) =>
    switch (b) {
      VoiceParticipantBadge.serverMuted ||
      VoiceParticipantBadge.selfMuted => PhosphorIconsFill.microphoneSlash,
      VoiceParticipantBadge.serverDeafened ||
      VoiceParticipantBadge.selfDeafened => PhosphorIconsFill.speakerSlash,
      VoiceParticipantBadge.video => PhosphorIconsFill.videoCamera,
      VoiceParticipantBadge.streaming => null,
    };

/// Whether [b] was set by a moderator or the server (drawn with a lock).
bool voiceParticipantBadgeIsServerImposed(VoiceParticipantBadge b) =>
    b == VoiceParticipantBadge.serverMuted ||
    b == VoiceParticipantBadge.serverDeafened;

/// The words for [b]: tooltip and screen-reader text.
String voiceParticipantBadgeLabel(
  FluxerLocalizations l10n,
  VoiceParticipantBadge b,
) => switch (b) {
  VoiceParticipantBadge.serverMuted => l10n.partyVoiceBadgeServerMuted,
  VoiceParticipantBadge.selfMuted => l10n.voiceParticipantTooltipMuted,
  VoiceParticipantBadge.serverDeafened => l10n.partyVoiceBadgeServerDeafened,
  VoiceParticipantBadge.selfDeafened => l10n.voiceParticipantTooltipDeafened,
  VoiceParticipantBadge.video => l10n.partyVoiceBadgeCameraOn,
  VoiceParticipantBadge.streaming => l10n.partyVoiceBadgeStreaming,
};

/// A person's screen-reader label: their name, then "Speaking", then the
/// badge words, joined with ', '.
String voiceParticipantStateLabel({
  required FluxerLocalizations l10n,
  required String display,
  required List<VoiceParticipantBadge> badges,
  required bool speaking,
}) {
  return <String>[
    display,
    if (speaking) l10n.voiceParticipantSpeaking,
    for (final VoiceParticipantBadge b in badges)
      voiceParticipantBadgeLabel(l10n, b),
  ].join(', ');
}
