import 'dart:async';
import 'dart:convert';
import 'dart:ui' show Locale;

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/spoken_roster/roster_name_source.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';
import 'package:fluxer_app/party/spoken_roster/spoken_roster_binding.dart';
import 'package:fluxer_app/party/spoken_roster/spoken_roster_settings.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/export.dart' hide Locale;
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/synced_preferences_test_helpers.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeVoiceSession;
import 'support/fake_roster_voice.dart';

const String _me = 'me';
const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  guildId: 'g',
  channelId: 'c',
  activeConnectionId: 'conn-me',
);

VoiceState _voice(
  String userId, {
  String? connection,
  String? channelId = 'c',
  bool selfMute = false,
  GuildMemberResponse? member,
}) => VoiceState(
  userId: userId,
  member: member,
  connectionId: connection ?? 'conn-$userId',
  guildId: 'g',
  channelId: channelId,
  selfMute: selfMute,
);

GuildMemberResponse _member(String nick) => GuildMemberResponse.fromJson(
  <String, Object?>{'nick': nick, 'joined_at': '2026-01-01T00:00:00.000Z'},
);

/// A value the test sets.
class _Value<T> extends Notifier<T> {
  _Value(this._initial);

  final T _initial;

  @override
  T build() => _initial;

  T get value => state;
  set value(T next) => state = next;
}

class _Streamer extends StreamerMode {
  @override
  StreamerModeState build() => const StreamerModeState(autoEnable: false);

  StreamerModeState get shown => state;
  set shown(StreamerModeState next) => state = next;
}

class _Sounds extends SoundPreferences {
  @override
  SoundPreferencesState build() => const SoundPreferencesState();

  SoundPreferencesState get shown => state;
  set shown(SoundPreferencesState next) => state = next;
}

class _Appearance extends AppearancePreferences {
  @override
  AppearancePreferencesState build() =>
      const AppearancePreferencesState(ttsRate: 1.5);
}

final Map<String, Object?> _settingsJson =
    jsonDecode(jsonEncode(testUserSettingsWithSyncedBlob('').toJson()))
        as Map<String, Object?>;

class _Harness {
  _Harness(
    this.async, {
    bool enabled = true,
    RosterNameLookup? lookup,
    bool voiceThrows = false,
  }) {
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(_database),
        voiceSessionProvider.overrideWith(() => session),
        fluxerTtsServiceProvider.overrideWith(() => reading),
        streamerModeProvider.overrideWith(() => streamer),
        soundPreferencesProvider.overrideWith(() => sounds),
        appearancePreferencesProvider.overrideWith(_Appearance.new),
        effectiveAppLocaleProvider.overrideWithValue(const Locale('en', 'GB')),
        blockedUserIdsProvider.overrideWith((Ref ref) => ref.watch(blocked)),
        selfAudioStateProvider.overrideWith(
          (Ref ref) => SelfAudioState(deafened: ref.watch(deafened)),
        ),
        userSettingsStatusProvider.overrideWith(
          (Ref ref) => UserSettingsResponse.fromJson(<String, Object?>{
            ..._settingsJson,
            'status': ref.watch(dnd) ? 'dnd' : 'online',
          }),
        ),
        rosterVoiceProvider.overrideWith((Ref ref) {
          voicesCreated++;
          if (voiceThrows) {
            throw StateError('no voice');
          }
          return voice;
        }),
        rosterNameLookupProvider.overrideWithValue(
          lookup ??
              ({
                required String userId,
                required String? guildId,
                GuildMemberResponse? member,
              }) async => '*$userId*',
        ),
      ],
    );
    container.read(currentUserIdProvider.notifier).set(_me);
    if (enabled) {
      setEnabled(value: true);
    }
  }

  final FakeAsync async;
  final FakeRosterVoice voice = FakeRosterVoice();
  int voicesCreated = 0;
  final FakeVoiceSession session = FakeVoiceSession(_connected);
  final FakeTtsService reading = FakeTtsService();
  final _Streamer streamer = _Streamer();
  final _Sounds sounds = _Sounds();
  final NotifierProvider<_Value<Set<String>>, Set<String>> blocked =
      NotifierProvider<_Value<Set<String>>, Set<String>>(
        () => _Value<Set<String>>(const <String>{}),
      );
  final NotifierProvider<_Value<bool>, bool> deafened =
      NotifierProvider<_Value<bool>, bool>(() => _Value<bool>(false));
  final NotifierProvider<_Value<bool>, bool> dnd =
      NotifierProvider<_Value<bool>, bool>(() => _Value<bool>(false));
  late final ProviderContainer container;

  List<String> get said => voice.texts;

  void setEnabled({required bool value}) => container
      .read(partySettingProvider(kSpokenRosterEnabled).notifier)
      .set(value);

  VoiceStatesMap get _map =>
      container.read(voiceStatesMapProvider(_me).notifier);

  void join(String userId, {String? connection, GuildMemberResponse? member}) {
    _map.update(_voice(userId, connection: connection, member: member));
    flush();
  }

  void leave(String userId, {String? connection}) {
    _map.update(_voice(userId, connection: connection, channelId: null));
    flush();
  }

  void flush() => async.elapse(Duration.zero);

  void elapse(int ms) => async.elapse(Duration(milliseconds: ms));

  /// Starts the binding in a call with [others], and lets it settle.
  void start({List<String> others = const <String>['ada']}) {
    <String>[_me, ...others].forEach(join);
    container.listen<void>(spokenRosterBindingProvider, (_, _) {});
    elapse(3000);
    expect(said, isEmpty);
  }

  void setDeafened({required bool value}) {
    container.read(deafened.notifier).value = value;
    flush();
  }

  void dispose() {
    container.dispose();
    async.flushTimers();
  }
}

late FluxerDatabase _database;

void _test(
  String description,
  void Function(_Harness h) body, {
  bool enabled = true,
  RosterNameLookup? lookup,
  bool voiceThrows = false,
}) => test(description, () {
  fakeAsync((FakeAsync async) {
    final _Harness h = _Harness(
      async,
      enabled: enabled,
      lookup: lookup,
      voiceThrows: voiceThrows,
    );
    body(h);
    h.dispose();
  });
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => _database = openTestDatabase());

  test('is a shell binding', () {
    expect(partyShellBindings, contains(spokenRosterBindingProvider));
  });

  _test('off, it subscribes to no call and creates no voice', (_Harness h) {
    h.container.listen<void>(spokenRosterBindingProvider, (_, _) {});
    h.flush();
    expect(h.container.read(voiceStatesMapProvider(_me).exists), isFalse);
    expect(h.container.read(voiceSessionProvider.exists), isFalse);
    expect(h.voicesCreated, 0);
  }, enabled: false);

  _test('says who joined and left, at the text-to-speech speed', (_Harness h) {
    h
      ..start()
      ..join('sam')
      ..elapse(1199);
    expect(h.said, isEmpty);
    h.elapse(1);
    expect(h.voice.calls.single, (
      text: 'sam joined',
      rate: 1.5,
      volume: 1.0,
      language: 'en-GB',
    ));
    h.voice.finish();
    h
      ..leave('ada')
      ..elapse(2500);
    expect(h.said, <String>['sam joined', 'ada left']);
  });

  _test('a squad arriving is one sentence', (_Harness h) {
    h
      ..start()
      ..join('sam')
      ..join('kim')
      ..join('lee')
      ..elapse(1200);
    expect(h.said, <String>['sam and 2 others joined']);
  });

  _test('own second device and a friend changing device are silent', (
    _Harness h,
  ) {
    h
      ..start()
      ..join(_me, connection: 'my-phone')
      ..join('ada', connection: 'ada-phone')
      ..leave('ada')
      ..leave(_me, connection: 'my-phone')
      ..elapse(20000);
    expect(h.said, isEmpty);
    h
      ..leave('ada', connection: 'ada-phone')
      ..elapse(2500);
    expect(h.said, <String>['ada left']);
  });

  _test('a resumed session replays silently and settles again', (_Harness h) {
    h
      ..start()
      ..join('sam');
    h.container.read(gatewaySessionRecoveryProvider.notifier).bump();
    h
      ..join('kim')
      ..elapse(2999)
      ..leave('kim')
      ..elapse(5000);
    expect(h.said, isEmpty);
    h
      ..join('lee')
      ..elapse(1200);
    expect(h.said, <String>['lee joined']);
  });

  _test('a full recovery that refills the list in part is silent', (
    _Harness h,
  ) {
    h.start(others: <String>['ada', 'sam']);
    h.container.read(gatewaySessionRecoveryProvider.notifier).bump();
    h._map.clear();
    h
      ..join(_me)
      ..join('ada')
      ..elapse(10000)
      // Sam's next mute puts them back on the list.
      ..join('sam')
      ..elapse(10000);
    expect(h.said, isEmpty);
  });

  _test('a region swap is silent; a reconnect stops the sentence', (
    _Harness h,
  ) {
    h.start();
    h.session.sessionState = _connected.copyWith(
      isReconnecting: true,
      reconnectKind: VoiceReconnectKind.regionSwap,
    );
    h.elapse(20000);
    expect(h.said, isEmpty);
    h
      ..join('sam')
      ..elapse(1200);
    expect(h.said, <String>['sam joined']);
    h.session.sessionState = _connected.copyWith(
      isReconnecting: true,
      reconnectKind: VoiceReconnectKind.sdkReconnecting,
    );
    h.flush();
    expect(h.voice.stops, 1);
  });

  _test('leaving the call drops what was not said', (_Harness h) {
    h
      ..start()
      ..join('sam');
    h.session.sessionState = const VoiceSessionState();
    h.elapse(20000);
    expect(h.said, isEmpty);
    expect(h.async.pendingTimers, isEmpty);
  });

  _test('waits for messages being read, also between two of them', (
    _Harness h,
  ) {
    h
      ..start()
      ..reading.show(isSpeaking: true)
      ..join('sam')
      ..elapse(5000);
    expect(h.said, isEmpty);
    h.reading
      ..show(isSpeaking: false)
      ..show(isSpeaking: true);
    h.elapse(1000);
    h.reading.show(isSpeaking: false);
    h.elapse(299);
    h.reading.show(isSpeaking: true);
    h.elapse(1000);
    expect(h.said, isEmpty);
    h.reading.show(isSpeaking: false);
    h.elapse(299);
    expect(h.said, isEmpty);
    h.elapse(1);
    expect(h.said, <String>['sam joined']);
  });

  _test('news older than 12 seconds is not said after a long message', (
    _Harness h,
  ) {
    h
      ..start()
      ..reading.show(isSpeaking: true)
      ..join('sam')
      ..elapse(12000)
      ..reading.show(isSpeaking: false)
      ..elapse(5000);
    expect(h.said, isEmpty);
    expect(h.async.pendingTimers, isEmpty);
  });

  _test('a message stops the announcement, which is not repeated', (
    _Harness h,
  ) {
    h
      ..start()
      ..join('sam')
      ..elapse(1200);
    expect(h.said, <String>['sam joined']);
    h.reading.show(isSpeaking: true);
    expect(h.voice.stops, 1);
    h
      ..elapse(1000)
      ..reading.show(isSpeaking: false)
      ..elapse(20000);
    expect(h.said, <String>['sam joined']);
  });

  _test('the settings sample goes first', (_Harness h) {
    void sample({required bool active}) => h.container
        .read(rosterSampleActiveProvider.notifier)
        .set(active: active);
    h.start();
    sample(active: true);
    h
      ..join('sam')
      ..elapse(3000);
    expect(h.said, isEmpty);
    sample(active: false);
    h.flush();
    expect(h.said, <String>['sam joined']);
    sample(active: true);
    expect(h.voice.stops, 1);
  });

  <String, void Function(_Harness h, {required bool closed})>{
    'deafened': (_Harness h, {required bool closed}) =>
        h.setDeafened(value: closed),
    'Do Not Disturb': (_Harness h, {required bool closed}) =>
        h.container.read(h.dnd.notifier).value = closed,
    'streamer mode': (_Harness h, {required bool closed}) => h.streamer.shown =
        StreamerModeState(autoEnable: false, manualEnabled: closed),
    'all sounds off': (_Harness h, {required bool closed}) =>
        h.sounds.shown = SoundPreferencesState(allSoundsDisabled: closed),
    'sound volume 0': (_Harness h, {required bool closed}) =>
        h.sounds.shown = SoundPreferencesState(masterVolume: closed ? 0 : 50),
    'own volume 0': (_Harness h, {required bool closed}) => h.container
        .read(partySettingProvider(kSpokenRosterVolume).notifier)
        .set(closed ? 0 : 50),
  }.forEach((
    String name,
    void Function(_Harness h, {required bool closed}) set,
  ) {
    _test('$name stops the sentence and leaves no backlog', (_Harness h) {
      h
        ..start()
        ..join('sam')
        ..elapse(1200);
      expect(h.said, <String>['sam joined']);
      set(h, closed: true);
      h.flush();
      expect(h.voice.stops, 1);
      h
        ..join('kim')
        ..elapse(5000);
      set(h, closed: false);
      h.elapse(20000);
      expect(h.said, <String>['sam joined']);
      h
        ..join('lee')
        ..elapse(1200);
      expect(h.said, <String>['sam joined', 'lee joined']);
    });
  });

  _test('streamer mode that hides personal information hides the name', (
    _Harness h,
  ) {
    h.start();
    h.streamer.shown = const StreamerModeState(
      autoEnable: false,
      manualEnabled: true,
      disableSounds: false,
    );
    h
      ..join('sam')
      ..elapse(1200);
    expect(h.said, <String>['Someone joined']);
  });

  _test('the volume is the sound volume times its own', (_Harness h) {
    h.start();
    h.sounds.shown = const SoundPreferencesState(masterVolume: 50);
    h.container
        .read(partySettingProvider(kSpokenRosterVolume).notifier)
        .set(50);
    h
      ..join('sam')
      ..elapse(1200);
    expect(h.voice.calls.single.volume, closeTo(0.25, 1e-9));
  });

  _test('blocking and unblocking someone is silent', (_Harness h) {
    h.start(others: <String>['ada', 'troll']);
    h.container.read(h.blocked.notifier).value = <String>{'troll'};
    h.elapse(20000);
    h.container.read(h.blocked.notifier).value = <String>{};
    h.elapse(20000);
    expect(h.said, isEmpty);
    h.container.read(h.blocked.notifier).value = <String>{'troll'};
    h
      ..flush()
      ..leave('troll')
      ..elapse(20000);
    expect(h.said, isEmpty);
  });

  _test('a refreshed, equal block list drops nothing', (_Harness h) {
    h
      ..start()
      ..join('sam');
    h.container.read(h.blocked.notifier).value = <String>{};
    h.elapse(1200);
    expect(h.said, <String>['sam joined']);
  });

  final List<(String, String?, String?)> asked = <(String, String?, String?)>[];
  _test(
    'names are asked for with the server and the profile in the voice event, '
    'also for someone who has left',
    (_Harness h) {
      h
        ..start()
        ..join('sam', member: _member('Tank'))
        ..elapse(1200);
      expect(asked, <(String, String?, String?)>[('sam', 'g', 'Tank')]);
      expect(h.said, <String>['Tank joined']);
      h.voice.finish();
      // The event of a leave carries no profile, and the list has lost Sam.
      h.leave('sam');
      expect(
        h.container
            .read(voiceStatesMapProvider(_me))
            .values
            .where((VoiceState s) => s.userId == 'sam' && s.channelId != null),
        isEmpty,
      );
      h.elapse(2500);
      expect(asked.skip(1), <(String, String?, String?)>[('sam', 'g', 'Tank')]);
      expect(h.said, <String>['Tank joined', 'Tank left']);
    },
    lookup:
        ({
          required String userId,
          required String? guildId,
          GuildMemberResponse? member,
        }) async {
          asked.add((userId, guildId, member?.nick));
          return member?.nick;
        },
  );

  final Completer<String?> openLookup = Completer<String?>();
  _test(
    'an account switch while a name is looked up says nothing',
    (_Harness h) {
      h
        ..start()
        ..join('sam');
      h.container.read(currentUserIdProvider.notifier).set('someone-else');
      h.flush();
      openLookup.complete('Sam');
      h.elapse(20000);
      expect(h.said, isEmpty);
    },
    lookup:
        ({
          required String userId,
          required String? guildId,
          GuildMemberResponse? member,
        }) => openLookup.future,
  );

  _test(
    'a lookup that fails or never ends says "Someone"',
    (_Harness h) {
      h
        ..start()
        ..join('fails')
        ..elapse(1200);
      expect(h.said, <String>['Someone joined']);
      h.voice.finish();
      h
        ..join('hangs')
        ..elapse(1200);
      expect(h.said, <String>['Someone joined', 'Someone joined']);
    },
    lookup:
        ({
          required String userId,
          required String? guildId,
          GuildMemberResponse? member,
        }) => userId == 'hangs'
        ? Completer<String?>().future
        : Future<String?>.error(StateError('closed')),
  );

  _test('one person going in and out is said four times a minute at most', (
    _Harness h,
  ) {
    h.start();
    for (int i = 0; i < 4; i++) {
      h
        ..join('sam')
        ..elapse(1200)
        ..voice.finish()
        ..leave('sam')
        ..elapse(2500)
        ..voice.finish();
    }
    expect(h.said, hasLength(4));
  });

  _test('three failures in a row, then quiet until the next call', (
    _Harness h,
  ) {
    h.start();
    for (final (String user, RosterVoiceOutcome outcome)
        in <(String, RosterVoiceOutcome)>[
          ('a', RosterVoiceOutcome.failed),
          ('b', RosterVoiceOutcome.unavailable),
          ('c', RosterVoiceOutcome.failed),
        ]) {
      h
        ..join(user)
        ..elapse(1200)
        ..voice.finish(outcome)
        ..flush();
    }
    expect(h.said, hasLength(3));
    h
      ..join('d')
      ..elapse(20000);
    expect(h.said, hasLength(3));

    h.session.sessionState = const VoiceSessionState();
    h.flush();
    h.session.sessionState = _connected;
    h
      ..elapse(3000)
      ..join('e')
      ..elapse(1200);
    expect(h.said, hasLength(4));
  });

  _test('an announcement that is said starts the failure count over', (
    _Harness h,
  ) {
    h.start();
    for (final (String user, RosterVoiceOutcome outcome)
        in <(String, RosterVoiceOutcome)>[
          ('a', RosterVoiceOutcome.failed),
          ('b', RosterVoiceOutcome.failed),
          ('c', RosterVoiceOutcome.finished),
          ('d', RosterVoiceOutcome.failed),
          ('e', RosterVoiceOutcome.failed),
        ]) {
      h
        ..join(user)
        ..elapse(1200)
        ..voice.finish(outcome)
        ..flush();
    }
    expect(h.said, hasLength(5));
    h
      ..join('f')
      ..elapse(1200);
    expect(h.said.skip(5), <String>['f joined']);
  });

  _test('switching it off mid-sentence stops it, with no timer left', (
    _Harness h,
  ) {
    h
      ..start()
      ..join('sam')
      ..elapse(1200)
      ..join('kim')
      ..setEnabled(value: false)
      ..flush();
    expect(h.voice.stops, 1);
    h.elapse(20000);
    expect(h.said, <String>['sam joined']);
  });

  _test('a dependency that throws does not escape the build', (_Harness h) {
    h.container.listen<void>(
      spokenRosterBindingProvider,
      (_, _) {},
      onError: (Object error, _) => fail('escaped: $error'),
    );
    h.flush();
    expect(
      () => h.container.read(spokenRosterBindingProvider),
      returnsNormally,
    );
    expect(h.voicesCreated, greaterThan(0));
  }, voiceThrows: true);

  test('dispose stops the voice and leaves no timers', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(async)
        ..start()
        // Lets the settings store's delayed write happen.
        ..elapse(20000)
        ..join('sam')
        ..elapse(1200)
        ..join('kim')
        ..container.dispose();
      async.flushMicrotasks();
      expect(h.voice.stops, 1);
      expect(async.pendingTimers, isEmpty);

      final _Harness waiting = _Harness(async)
        ..start()
        ..elapse(20000)
        ..join('sam');
      expect(async.pendingTimers, hasLength(1));
      waiting.container.dispose();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });
}
