// Speaks the player's own steady transmit state to a screen reader when it
// changes. One place for every voice surface: the chip used to be a live
// region, but a live region only speaks while its node is in the semantics
// tree, and the chip that owned it could sit offstage (the sidebar in
// full-screen stream view) while the visible one stayed silent.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';

/// Whether a change of the chip's view from [prev] to [next] is spoken here.
///
/// Not spoken: joining and leaving, the steady state staying the same (a
/// word starting or ending), and the changes upstream's VoiceCallAnnouncer
/// already speaks, so nothing is said twice: connecting and reconnecting,
/// a server mute or deafen turning on or off, and a microphone error the
/// session reports.
bool selfTransmitChangeIsAnnounced(
  SelfTransmitView? prev,
  SelfTransmitView? next,
) {
  if (prev == null || next == null) {
    return false;
  }
  final SelfTransmitStatus from = prev.status.steady;
  final SelfTransmitStatus to = next.status.steady;
  if (from == to) {
    return false;
  }
  const Set<SelfTransmitStatus> joining = <SelfTransmitStatus>{
    SelfTransmitStatus.connecting,
    SelfTransmitStatus.reconnecting,
  };
  if (joining.contains(from) || joining.contains(to)) {
    return false;
  }
  if (prev.audio.serverMuted != next.audio.serverMuted ||
      prev.audio.serverDeafened != next.audio.serverDeafened) {
    return false;
  }
  if (next.micFailed && !prev.micFailed) {
    return false;
  }
  return true;
}

/// Shell binding: announces each change of the player's own steady transmit
/// state once (see [selfTransmitChangeIsAnnounced]), whichever chips are
/// mounted, on screen or offstage. Goes through upstream's announcer, which
/// speaks only while a screen reader is on and falls back to its app-wide
/// live region where the platform cannot announce.
final Provider<void> selfTransmitAnnouncerBindingProvider = Provider<void>((
  Ref ref,
) {
  ref.listen<SelfTransmitView?>(selfTransmitViewProvider, (
    SelfTransmitView? prev,
    SelfTransmitView? next,
  ) {
    if (!selfTransmitChangeIsAnnounced(prev, next)) {
      return;
    }
    ref
        .read(voiceCallAnnouncerProvider.notifier)
        .announce(
          selfTransmitSemanticsLabel(
            ref.read(appLocalizationsProvider),
            next!.status.steady,
          ),
        );
  });
}, name: 'selfTransmitAnnouncerBinding');
