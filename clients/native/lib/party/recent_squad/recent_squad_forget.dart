import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';

/// Deletes [userId]'s list from this device, for signing out and removing an
/// account. Signing out keeps the account's other local settings, so this
/// has to be asked for. It goes through the store, which holds its own copy
/// and would write it back. Never throws: it must not stop a sign-out.
Future<void> forgetPartyRecentSquad(Ref ref, String userId) async {
  if (userId.isEmpty) {
    return;
  }
  try {
    // Building the controller now would only load what is being deleted.
    if (ref.read(partyRecentSquadProvider.exists)) {
      ref.read(partyRecentSquadProvider.notifier).discard(userId);
    }
  } on Object catch (error, stackTrace) {
    talker.error('[RecentSquad] discard failed', error, stackTrace);
  }
  try {
    final LocalSettingsStore store = ref.read(localSettingsStoreProvider)
      ..removeAccount(kPartyRecentSquadKey, userId: userId);
    await store.flush();
  } on Object catch (error, stackTrace) {
    talker.error('[RecentSquad] delete failed', error, stackTrace);
  }
}
