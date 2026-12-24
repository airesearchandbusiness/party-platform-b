// Keeps the Android push isolate's copy of the player's sound choices and
// names (PartyPushCueSnapshot) up to date. Kept alive by the shell
// bindings; on any platform other than Android it does nothing.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_type_utils.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_snapshot.dart';
import 'package:fluxer_app/party/push_sounds/party_push_sounds_settings.dart';
import 'package:fluxer_app/shared/providers/user_profile.dart';

/// Whether this device posts its own push notifications with Party's
/// channels (Android). Overridden in tests.
final Provider<bool> partyPushCuePlatformProvider = Provider<bool>(
  (Ref ref) => defaultTargetPlatform == TargetPlatform.android,
);

/// Stores a snapshot for the push isolate. Overridden in tests.
final Provider<PartyPushCueSnapshotWriter> partyPushCueWriterProvider =
    Provider<PartyPushCueSnapshotWriter>(
      (Ref ref) => writePartyPushCueSnapshot,
    );

/// Deletes one account's snapshot. Overridden in tests.
final Provider<Future<void> Function(String userId)>
partyPushCueDeleterProvider = Provider<Future<void> Function(String userId)>(
  (Ref ref) => deletePartyPushCueSnapshot,
);

/// The signed-in player's nickname per guild id, for guilds where one is
/// set, from the local member cache.
final StreamProvider<Map<String, String>> partyPushOwnNicknamesProvider =
    StreamProvider.autoDispose<Map<String, String>>((Ref ref) {
      final String? userId = ref.watch(currentUserIdProvider);
      if (userId == null || userId.isEmpty) {
        return Stream<Map<String, String>>.value(const <String, String>{});
      }
      return ref
          .watch(fluxerDatabaseProvider)
          .memberDao
          .watchMembersForUser(userId)
          .map(_nicknamesByGuild);
    });

Map<String, String> _nicknamesByGuild(List<Member> members) {
  return <String, String>{
    for (final Member member in members)
      if (member.nick case final String nick when nick.trim().isNotEmpty)
        member.guildId: nick,
  };
}

/// Mirrors the snapshot on Android whenever one of its inputs changes, once
/// synced preferences have loaded (before that the Mention switch still
/// holds its default, not the player's choice).
final Provider<void> partyPushCueBindingProvider = Provider<void>((Ref ref) {
  if (!ref.read(partyPushCuePlatformProvider)) {
    return;
  }
  final PartyPushCueSnapshotMirror mirror = PartyPushCueSnapshotMirror(
    ref.read(partyPushCueWriterProvider),
  );

  void sync() {
    try {
      if (!ref.read(syncedPreferencesStoreProvider).hasHydrated) {
        return;
      }
      mirror.sync(_currentSnapshot(ref));
    } on Object catch (e, st) {
      talker.error(
        '[Party][PushSounds] Could not mirror push sounds: $e',
        e,
        st,
      );
    }
  }

  // A binding must never throw: without its inputs the phone simply keeps
  // the last snapshot, or upstream sounds.
  try {
    ref
      ..listen<String?>(currentUserIdProvider, (_, _) => sync())
      ..listen<bool>(
        soundPreferencesProvider.select(
          (SoundPreferencesState prefs) =>
              prefs.isSoundTypeEnabled(kSoundTypeMention),
        ),
        (_, _) => sync(),
      )
      ..listen<bool>(
        streamerModeProvider.select(
          (StreamerModeState state) => state.shouldDisableSounds,
        ),
        (_, _) => sync(),
      )
      ..listen<bool>(
        partySettingProvider(kPartyPhonePushSounds),
        (_, _) => sync(),
      )
      ..listen<CurrentUserCachedProfile?>(
        currentUserCachedProfileProvider,
        (_, _) => sync(),
      )
      ..listen<AsyncValue<Map<String, String>>>(
        partyPushOwnNicknamesProvider,
        (_, _) => sync(),
      );
    final StreamSubscription<void> hydrations = ref
        .read(syncedPreferencesStoreProvider)
        .hydrations
        .listen((_) => sync());
    ref.onDispose(() => unawaited(hydrations.cancel()));
    sync();
  } on Object catch (e, st) {
    talker.error('[Party][PushSounds] Binding unavailable: $e', e, st);
  }
});

PartyPushCueSnapshot? _currentSnapshot(Ref ref) {
  final String? userId = ref.read(currentUserIdProvider);
  final CurrentUserCachedProfile? profile = ref.read(
    currentUserCachedProfileProvider,
  );
  if (userId == null || userId.isEmpty || profile == null) {
    return null;
  }
  if (profile.id != userId) {
    // Mid account switch: wait for the new account's profile.
    return null;
  }
  return PartyPushCueSnapshot(
    userId: userId,
    partySounds: ref.read(partySettingProvider(kPartyPhonePushSounds)),
    mentionSound: ref
        .read(soundPreferencesProvider)
        .isSoundTypeEnabled(kSoundTypeMention),
    streamerMutesSounds: ref.read(streamerModeProvider).shouldDisableSounds,
    username: profile.username,
    globalName: profile.globalName,
    // A loading or failed nickname stream leaves the map empty: mentions
    // by username and global name still work.
    guildNicknames:
        ref.read(partyPushOwnNicknamesProvider).value ??
        const <String, String>{},
  );
}
