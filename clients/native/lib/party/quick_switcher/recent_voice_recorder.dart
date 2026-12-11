import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/quick_switcher/recent_voice_channels.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart'
    show partyRejoinClockProvider;

typedef _VoiceTarget = (bool connected, String? guildId, String? channelId);

/// Adds the guild voice channel to the recent list each time the player
/// becomes connected to one, for the quick switcher's "Your recent voice"
/// section. Direct calls are not recorded. Registered in
/// `partyShellBindings`.
final Provider<void> partyRecentVoiceRecorderProvider = Provider<void>((
  Ref ref,
) {
  ref.listen<_VoiceTarget>(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.isConnected, s.guildId, s.channelId),
    ),
    (_VoiceTarget? previous, _VoiceTarget next) {
      final (bool connected, String? guildId, String? channelId) = next;
      if (!connected ||
          guildId == null ||
          guildId.isEmpty ||
          channelId == null ||
          channelId.isEmpty) {
        return;
      }
      if (previous != null && previous == next) {
        return;
      }
      final RecentVoiceEntry entry = RecentVoiceEntry(
        guildId: guildId,
        channelId: channelId,
        connectedAtMs: ref.read(partyRejoinClockProvider)(),
      );
      if (previous != null) {
        ref.read(partyRecentVoiceChannelsProvider.notifier).record(entry);
        return;
      }
      // The first call runs while this provider is still building (the
      // shell started while already connected). Riverpod forbids writing
      // another provider then, so the write waits a microtask.
      scheduleMicrotask(() {
        if (ref.mounted) {
          ref.read(partyRecentVoiceChannelsProvider.notifier).record(entry);
        }
      });
    },
    fireImmediately: true,
  );
}, name: 'partyRecentVoiceRecorder');
