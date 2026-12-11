import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_type_utils.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_binding.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_policy.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_snapshot.dart';
import 'package:fluxer_app/party/push_sounds/party_push_sounds_settings.dart';
import 'package:fluxer_app/shared/providers/user_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSyncedStore extends SyncedPreferencesStore {
  // ignore: matching_super_parameters -- the base names it _ref, which is private.
  _FakeSyncedStore(super.ref);

  bool hydrated = false;
  final StreamController<void> _hydrations = StreamController<void>.broadcast();

  @override
  bool get hasHydrated => hydrated;

  @override
  Stream<void> get hydrations => _hydrations.stream;

  void hydrate() {
    hydrated = true;
    _hydrations.add(null);
  }
}

/// Streamer mode without local storage or capture polling.
class _FakeStreamerMode extends StreamerMode {
  @override
  StreamerModeState build() => const StreamerModeState();

  // Streamer mode on or off, with "Disable all sound effects" at its
  // default (on).
  void mute({required bool value}) =>
      state = StreamerModeState(manualEnabled: value);
}

class _Profile extends Notifier<CurrentUserCachedProfile?> {
  @override
  CurrentUserCachedProfile? build() => null;

  // ignore: use_setters_to_change_properties -- same shape as currentUserIdProvider's set.
  void set(CurrentUserCachedProfile? value) => state = value;
}

final NotifierProvider<_Profile, CurrentUserCachedProfile?> _profileProvider =
    NotifierProvider<_Profile, CurrentUserCachedProfile?>(_Profile.new);

CurrentUserCachedProfile _profile(
  String id, {
  String username = 'neo',
  String? globalName = 'Thomas',
}) => CurrentUserCachedProfile(
  id: id,
  username: username,
  discriminator: '0',
  globalName: globalName,
  avatar: null,
  avatarColor: null,
  bio: null,
  pronouns: null,
  accentColor: null,
  banner: null,
  publicFlags: 0,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FluxerDatabase db;
  late List<PartyPushCueSnapshot> writes;
  late Map<String, String> strings;
  late int databaseReads;
  late _FakeSyncedStore store;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    db = FluxerDatabase.forTesting(NativeDatabase.memory());
    writes = <PartyPushCueSnapshot>[];
    strings = <String, String>{};
    databaseReads = 0;
  });

  tearDown(() => db.close());

  Future<ProviderContainer> start({
    bool android = true,
    bool hydrated = true,
    bool signIn = true,
  }) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWith((Ref ref) {
          databaseReads++;
          return db;
        }),
        partyPushCuePlatformProvider.overrideWithValue(android),
        partyPushCueWriterProvider.overrideWithValue((
          PartyPushCueSnapshot snapshot,
        ) async {
          writes.add(snapshot);
          await writePartyPushCueSnapshot(
            snapshot,
            writeString: (String key, String value) async =>
                strings[key] = value,
          );
        }),
        syncedPreferencesStoreProvider.overrideWith(
          (Ref ref) => store = _FakeSyncedStore(ref)..hydrated = hydrated,
        ),
        streamerModeProvider.overrideWith(_FakeStreamerMode.new),
        currentUserCachedProfileProvider.overrideWith(
          (Ref ref) => ref.watch(_profileProvider),
        ),
      ],
    );
    addTearDown(container.dispose);
    if (android) {
      await container.read(localSettingsStoreProvider).load();
    }
    if (signIn) {
      container.read(currentUserIdProvider.notifier).set('u1');
      container.read(_profileProvider.notifier).set(_profile('u1'));
    }
    container.listen<void>(partyPushCueBindingProvider, (_, _) {});
    await _settle();
    return container;
  }

  test('the binding runs with the shell', () {
    expect(partyShellBindings, contains(partyPushCueBindingProvider));
  });

  test('off Android it writes nothing and never opens the database', () async {
    final ProviderContainer container = await start(android: false);
    container
        .read(_profileProvider.notifier)
        .set(_profile('u1', username: 'x'));
    await _settle();
    expect(writes, isEmpty);
    expect(databaseReads, 0);
  });

  test('on Android it mirrors the current choices once', () async {
    await start();
    expect(writes, <PartyPushCueSnapshot>[
      const PartyPushCueSnapshot(
        userId: 'u1',
        partySounds: true,
        mentionSound: true,
        streamerMutesSounds: false,
        username: 'neo',
        globalName: 'Thomas',
      ),
    ]);
  });

  test('waits for synced preferences, then writes on hydration', () async {
    await start(hydrated: false);
    expect(writes, isEmpty);
    store.hydrate();
    await _settle();
    expect(writes, hasLength(1));
  });

  test('streamer mode muting sounds rewrites the snapshot', () async {
    final ProviderContainer container = await start();
    (container.read(streamerModeProvider.notifier) as _FakeStreamerMode).mute(
      value: true,
    );
    await _settle();
    expect(writes.last.streamerMutesSounds, isTrue);
    (container.read(streamerModeProvider.notifier) as _FakeStreamerMode).mute(
      value: false,
    );
    await _settle();
    expect(writes.last.streamerMutesSounds, isFalse);
    expect(writes, hasLength(3));
  });

  test('streamer mode and the Gaming switch reach other accounts', () async {
    // Account u2 was active earlier and left its part behind.
    await writePartyPushCueSnapshot(
      const PartyPushCueSnapshot(
        userId: 'u2',
        partySounds: true,
        mentionSound: true,
        streamerMutesSounds: false,
        username: 'trinity',
      ),
      writeString: (String key, String value) async => strings[key] = value,
    );
    Future<PartyPushCueSnapshot?> readU2() => readPartyPushCueSnapshot(
      'u2',
      readString: (String key) async => strings[key],
    );
    expect(
      _choiceForDm(await readU2()),
      PartyPushChannelChoice.partyDirectMessage,
    );

    final ProviderContainer container = await start();
    (container.read(streamerModeProvider.notifier) as _FakeStreamerMode).mute(
      value: true,
    );
    await _settle();
    expect(
      _choiceForDm(await readU2()),
      PartyPushChannelChoice.silentDirectMessage,
    );

    (container.read(streamerModeProvider.notifier) as _FakeStreamerMode).mute(
      value: false,
    );
    container
        .read(partySettingProvider(kPartyPhonePushSounds).notifier)
        .set(false);
    await _settle();
    final PartyPushCueSnapshot? u2 = await readU2();
    expect(u2?.username, 'trinity');
    expect(_choiceForDm(u2), PartyPushChannelChoice.upstream);
  });

  test('the Mention sound switch is mirrored', () async {
    final ProviderContainer container = await start();
    await container
        .read(soundPreferencesProvider.notifier)
        .applySynced(
          const SoundPreferencesState(
            disabledSounds: <String, bool>{kSoundTypeMention: true},
          ),
        );
    await _settle();
    expect(writes.last.mentionSound, isFalse);
  });

  test('the Gaming setting off is mirrored as partySounds false', () async {
    final ProviderContainer container = await start();
    container
        .read(partySettingProvider(kPartyPhonePushSounds).notifier)
        .set(false);
    await _settle();
    expect(writes.last.partySounds, isFalse);
    expect(writes, hasLength(2));
  });

  test('a nickname change rewrites the snapshot', () async {
    await start();
    await db.memberDao.upsertMember(
      MembersCompanion.insert(
        userId: 'u1',
        guildId: 'g1',
        nick: const Value<String?>('Chosen'),
      ),
    );
    await db.memberDao.upsertMember(
      MembersCompanion.insert(
        userId: 'u1',
        guildId: 'g2',
        nick: const Value<String?>(' '),
      ),
    );
    await db.memberDao.upsertMember(
      MembersCompanion.insert(
        userId: 'someone-else',
        guildId: 'g1',
        nick: const Value<String?>('Smith'),
      ),
    );
    await _settle();
    expect(writes.last.guildNicknames, <String, String>{'g1': 'Chosen'});
  });

  test('no profile writes nothing; a profile then writes', () async {
    final ProviderContainer container = await start(signIn: false);
    container.read(currentUserIdProvider.notifier).set('u1');
    await _settle();
    expect(writes, isEmpty);
    container.read(_profileProvider.notifier).set(_profile('u1'));
    await _settle();
    expect(writes, hasLength(1));
  });

  test('an account switch waits for the new profile, then writes', () async {
    final ProviderContainer container = await start();
    container.read(currentUserIdProvider.notifier).set('u2');
    await _settle();
    expect(writes, hasLength(1));
    container
        .read(_profileProvider.notifier)
        .set(_profile('u2', username: 'trinity', globalName: null));
    await _settle();
    expect(writes.last.userId, 'u2');
    expect(writes.last.username, 'trinity');
    expect(writes.last.globalName, isNull);
  });
}

PartyPushChannelChoice _choiceForDm(PartyPushCueSnapshot? snapshot) =>
    resolvePartyPushChannel(
      payload: const <String, String>{
        'guild_id': '@me',
        'target_user_id': 'u2',
      },
      body: 'hi',
      soundEnabled: true,
      snapshot: snapshot,
      upstreamChannels: const <String, PartyUpstreamChannelState>{},
    );

Future<void> _settle() async {
  for (int i = 0; i < 20; i++) {
    await pumpEventQueue();
  }
}
