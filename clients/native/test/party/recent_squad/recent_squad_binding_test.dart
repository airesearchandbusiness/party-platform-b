import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_binding.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_call.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_settings.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/open_test_database.dart';
import '../voice_rejoin/support/rejoin_fakes.dart'
    show FakeGatewayReady, FakeVoiceSession;
import 'support/recent_squad_fakes.dart';

const VoiceSessionState _connected = VoiceSessionState(
  isConnected: true,
  guildId: kGuild,
  channelId: kChannel,
);

VoiceState _voice(
  String userId, {
  String? guildId = kGuild,
  String? channelId = kChannel,
  bool selfMute = false,
}) => VoiceState(
  userId: userId,
  guildId: guildId,
  channelId: channelId,
  connectionId: 'conn-$userId',
  selfMute: selfMute,
);

class _Harness {
  _Harness(
    this.async, {
    VoiceSessionState session = const VoiceSessionState(),
    this.friends = const <Friend>[],
    bool ready = true,
    bool enabled = true,
    List<Override> extra = const <Override>[],
  }) : session = FakeVoiceSession(session) {
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(_database),
        recentSquadClockProvider.overrideWithValue(
          () => kStart + async.elapsed.inMilliseconds,
        ),
        voiceSessionProvider.overrideWith(() => this.session),
        gatewayReadyProvider.overrideWith(
          () => FakeGatewayReady(initial: ready),
        ),
        friendsListProvider.overrideWith((Ref ref) async* {
          yield friends;
          yield* friendUpdates.stream;
        }),
        ...extra,
      ],
    );
    container.read(currentUserIdProvider.notifier).set(kMe);
    if (!enabled) {
      setEnabled(value: false);
    }
  }

  final FakeAsync async;
  final List<Friend> friends;
  final FakeVoiceSession session;
  final StreamController<List<Friend>> friendUpdates =
      StreamController<List<Friend>>.broadcast();
  late final ProviderContainer container;

  void start() {
    container.listen<void>(partyRecentSquadBindingProvider, (_, _) {});
    flush();
  }

  void flush() => async.elapse(const Duration(milliseconds: 1));

  void setEnabled({required bool value}) => container
      .read(partySettingProvider(kPartyRecentSquadEnabled).notifier)
      .set(value);

  void join(VoiceState state) =>
      container.read(voiceStatesMapProvider(kMe).notifier).update(state);

  void leave(String userId) => join(_voice(userId, channelId: null));

  void elapse(Duration duration) => async.elapse(duration);

  List<RecentSquadEntry> get entries =>
      container.read(partyRecentSquadProvider).entries;

  List<String> get ids => idsOf(entries)..sort();

  /// Periodic timers other than the store's one-shot write delay.
  int get periodicTimers =>
      async.pendingTimers.where((FakeTimer t) => t.isPeriodic).length;

  void dispose() {
    container.dispose();
    unawaited(friendUpdates.close());
    async.flushTimers(timeout: const Duration(minutes: 1));
  }
}

late FluxerDatabase _database;

final FutureProvider<void> _loadUsersProvider = FutureProvider<void>(
  (Ref ref) => prefetchVoiceParticipantUsers(ref, <String>{
    'a',
    'b',
    'robot',
    'official',
  }),
);

void _run(void Function(FakeAsync async) body) => fakeAsync(body);

const Duration _twoMinutes = Duration(minutes: 2);

void main() {
  setUp(() async {
    _database = openTestDatabase();
    await _database.userDao.upsertUsers(<UsersCompanion>[
      userRow('a', globalName: 'Kestrel'),
      userRow('b', username: 'bram'),
      userRow('robot', bot: true),
      userRow('official', system: true),
    ]);
    // The database does not answer under fakeAsync, so the names are read
    // beforehand, like the app does before it connects.
    clearVoiceParticipantUsersCache();
    addTearDown(clearVoiceParticipantUsersCache);
    final ProviderContainer loader = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(_database),
      ],
    );
    await loader.read(_loadUsersProvider.future);
    loader.dispose();
  });

  test('is a shell binding', () {
    expect(partyShellBindings, contains(partyRecentSquadBindingProvider));
  });

  test(
    'records a call already running at the start, without self and bots',
    () {
      _run((FakeAsync async) {
        final _Harness h = _Harness(async, session: _connected);
        <String>[
          kMe,
          'a',
          'b',
          'robot',
          'official',
        ].map(_voice).forEach(h.join);
        h
          ..start()
          ..elapse(_twoMinutes);
        h.session.sessionState = const VoiceSessionState();
        h.flush();
        expect(h.ids, <String>['a', 'b']);
        final RecentSquadEntry a = h.entries.firstWhere(
          (RecentSquadEntry e) => e.userId == 'a',
        );
        expect(a.name, 'Kestrel');
        expect(a.guildId, kGuild);
        expect(a.channelId, kChannel);
        expect(a.togetherMs, closeTo(_twoMinutes.inMilliseconds, kSecond));
        expect(h.entries.last.name, isNotEmpty);
        h.dispose();
      });
    },
  );

  test('muting changes nothing in the roster', () {
    _run((FakeAsync async) {
      final _Harness h = _Harness(async, session: _connected)
        ..join(_voice('a'))
        ..start();
      int changes = 0;
      h.container.listen<RecentSquadRoster?>(
        recentSquadRosterProvider,
        (_, _) => changes++,
      );
      int writes = 0;
      h.container.listen<RecentSquadState>(
        partyRecentSquadProvider,
        (_, _) => writes++,
      );
      h.elapse(_twoMinutes);
      for (int i = 0; i < 6; i++) {
        h
          ..join(_voice('a', selfMute: i.isEven))
          ..flush();
      }
      expect(changes, 0);
      expect(writes, 0);
      h.dispose();
    });
  });

  test('the timer runs only during a call and writes it down', () {
    _run((FakeAsync async) {
      final _Harness h = _Harness(async)..start();
      expect(h.periodicTimers, 0);
      h.join(_voice('a'));
      h.session.sessionState = _connected;
      h.flush();
      expect(h.periodicTimers, 1);
      h.elapse(const Duration(minutes: 4));
      expect(h.ids, isEmpty);
      h.elapse(const Duration(minutes: 1));
      expect(h.ids, <String>['a']);
      h.session.sessionState = const VoiceSessionState();
      h.flush();
      expect(h.periodicTimers, 0);

      h.session.sessionState = _connected;
      h.flush();
      expect(h.periodicTimers, 1);
      h.container.dispose();
      expect(h.periodicTimers, 0);
      h.dispose();
    });
  });

  test('time stands still while the connection is rebuilt', () {
    _run((FakeAsync async) {
      final _Harness h = _Harness(async, session: _connected)
        ..join(_voice('a'))
        ..start()
        ..elapse(_twoMinutes);
      h.session.sessionState = const VoiceSessionState(
        isConnecting: true,
        isReconnecting: true,
        guildId: kGuild,
        channelId: kChannel,
      );
      h.elapse(const Duration(minutes: 3));
      h.session.sessionState = _connected;
      h.elapse(_twoMinutes);
      h.session.sessionState = const VoiceSessionState();
      h.flush();
      expect(h.entries.single.togetherMs, closeTo(4 * kMinute, kSecond));
      h.dispose();
    });
  });

  test('switching off ends the call, switching on starts from then', () {
    _run((FakeAsync async) {
      final _Harness h = _Harness(async, session: _connected)
        ..join(_voice('a'))
        ..start()
        ..elapse(_twoMinutes)
        ..setEnabled(value: false)
        ..flush();
      expect(h.ids, <String>['a'], reason: 'the time before counts');
      expect(h.periodicTimers, 0);
      expect(h.container.read(recentSquadRosterProvider.exists), isFalse);
      h
        ..join(_voice('b'))
        ..elapse(const Duration(minutes: 30));
      expect(h.ids, <String>['a']);
      h
        ..setEnabled(value: true)
        ..elapse(_twoMinutes);
      h.session.sessionState = const VoiceSessionState();
      h.flush();
      expect(h.ids, <String>['a', 'b']);
      expect(
        h.entries
            .firstWhere((RecentSquadEntry e) => e.userId == 'b')
            .togetherMs,
        closeTo(2 * kMinute, kSecond),
      );
      h.dispose();
    });
  });

  test('blocked people are known before the first roster', () {
    _run((FakeAsync async) {
      final _Harness h =
          _Harness(
              async,
              session: _connected,
              friends: <Friend>[friendOf('a', FriendStatus.blocked)],
            )
            ..join(_voice('a'))
            ..join(_voice('b'))
            ..start()
            ..elapse(const Duration(minutes: 6));
      expect(h.ids, <String>['b']);
      h.dispose();
    });
  });

  test('blocking with the switch off still removes the person', () {
    _run((FakeAsync async) {
      final _Harness h = _Harness(async, enabled: false);
      storeEntries(h.container, <RecentSquadEntry>[entryOf('a'), entryOf('b')]);
      h.start();
      expect(h.ids, <String>['a', 'b']);
      h.friendUpdates.add(<Friend>[friendOf('a', FriendStatus.blocked)]);
      h.flush();
      expect(h.ids, <String>['b']);
      expect(storedIds(h.container), <String>['b']);
      h.dispose();
    });
  });

  test('an empty friends list before READY does not unblock anyone', () {
    _run((FakeAsync async) {
      final _Harness h =
          _Harness(
              async,
              session: _connected,
              ready: false,
              friends: <Friend>[friendOf('a', FriendStatus.blocked)],
            )
            ..join(_voice('a'))
            ..start();
      h.friendUpdates.add(const <Friend>[]);
      h.elapse(const Duration(minutes: 6));
      expect(h.ids, isEmpty);
      h.dispose();
    });
  });

  for (final String kind in <String>['group', 'one-to-one']) {
    test('a $kind call is recorded without a community', () {
      _run((FakeAsync async) {
        final _Harness h = _Harness(
          async,
          session: const VoiceSessionState(isConnected: true, channelId: 'dm'),
        );
        final List<String> people = kind == 'group'
            ? <String>['a', 'b']
            : <String>['a'];
        for (final String id in people) {
          h.join(_voice(id, guildId: null, channelId: 'dm'));
        }
        h
          ..start()
          ..elapse(const Duration(minutes: 6));
        expect(h.ids, people);
        expect(h.entries.first.guildId, isNull);
        expect(h.entries.first.channelId, 'dm');
        h.dispose();
      });
    });
  }

  test('a throwing roster does not escape', () {
    _run((FakeAsync async) {
      final _Harness h = _Harness(
        async,
        session: _connected,
        extra: <Override>[
          recentSquadRosterProvider.overrideWith(
            (Ref ref) => throw StateError('broken'),
          ),
        ],
      );
      expect(h.start, returnsNormally);
      h.elapse(const Duration(minutes: 6));
      expect(h.ids, isEmpty);
      expect(h.periodicTimers, 0);
      h.dispose();
    });
  });

  test('a throwing controller does not escape', () {
    _run((FakeAsync async) {
      final _Harness h = _Harness(
        async,
        session: _connected,
        extra: <Override>[
          partyRecentSquadProvider.overrideWith(_BrokenController.new),
        ],
      )..join(_voice('a'));
      expect(h.start, returnsNormally);
      h
        ..elapse(const Duration(minutes: 6))
        ..dispose();
    });
  });
}

class _BrokenController extends RecentSquadController {
  @override
  RecentSquadState build() => throw StateError('broken store');
}
