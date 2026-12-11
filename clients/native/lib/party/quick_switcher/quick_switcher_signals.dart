import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_unread_channel.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_ranking.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_settings.dart';
import 'package:fluxer_app/party/quick_switcher/recent_voice_channels.dart';

/// A snapshot of what the quick switcher ranks by. Empty when the setting
/// is off, when nobody is signed in, or when anything fails: a Party fault
/// must never break Ctrl+K.
PartySwitcherSignals partyQuickSwitcherSignals(
  Ref ref, {
  required Map<String, QuickSwitcherUnreadChannel> unreadByChannelId,
}) {
  try {
    if (!ref.read(partySettingProvider(kPartySwitcherRanking))) {
      return const PartySwitcherSignals.empty();
    }
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return const PartySwitcherSignals.empty();
    }
    final String selfUserId = ref.read(currentUserIdProvider) ?? userId;
    final VoiceSessionState session = ref.read(voiceSessionProvider);
    final String? sessionGuildId = session.guildId;
    final bool inGuildVoice =
        session.isInVoice &&
        sessionGuildId != null &&
        sessionGuildId.isNotEmpty;
    return PartySwitcherSignals(
      voiceOccupancy: partyVoiceOccupancy(
        ref.read(voiceStatesMapProvider(userId)).values,
        selfUserId: selfUserId,
      ),
      recentVoiceChannelIds: <String>[
        for (final RecentVoiceEntry entry in ref.read(
          partyRecentVoiceChannelsProvider,
        ))
          entry.channelId,
      ],
      mentionsByChannelId: <String, int>{
        for (final QuickSwitcherUnreadChannel entry in unreadByChannelId.values)
          if (entry.mentionCount > 0) entry.channelId: entry.mentionCount,
      },
      connectedVoiceChannelId: inGuildVoice ? session.channelId : null,
    );
  } on Object catch (error, stackTrace) {
    talker.warning('[Party] Quick switcher signals failed', error, stackTrace);
    return const PartySwitcherSignals.empty();
  }
}
