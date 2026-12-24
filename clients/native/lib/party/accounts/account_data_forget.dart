import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderOrFamily;
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/now_playing/now_playing_record.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_binding.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';
import 'package:fluxer_app/party/quick_switcher/recent_voice_channels.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_app/party/team_picker/team_picker_lists.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';

/// Each account setting deleted here, with the provider that holds a copy.
/// Recent squad and the message reminders have a step of their own, because
/// signing out deletes them too.
final List<(AccountSettingKey<Object?>, ProviderOrFamily)> _settings =
    <(AccountSettingKey<Object?>, ProviderOrFamily)>[
      (kSquadWatchListKey, squadWatchListProvider),
      (kPlayRemindersKey, playRemindersProvider),
      (kPartyLastVoiceChannelKey, partyLastVoiceChannelProvider),
      (kPartyLastVoiceDismissedAtKey, partyLastVoiceChannelProvider),
      (kPartyRecentVoiceChannelsKey, partyRecentVoiceChannelsProvider),
      (kQuickMessagePinnedChannelKey, pinnedQuickMessageChannelProvider),
      (kTeamPickerListsKey, teamPickerListsProvider),
    ];

/// Deletes what else Party keeps about [userId] on this device, for removing
/// an account. Signing out keeps it: the player set most of it up. Never
/// throws: it must not stop the removal.
///
/// Called by the account manager, so nothing used here may depend on that
/// provider: removing an account would then fail with a circular dependency.
Future<void> forgetPartyAccountData(Ref ref, String userId) async {
  if (userId.isEmpty) {
    return;
  }
  try {
    final LocalSettingsStore store = ref.read(localSettingsStoreProvider);
    for (final (AccountSettingKey<Object?> key, ProviderOrFamily holder)
        in _settings) {
      store.removeAccount(key, userId: userId);
      // Before the wait: a change to the old list would write it back.
      ref.invalidate(holder);
    }
    if (ref.read(partySettingProvider(kNowPlayingRecord))?.userId == userId) {
      ref.read(partySettingProvider(kNowPlayingRecord).notifier).reset();
    }
    await store.flush();
  } on Object catch (error, stackTrace) {
    talker.error('[Party] Account data not deleted', error, stackTrace);
  }
  try {
    if (ref.read(partyPushCuePlatformProvider)) {
      // It remembers what it wrote last, and would not write the same again
      // if the account came back.
      ref.invalidate(partyPushCueBindingProvider);
      await ref.read(partyPushCueDeleterProvider)(userId);
    }
  } on Object catch (error, stackTrace) {
    talker.error('[Party] Push snapshot not deleted', error, stackTrace);
  }
}
