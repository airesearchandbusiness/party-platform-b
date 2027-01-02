import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/published_screen_share.dart';

/// Whether the player shares their screen: what the server says, or a share
/// that runs here whatever the server says, so Stop is always within reach.
final Provider<bool> selfScreenSharingProvider = Provider.autoDispose<bool>((
  Ref ref,
) {
  final (mesh, participant) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.mesh, s.liveKitRoom?.localParticipant),
    ),
  );
  bool runs() => mesh?.hasScreenShare ?? hasPublishedScreenShare(participant);
  final bool running = runs();
  final Listenable? source = mesh != null ? mesh.local : participant;
  if (source != null) {
    void onChanged() {
      if (runs() != running) {
        ref.invalidateSelf();
      }
    }

    source.addListener(onChanged);
    ref.onDispose(() => source.removeListener(onChanged));
  }
  final bool reported = ref.watch(
    activeSelfVoiceStateProvider.select((v) => v?.selfStream ?? false),
  );
  return running || reported;
});
