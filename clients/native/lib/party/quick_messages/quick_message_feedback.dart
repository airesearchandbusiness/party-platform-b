import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_outcome.dart';

/// How a key press or a pick from the list ended: refused before sending,
/// or the outcome of the send.
enum QuickMessageResult {
  sent,
  waiting,
  failed,
  empty,
  noPermission,
  slowmode,
  notReady,
  channelGone,
  cancelled,

  /// The same press reported twice.
  duplicate,

  /// The key was recorded a moment ago and is probably still held.
  justBound,

  /// The previous send has not finished.
  busy,

  /// Too soon, or too many in a minute.
  coolingDown,

  /// The key has no message.
  noMessage,

  /// No destination chosen for the keys.
  notChosen,

  /// The keys send to the call's chat and there is no call.
  notInCall,

  /// No connection. Refused at once: a callout that arrives a minute late
  /// is worse than none.
  offline;

  static QuickMessageResult fromOutcome(PartyQuickSendOutcome outcome) =>
      switch (outcome) {
        PartyQuickSendOutcome.sent => sent,
        PartyQuickSendOutcome.waiting => waiting,
        PartyQuickSendOutcome.failed => failed,
        PartyQuickSendOutcome.empty => empty,
        PartyQuickSendOutcome.noPermission => noPermission,
        PartyQuickSendOutcome.slowmode => slowmode,
        PartyQuickSendOutcome.notReady => notReady,
        PartyQuickSendOutcome.channelGone => channelGone,
        PartyQuickSendOutcome.cancelled => cancelled,
      };
}

/// The two sounds of a quick message key.
enum QuickMessageCue { none, sent, notSent }

/// What the player hears and reads after a key press.
@immutable
final class QuickMessageFeedback {
  const QuickMessageFeedback({required this.cue, required this.toast});

  static const QuickMessageFeedback silent = QuickMessageFeedback(
    cue: QuickMessageCue.none,
    toast: false,
  );

  final QuickMessageCue cue;

  /// Whether [quickMessageToastText] is shown.
  final bool toast;

  @override
  bool operator ==(Object other) =>
      other is QuickMessageFeedback && other.cue == cue && other.toast == toast;

  @override
  int get hashCode => Object.hash(cue, toast);

  @override
  String toString() => 'QuickMessageFeedback(${cue.name}, toast: $toast)';
}

/// Feedback for [result]. Behind a full-screen game the sound is all the
/// player has, so every press that sends nothing says so, and only what is
/// not the player's doing (a doubled event, the press that recorded the
/// key, another account) stays silent.
QuickMessageFeedback quickMessageFeedback(
  QuickMessageResult result,
  WindowAttention attention,
) => switch (result) {
  QuickMessageResult.duplicate ||
  QuickMessageResult.justBound ||
  QuickMessageResult.cancelled => QuickMessageFeedback.silent,
  QuickMessageResult.sent => QuickMessageFeedback(
    cue: QuickMessageCue.sent,
    // Queued for a hidden window it would show long after the fact.
    toast: attention != WindowAttention.hidden,
  ),
  // The send pipeline has already shown its own error.
  QuickMessageResult.failed => const QuickMessageFeedback(
    cue: QuickMessageCue.notSent,
    toast: false,
  ),
  QuickMessageResult.waiting ||
  QuickMessageResult.empty ||
  QuickMessageResult.noPermission ||
  QuickMessageResult.slowmode ||
  QuickMessageResult.notReady ||
  QuickMessageResult.channelGone ||
  QuickMessageResult.busy ||
  QuickMessageResult.coolingDown ||
  QuickMessageResult.noMessage ||
  QuickMessageResult.notChosen ||
  QuickMessageResult.notInCall ||
  QuickMessageResult.offline => const QuickMessageFeedback(
    cue: QuickMessageCue.notSent,
    toast: true,
  ),
};

/// Whether a message picked from the list was turned down, so that nothing
/// in the chat shows what became of it.
bool quickMessagePickRefused(QuickMessageResult result) => switch (result) {
  QuickMessageResult.empty ||
  QuickMessageResult.noPermission ||
  QuickMessageResult.slowmode ||
  QuickMessageResult.notReady ||
  QuickMessageResult.channelGone ||
  QuickMessageResult.busy => true,
  _ => false,
};

/// The notice for [result], or null when there is nothing to say.
String? quickMessageToastText(
  FluxerLocalizations l10n,
  String productName,
  QuickMessageResult result,
) => switch (result) {
  QuickMessageResult.sent => l10n.partyQuickMessageToastSent,
  QuickMessageResult.waiting => l10n.partyQuickMessageToastWaiting(productName),
  QuickMessageResult.empty => l10n.partyQuickMessageToastEmpty,
  QuickMessageResult.noPermission => l10n.partyQuickMessageToastNoPermission,
  QuickMessageResult.slowmode => l10n.partyQuickMessageToastSlowmode,
  QuickMessageResult.notReady => l10n.partyQuickMessageToastNotReady,
  QuickMessageResult.channelGone => l10n.partyQuickMessageToastChannelGone,
  QuickMessageResult.busy => l10n.partyQuickMessageToastBusy,
  QuickMessageResult.coolingDown => l10n.partyQuickMessageToastCoolingDown,
  QuickMessageResult.noMessage => l10n.partyQuickMessageToastNoMessage,
  QuickMessageResult.notChosen => l10n.partyQuickMessageToastNotChosen,
  QuickMessageResult.notInCall => l10n.partyQuickMessageToastNotInCall,
  QuickMessageResult.offline => l10n.partyQuickMessageToastOffline,
  QuickMessageResult.failed ||
  QuickMessageResult.cancelled ||
  QuickMessageResult.duplicate ||
  QuickMessageResult.justBound => null,
};

/// The notice's look: success only when the message is out.
FluxerToast quickMessageToast(String message, QuickMessageResult result) =>
    result == QuickMessageResult.sent
    ? FluxerToast(
        message: message,
        variant: FluxerToastVariant.success,
        duration: FluxerToast.minimumDuration,
      )
    : FluxerToast(message: message, variant: FluxerToastVariant.warning);

/// Plays one quick message sound; replaced in tests.
typedef QuickMessageCuePlayer = void Function(FluxerSfxClip clip);

final Provider<QuickMessageCuePlayer> quickMessageCuePlayerProvider =
    Provider<QuickMessageCuePlayer>(
      (Ref ref) =>
          (FluxerSfxClip clip) => unawaited(
            playFluxerSoundEffect(
              prefs: ref.read(soundPreferencesProvider),
              sfx: ref.read(fluxerSfxProvider),
              clip: clip,
            ),
          ),
      name: 'quickMessageCuePlayerProvider',
    );
