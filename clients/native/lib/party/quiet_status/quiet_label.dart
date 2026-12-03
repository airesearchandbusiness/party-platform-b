import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

/// Which quiet state holds the player's alerts.
enum QuietKind {
  /// Game mode is on.
  gameMode,

  /// The player turned Game mode off while a full-screen game runs; it
  /// comes back with the next game. Alerts are not held.
  gameModePaused,

  /// The player's status is Do Not Disturb.
  dnd,

  /// Streamer mode hides notifications or mutes sounds.
  streamer,
}

/// Why a quiet state is on.
enum QuietReason {
  /// The player turned it on.
  byYou,

  /// A full-screen game has focus.
  fullScreen,

  /// The player is in voice (Game mode while in voice).
  inVoice,

  /// Streaming software was detected (streamer mode auto-enable).
  streamingApp,

  /// The player paused automatic Game mode during a game.
  paused,
}

/// What the quiet indicator shows: one short [label], a [reason] sentence
/// for the tooltip and screen readers, and the [kind] that picks the glyph
/// and the tap action.
@immutable
class QuietLabel {
  const QuietLabel({
    required this.kind,
    required this.label,
    required this.reasonKind,
    required this.reason,
  });

  final QuietKind kind;
  final String label;
  final QuietReason reasonKind;
  final String reason;

  @override
  bool operator ==(Object other) =>
      other is QuietLabel &&
      other.kind == kind &&
      other.label == label &&
      other.reasonKind == reasonKind &&
      other.reason == reason;

  @override
  int get hashCode => Object.hash(kind, label, reasonKind, reason);

  @override
  String toString() => 'QuietLabel(${kind.name}: $label; $reason)';
}

/// The reason sentence for [reason].
String quietReasonText(FluxerLocalizations l10n, QuietReason reason) =>
    switch (reason) {
      QuietReason.byYou => l10n.partyQuietReasonByYou,
      QuietReason.fullScreen => l10n.partyQuietReasonFullScreen,
      QuietReason.inVoice => l10n.partyQuietReasonInVoice,
      QuietReason.streamingApp => l10n.partyQuietReasonStreamerAuto,
      QuietReason.paused => l10n.partyQuietReasonPaused,
    };

/// Why Game mode is on, or null when it is off. A choice by the player
/// wins over an automatic source; a game wins over voice.
QuietReason? gameModeReason(GameModeState game) {
  final Set<GameModeSource> on = game.effectiveSources;
  if (on.isEmpty) {
    return null;
  }
  if (on.contains(GameModeSource.manual)) {
    return QuietReason.byYou;
  }
  if (on.contains(GameModeSource.fullScreen)) {
    return QuietReason.fullScreen;
  }
  return QuietReason.inVoice;
}

/// The Do Not Disturb label, with its end time when it has one in the
/// future: "Do Not Disturb · until 22:30". A time on another day carries
/// its date. Null when [status] is not Do Not Disturb.
String? dndLabel({
  required String? status,
  required DateTime? statusResetsAt,
  required DateTime now,
  required String locale,
  required bool use12Hour,
  required FluxerLocalizations l10n,
}) {
  if (!isPresenceDoNotDisturb(status)) {
    return null;
  }
  final DateTime? ends = statusResetsAt?.toLocal();
  final DateTime localNow = now.toLocal();
  if (ends == null || !ends.isAfter(localNow)) {
    return l10n.statusDnd;
  }
  final bool sameDay =
      ends.year == localNow.year &&
      ends.month == localNow.month &&
      ends.day == localNow.day;
  final String time;
  try {
    time = sameDay
        ? formatUserTime(ends, locale, use12Hour: use12Hour)
        : formatUserDateTime(ends, locale, use12Hour: use12Hour);
  } on Object catch (error) {
    // Date formatting for this locale is not loaded: the status alone still
    // tells the player their alerts are held.
    debugPrint('Party: formatting the Do Not Disturb end failed: $error');
    return l10n.statusDnd;
  }
  return l10n.partyQuietLabelDndUntil(l10n.statusDnd, time);
}

/// The quiet state to show beside mute and deafen, or null when nothing
/// holds alerts. Precedence: Game mode, then Do Not Disturb, then streamer
/// mode, then a paused Game mode (which holds nothing but explains why a
/// running game did not turn Game mode on).
QuietLabel? quietLabel({
  required GameModeState game,
  required String? status,
  required DateTime? statusResetsAt,
  required StreamerModeState streamer,
  required DateTime now,
  required String locale,
  required bool use12Hour,
  required FluxerLocalizations l10n,
}) {
  final QuietReason? gameReason = gameModeReason(game);
  if (gameReason != null) {
    return QuietLabel(
      kind: QuietKind.gameMode,
      label: gameReason == QuietReason.byYou
          ? l10n.partyGameModeTitle
          : l10n.partyQuietLabelGameModeAutomatic,
      reasonKind: gameReason,
      reason: quietReasonText(l10n, gameReason),
    );
  }
  final String? dnd = dndLabel(
    status: status,
    statusResetsAt: statusResetsAt,
    now: now,
    locale: locale,
    use12Hour: use12Hour,
    l10n: l10n,
  );
  if (dnd != null) {
    return QuietLabel(
      kind: QuietKind.dnd,
      label: dnd,
      reasonKind: QuietReason.byYou,
      reason: l10n.partyQuietReasonByYou,
    );
  }
  if (streamer.shouldDisableNotifications || streamer.shouldDisableSounds) {
    final bool automatic =
        !streamer.manualEnabled &&
        streamer.autoEnable &&
        streamer.captureAppDetected;
    final QuietReason reason = automatic
        ? QuietReason.streamingApp
        : QuietReason.byYou;
    return QuietLabel(
      kind: QuietKind.streamer,
      // Say what is actually held: notifications, or only their sounds.
      label: streamer.shouldDisableNotifications
          ? l10n.partyQuietLabelStreamer
          : l10n.partyQuietLabelStreamerSoundsMuted,
      reasonKind: reason,
      reason: quietReasonText(l10n, reason),
    );
  }
  if (game.pausedSources.contains(GameModeSource.fullScreen) &&
      game.sources.contains(GameModeSource.fullScreen)) {
    return QuietLabel(
      kind: QuietKind.gameModePaused,
      label: l10n.partyQuietLabelGameModePaused,
      reasonKind: QuietReason.paused,
      reason: l10n.partyQuietReasonPaused,
    );
  }
  return null;
}
