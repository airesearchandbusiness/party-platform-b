import 'dart:async';

import 'package:flutter/foundation.dart' show VoidCallback;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';

/// How long the notice stays once the player can see it.
const Duration kPartyRejoinNeedsAnswerNoticeDuration = Duration(seconds: 10);

/// The short cue for a global rejoin that stopped because the join needs an
/// answer in Party's window. The "voice disconnect" sound: the player is
/// still not in voice. Overridden in tests.
final Provider<void Function()> partyRejoinNeedsAnswerCueProvider =
    Provider<void Function()>(
      (Ref ref) => () {
        unawaited(
          playFluxerSoundEffect(
            prefs: ref.read(soundPreferencesProvider),
            sfx: ref.read(fluxerSfxProvider),
            clip: FluxerSfxClip.voiceDisconnect,
          ).catchError((Object e, StackTrace st) {
            talker.error('[Party] Rejoin cue failed: $e', e, st);
          }),
        );
      },
      name: 'partyRejoinNeedsAnswerCue',
    );

/// What the player gets when the global rejoin key, pressed while another
/// window such as a game has focus, finds that the join needs an answer in
/// Party (the P2P agreement, "channel full", or the other-device chooser):
/// no prompt opens behind the game. A short cue plays at once, and a notice
/// with Rejoin appears in Party's window, which is never raised or focused
/// for it: right away if the window is in front, otherwise the next time it
/// is, after any other line that is up then (unless the player is in voice by
/// that time). The rejoin offer stays in the rejoin slot.
class PartyRejoinNeedsAnswerNotice {
  PartyRejoinNeedsAnswerNotice(this._ref);

  final Ref _ref;
  ProviderSubscription<WindowAttention>? _waiting;
  void Function()? _showQueued;

  /// The queued notice must not replace another line, such as "what waited".
  late final PartyNoticeSlot _slot = PartyNoticeSlot(
    _ref,
    gap: kRejoinNoticeGap,
    onFree: _showWhenFree,
  );

  /// Whether a notice waits for Party's window to be focused, or for another
  /// line there to go.
  bool get waitingForFocus => _waiting != null;

  /// Plays the cue and shows (or queues) the notice for [channelName];
  /// the notice's Rejoin button calls [rejoin]. A newer call replaces a
  /// queued notice.
  void notify({required String channelName, required VoidCallback rejoin}) {
    _ref.read(partyRejoinNeedsAnswerCueProvider)();
    _stopWaiting();
    if (_ref.read(rawWindowAttentionProvider) == WindowAttention.focused) {
      _show(channelName, rejoin);
      return;
    }
    _showQueued = () => _show(channelName, rejoin);
    _waiting = _ref.listen<WindowAttention>(
      rawWindowAttentionProvider,
      (_, _) => _showWhenFree(),
    );
  }

  void _showWhenFree() {
    final void Function()? show = _showQueued;
    if (show == null ||
        _ref.read(rawWindowAttentionProvider) != WindowAttention.focused) {
      return;
    }
    if (_ref.read(voiceSessionProvider).isInVoice) {
      _stopWaiting();
      return;
    }
    if (!_slot.isFree) {
      _slot.wait();
      return;
    }
    _stopWaiting();
    show();
  }

  void _show(String channelName, VoidCallback rejoin) {
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    _ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: l10n.partyVoiceRejoinNeedsAnswer(channelName),
            variant: FluxerToastVariant.warning,
            duration: kPartyRejoinNeedsAnswerNoticeDuration,
            action: FluxerToastAction(
              label: l10n.partyVoiceRejoinNeedsAnswerAction,
              onPressed: rejoin,
            ),
          ),
        );
  }

  void _stopWaiting() {
    _waiting?.close();
    _waiting = null;
    _showQueued = null;
  }
}

final Provider<PartyRejoinNeedsAnswerNotice>
partyRejoinNeedsAnswerNoticeProvider = Provider<PartyRejoinNeedsAnswerNotice>((
  Ref ref,
) {
  final PartyRejoinNeedsAnswerNotice notice = PartyRejoinNeedsAnswerNotice(ref);
  ref.onDispose(notice._stopWaiting);
  return notice;
}, name: 'partyRejoinNeedsAnswerNotice');
