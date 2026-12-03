import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';

typedef _VoiceTarget = (bool connected, String? guildId, String? channelId);

/// Remembers the guild voice channel each time the player becomes connected
/// to one, so the user area can offer to rejoin it after the next launch.
/// Direct calls are not remembered. Registered in `partyShellBindings`.
final Provider<void> partyLastVoiceRecorderProvider = Provider<void>((Ref ref) {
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
      unawaited(_remember(ref, guildId: guildId, channelId: channelId));
    },
    fireImmediately: true,
  );
});

Future<void> _remember(
  Ref ref, {
  required String guildId,
  required String channelId,
}) async {
  final int connectedAtMs = ref.read(partyRejoinClockProvider)();
  String channelName = '';
  String guildName = '';
  try {
    final FluxerDatabase db = ref.read(fluxerDatabaseProvider);
    channelName = (await db.channelDao.getChannelById(channelId))?.name ?? '';
    guildName = (await db.guildDao.getServerById(guildId))?.name ?? '';
  } on Object catch (error, stackTrace) {
    talker.warning(
      '[Party] Voice rejoin: name lookup failed',
      error,
      stackTrace,
    );
  }
  if (!ref.mounted) {
    return;
  }
  final LastVoiceChannel? previous = ref
      .read(partyLastVoiceChannelProvider)
      .record;
  if (previous != null && previous.channelId == channelId) {
    channelName = channelName.isEmpty ? previous.channelName : channelName;
    guildName = guildName.isEmpty ? previous.guildName : guildName;
  }
  ref
      .read(partyLastVoiceChannelProvider.notifier)
      .remember(
        LastVoiceChannel(
          guildId: guildId,
          channelId: channelId,
          channelName: channelName,
          guildName: guildName,
          connectedAtMs: connectedAtMs,
        ),
      );
}
