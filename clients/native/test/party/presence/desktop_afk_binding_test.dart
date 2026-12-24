import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/party/presence/desktop_afk_binding.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import 'support/presence_fixtures.dart';

class _Holder<T> extends Notifier<T> {
  _Holder(this._initial);

  final T _initial;

  @override
  T build() => _initial;

  T get value => state;

  set value(T next) => state = next;
}

class _Harness {
  _Harness({
    UserSettingsResponse? settings,
    bool settingsLoaded = true,
    bool hasToken = true,
  }) : connection = RecordingPresenceConnection() {
    _connection =
        NotifierProvider<_Holder<GatewayConnection>, GatewayConnection>(
          () => _Holder<GatewayConnection>(connection),
        );
    _settings =
        NotifierProvider<_Holder<UserSettingsResponse?>, UserSettingsResponse?>(
          () => _Holder<UserSettingsResponse?>(
            settingsLoaded ? settings ?? presenceTestSettings() : null,
          ),
        );
    container = ProviderContainer(
      overrides: <Override>[
        gatewayConnectionProvider.overrideWith(
          (Ref ref) => ref.watch(_connection),
        ),
        gatewayHasAuthTokenProvider.overrideWithValue(hasToken),
        userSettingsStatusProvider.overrideWith(
          (Ref ref) => ref.watch(_settings),
        ),
      ],
    );
    _binding = Provider<void>((Ref ref) {
      bindPartyDesktopAfk(
        ref,
        idleSource: () => idle,
        inVoice: () {
          if (voiceReadFailures > 0) {
            voiceReadFailures -= 1;
            throw StateError('voice session failed');
          }
          return inVoice;
        },
        fullScreenGame: () {
          gameReads += 1;
          return fullScreenGame;
        },
      );
    });
  }

  RecordingPresenceConnection connection;
  late final ProviderContainer container;
  late final NotifierProvider<_Holder<GatewayConnection>, GatewayConnection>
  _connection;
  late final NotifierProvider<
    _Holder<UserSettingsResponse?>,
    UserSettingsResponse?
  >
  _settings;
  late final Provider<void> _binding;

  Duration? idle = Duration.zero;
  bool inVoice = false;

  /// What the full-screen game check answers; null is unknown.
  bool? fullScreenGame = false;

  /// How often the binding asked whether a full-screen game is in front.
  int gameReads = 0;

  /// How many of the next voice reads throw.
  int voiceReadFailures = 0;

  /// Binds the way the app does: the startup bindings read the coordinator
  /// once, while the UI keeps the gateway connection and the user settings
  /// watched. With [uiWatchesConnection] false nothing outside the binding
  /// listens to the gateway connection, so Riverpod pauses the binding's own
  /// listener on it.
  void bind({bool uiWatchesConnection = true}) {
    if (uiWatchesConnection) {
      container.listen<GatewayConnection>(gatewayConnectionProvider, (_, _) {});
    }
    container
      ..listen<UserSettingsResponse?>(userSettingsStatusProvider, (_, _) {})
      ..read(_binding);
  }

  UserSettingsResponse? get settings => container.read(_settings);

  set settings(UserSettingsResponse? value) =>
      container.read(_settings.notifier).value = value;

  void reconnect() {
    connection = RecordingPresenceConnection();
    container.read(_connection.notifier).value = connection;
  }

  List<bool> afkSent() =>
      connection.presenceUpdates.map((GatewayPresence p) => p.afk).toList();
}

void main() {
  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.windows);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('sends nothing while the player is at the PC', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..bind();
      addTearDown(h.container.dispose);

      h.idle = const Duration(minutes: 2);
      async.elapse(const Duration(minutes: 10));

      expect(h.connection.presenceUpdates, isEmpty);
    });
  });

  test('idle crossing the timeout sends one afk presence', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..bind();
      addTearDown(h.container.dispose);

      h.idle = const Duration(minutes: 4, seconds: 50);
      async.elapse(const Duration(seconds: 15));
      expect(h.connection.presenceUpdates, isEmpty);

      h.idle = const Duration(minutes: 5, seconds: 5);
      async.elapse(const Duration(seconds: 15));
      expect(h.afkSent(), <bool>[true]);

      final GatewayPresence sent = h.connection.presenceUpdates.single;
      expect(sent.status, 'online');
      expect(sent.mobile, isFalse);

      // Repeated polls while still away send nothing more.
      h.idle = const Duration(minutes: 30);
      async.elapse(const Duration(minutes: 5));
      expect(h.afkSent(), <bool>[true]);
    });
  });

  test('coming back clears afk within 2 seconds', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..bind();
      addTearDown(h.container.dispose);

      h.idle = const Duration(minutes: 6);
      async.elapse(const Duration(seconds: 15));
      expect(h.afkSent(), <bool>[true]);

      h.idle = Duration.zero;
      async.elapse(const Duration(seconds: 2));
      expect(h.afkSent(), <bool>[true, false]);

      // Back at the PC: repeated polls send nothing more.
      async.elapse(const Duration(minutes: 2));
      expect(h.afkSent(), <bool>[true, false]);
    });
  });

  test('uses the push inactive timeout from user settings', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(
        settings: presenceTestSettings(afkTimeoutSeconds: 600),
      )..bind();
      addTearDown(h.container.dispose);

      h.idle = const Duration(minutes: 7);
      async.elapse(const Duration(seconds: 30));
      expect(h.connection.presenceUpdates, isEmpty);

      h.idle = const Duration(minutes: 10);
      async.elapse(const Duration(seconds: 15));
      expect(h.afkSent(), <bool>[true]);
    });
  });

  test('never reports afk while in voice', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..inVoice = true
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);

      async.elapse(const Duration(minutes: 10));
      expect(h.connection.presenceUpdates, isEmpty);
    });
  });

  test('joining voice while away clears afk', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);
      expect(h.afkSent(), <bool>[true]);

      h.inVoice = true;
      async.elapse(const Duration(seconds: 2));
      expect(h.afkSent(), <bool>[true, false]);
    });
  });

  test('keeps the visible status from settings', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(settings: presenceTestSettings(status: 'dnd'))
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);

      expect(h.connection.presenceUpdates.single.status, 'dnd');
      expect(h.connection.presenceUpdates.single.afk, isTrue);

      // A status change while away is sent, still away.
      h.settings = presenceTestSettings(status: 'invisible');
      async.elapse(Duration.zero);
      expect(h.connection.presenceUpdates.last.status, 'invisible');
      expect(h.connection.presenceUpdates.last.afk, isTrue);
    });
  });

  test('a gateway reconnect re-sends the current presence', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);
      expect(h.afkSent(), <bool>[true]);

      h.reconnect();
      async.elapse(Duration.zero);
      expect(h.afkSent(), <bool>[true]);
    });
  });

  test('a new connection gets afk even when nothing else watches it', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..idle = const Duration(hours: 1)
        ..bind(uiWatchesConnection: false);
      addTearDown(h.container.dispose);
      expect(h.afkSent(), <bool>[true]);

      h.reconnect();
      async.elapse(const Duration(seconds: 15));
      expect(h.afkSent(), <bool>[true]);
    });
  });

  test('a failed poll does not stop polling', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..bind();
      addTearDown(h.container.dispose);

      h.voiceReadFailures = 1;
      async.elapse(const Duration(seconds: 15));
      expect(h.voiceReadFailures, 0);
      expect(h.connection.presenceUpdates, isEmpty);

      h.idle = const Duration(hours: 1);
      async.elapse(const Duration(seconds: 15));
      expect(h.afkSent(), <bool>[true]);
    });
  });

  test('session recovery re-sends the current presence', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);
      expect(h.afkSent(), <bool>[true]);

      h.container.read(gatewaySessionRecoveryProvider.notifier).bump();
      expect(h.afkSent(), <bool>[true, true]);
    });
  });

  test('sends nothing without an auth token', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(hasToken: false)
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);

      async.elapse(const Duration(minutes: 1));
      expect(h.connection.presenceUpdates, isEmpty);
    });
  });

  test('waits for user settings before sending', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(settingsLoaded: false)
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);

      async.elapse(const Duration(seconds: 30));
      expect(h.connection.presenceUpdates, isEmpty);

      h.settings = presenceTestSettings(status: 'invisible');
      async.elapse(Duration.zero);
      expect(h.connection.presenceUpdates.single.status, 'invisible');
      expect(h.connection.presenceUpdates.single.afk, isTrue);
    });
  });

  test('an unmeasurable idle time never reports afk', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..idle = null
        ..bind();
      addTearDown(h.container.dispose);

      async.elapse(const Duration(minutes: 30));
      expect(h.connection.presenceUpdates, isEmpty);
    });
  });

  test('stops polling when disposed', () {
    fakeAsync((FakeAsync async) {
      int reads = 0;
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          userSettingsStatusProvider.overrideWithValue(presenceTestSettings()),
          gatewayConnectionProvider.overrideWithValue(
            RecordingPresenceConnection(),
          ),
        ],
      );
      final Provider<void> binding = Provider<void>((Ref ref) {
        bindPartyDesktopAfk(
          ref,
          idleSource: () {
            reads += 1;
            return Duration.zero;
          },
          inVoice: () => false,
        );
      });
      container.read(binding);
      async.elapse(const Duration(seconds: 30));
      expect(reads, 3);

      container.dispose();
      async.elapse(const Duration(minutes: 1));
      expect(reads, 3);
      expect(async.pendingTimers, isEmpty);
    });
  });

  group('full-screen game in front', () {
    test('a controller-only player in a full-screen game is not away', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..fullScreenGame = true
          ..idle = const Duration(hours: 1)
          ..bind();
        addTearDown(h.container.dispose);

        async.elapse(const Duration(minutes: 10));
        expect(h.connection.presenceUpdates, isEmpty);
        // Present, so the poll stays at the slow rate.
        expect(h.gameReads, 1 + 10 * 4);
      });
    });

    test('the game closing reports away on the next poll', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..fullScreenGame = true
          ..idle = const Duration(hours: 1)
          ..bind();
        addTearDown(h.container.dispose);
        expect(h.connection.presenceUpdates, isEmpty);

        h.fullScreenGame = false;
        async.elapse(kPartyDesktopAfkPollPresent);
        expect(h.afkSent(), <bool>[true]);
      });
    });

    test('a game brought to the front while away sends the foreground '
        'presence on the next fast poll, once', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..idle = const Duration(hours: 1)
          ..bind();
        addTearDown(h.container.dispose);
        expect(h.afkSent(), <bool>[true]);

        // Controller only: Windows still sees no input.
        h.fullScreenGame = true;
        async.elapse(kPartyDesktopAfkPollAway);
        expect(h.afkSent(), <bool>[true, false]);

        // Still in the game: no duplicate presence.
        async.elapse(const Duration(minutes: 5));
        expect(h.afkSent(), <bool>[true, false]);

        // Game closed: away again, once.
        h.fullScreenGame = false;
        async.elapse(kPartyDesktopAfkPollPresent + const Duration(minutes: 1));
        expect(h.afkSent(), <bool>[true, false, true]);
      });
    });

    test('a game left open for three hours without input is away, and any '
        'input brings the player back', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..idle = const Duration(hours: 2, minutes: 59)
          ..fullScreenGame = true
          ..bind();
        async.elapse(const Duration(seconds: 30));
        expect(h.afkSent(), isEmpty);

        h.idle = const Duration(hours: 3);
        async.elapse(kPartyDesktopAfkPollPresent);
        expect(h.afkSent(), <bool>[true]);

        h.idle = Duration.zero;
        async.elapse(kPartyDesktopAfkPollAway);
        expect(h.afkSent(), <bool>[true, false]);
        h.container.dispose();
      });
    });

    test('an unknown game reading counts as no game', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..fullScreenGame = null
          ..idle = const Duration(hours: 1)
          ..bind();
        addTearDown(h.container.dispose);
        expect(h.afkSent(), <bool>[true]);
      });
    });

    test('is not checked before the timeout or in voice', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..fullScreenGame = true
          ..idle = const Duration(minutes: 2)
          ..bind();
        addTearDown(h.container.dispose);

        async.elapse(const Duration(minutes: 1));
        expect(h.gameReads, 0);

        h
          ..idle = const Duration(hours: 1)
          ..inVoice = true;
        async.elapse(const Duration(minutes: 1));
        expect(h.gameReads, 0);
        expect(h.connection.presenceUpdates, isEmpty);
      });
    });

    test('in voice with no game is still not away', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..inVoice = true
          ..fullScreenGame = false
          ..idle = const Duration(hours: 1)
          ..bind();
        addTearDown(h.container.dispose);

        async.elapse(const Duration(minutes: 1));
        expect(h.connection.presenceUpdates, isEmpty);
      });
    });

    test('off Windows the game is never checked', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()
          ..idle = const Duration(hours: 1)
          ..bind();
        addTearDown(h.container.dispose);

        async.elapse(const Duration(minutes: 1));
        expect(h.gameReads, 0);
        expect(h.connection.presenceUpdates, isEmpty);
      });
    });
  });

  test('does nothing off Windows', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..idle = const Duration(hours: 1)
        ..bind();
      addTearDown(h.container.dispose);

      async.elapse(const Duration(minutes: 1));
      expect(h.connection.presenceUpdates, isEmpty);
      expect(async.pendingTimers, isEmpty);
    });
  });
}
