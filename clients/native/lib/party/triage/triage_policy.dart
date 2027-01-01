import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/triage/conversation_alert_window.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';

/// What still reaches the player while Game mode is on.
enum GameModeLetThrough {
  /// Calls, DMs and @mentions of the player (the default).
  callsDmsMentions,

  /// Only calls. DMs and mentions wait in the unread badges too.
  callsOnly,
}

/// The state the triage policy decides from, read at the moment a message
/// arrives. Add fields with defaults so existing callers keep compiling.
@immutable
class TriageContext {
  const TriageContext({
    this.gameMode = false,
    this.letThrough = GameModeLetThrough.callsDmsMentions,
    this.selfDnd = false,
    this.streamerDisablesNotifications = false,
    this.streamerDisablesSounds = false,
    this.streamerBreakthrough = true,
    this.osQuiet = false,
  });

  /// Whether Game mode is active.
  final bool gameMode;

  /// What Game mode still lets through.
  final GameModeLetThrough letThrough;

  /// Whether the player's status is Do Not Disturb.
  final bool selfDnd;

  /// Streamer mode is on and hides notifications.
  final bool streamerDisablesNotifications;

  /// Streamer mode is on and mutes sounds.
  final bool streamerDisablesSounds;

  /// Streamer mode still shows a redacted notification for DMs and
  /// @mentions of the player.
  final bool streamerBreakthrough;

  /// Windows quiet hours or presentation mode is on and the player lets
  /// Party follow it: ordinary messages stay silent.
  final bool osQuiet;

  @override
  bool operator ==(Object other) =>
      other is TriageContext &&
      other.gameMode == gameMode &&
      other.letThrough == letThrough &&
      other.selfDnd == selfDnd &&
      other.streamerDisablesNotifications == streamerDisablesNotifications &&
      other.streamerDisablesSounds == streamerDisablesSounds &&
      other.streamerBreakthrough == streamerBreakthrough &&
      other.osQuiet == osQuiet;

  @override
  int get hashCode => Object.hash(
    gameMode,
    letThrough,
    selfDnd,
    streamerDisablesNotifications,
    streamerDisablesSounds,
    streamerBreakthrough,
    osQuiet,
  );

  @override
  String toString() =>
      'TriageContext(gameMode: $gameMode, letThrough: ${letThrough.name}, '
      'selfDnd: $selfDnd, streamerNotifications: '
      '$streamerDisablesNotifications, streamerSounds: '
      '$streamerDisablesSounds, breakthrough: $streamerBreakthrough, '
      'osQuiet: $osQuiet)';
}

/// Which alert outputs a message may use. Each output's own upstream rules
/// (notification level, muted channels, sound settings) still apply on top:
/// the triage can only take alerts away, and [redactToast] changes how a
/// toast looks.
@immutable
class TriageDecision {
  const TriageDecision({
    required this.toast,
    required this.sound,
    required this.tts,
    this.redactToast = false,
  });

  /// Everything allowed; what upstream does without Game or streamer mode.
  static const TriageDecision allowAll = TriageDecision(
    toast: true,
    sound: true,
    tts: true,
  );

  /// A desktop or system notification may show.
  final bool toast;

  /// A message sound may play.
  final bool sound;

  /// Text-to-speech may read the message.
  final bool tts;

  /// The toast must hide the sender, the message and the avatar (streamer
  /// mode breakthrough).
  final bool redactToast;

  /// Whether no output may alert.
  bool get holdsEverything => !toast && !sound && !tts;

  @override
  bool operator ==(Object other) =>
      other is TriageDecision &&
      other.toast == toast &&
      other.sound == sound &&
      other.tts == tts &&
      other.redactToast == redactToast;

  @override
  int get hashCode => Object.hash(toast, sound, tts, redactToast);

  @override
  String toString() =>
      'TriageDecision(toast: $toast, sound: $sound, tts: $tts, '
      'redactToast: $redactToast)';
}

/// Decides which alerts a message of [urgency] may use under [ctx].
///
/// [window] is the conversation pacing verdict; it only matters for direct
/// messages while Game mode is on. [inTeamChannel] says that the message is
/// in the squad's own channel, where naming the player must never make it
/// quieter than [PartyUrgency.team].
///
/// With Game mode off, streamer mode off and DND off this allows
/// everything, which is upstream behaviour. Rings are never decided here.
TriageDecision decideTriage(
  PartyUrgency urgency,
  TriageContext ctx, {
  AlertWindowVerdict window = AlertWindowVerdict.alert,
  bool inTeamChannel = false,
}) {
  if (urgency == PartyUrgency.ring) {
    return TriageDecision.allowAll;
  }
  bool toast = true;
  bool sound = true;
  bool tts = true;

  if (ctx.gameMode) {
    switch (urgency) {
      case PartyUrgency.normal:
        // Held: the unread badges still count it.
        toast = false;
        sound = false;
        tts = false;
      case PartyUrgency.team:
        // The squad's own channel keeps its sound and speech, without a
        // toast covering the game.
        toast = false;
      case PartyUrgency.direct:
        // Speech is the most intrusive output over game audio, so the
        // pacing covers it too; an escalation still speaks.
        if (ctx.letThrough == GameModeLetThrough.callsOnly ||
            window == AlertWindowVerdict.quiet) {
          toast = false;
          sound = inTeamChannel;
          tts = inTeamChannel;
        }
      case PartyUrgency.ambient:
      case PartyUrgency.ring:
        break;
    }
  }

  bool redactToast = false;
  if (ctx.streamerDisablesNotifications) {
    if (urgency == PartyUrgency.direct && ctx.streamerBreakthrough) {
      redactToast = toast;
    } else {
      toast = false;
    }
  }
  if (ctx.streamerDisablesSounds) {
    sound = false;
    tts = false;
  }
  if (ctx.selfDnd) {
    tts = false;
  }
  if (ctx.osQuiet && urgency == PartyUrgency.normal) {
    sound = false;
  }
  return TriageDecision(
    toast: toast,
    sound: sound,
    tts: tts,
    redactToast: redactToast,
  );
}
