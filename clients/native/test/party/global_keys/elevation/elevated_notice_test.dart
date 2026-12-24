import 'dart:convert';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/push/notification/tap_handler.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_policy.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';
import 'package:fluxer_app/party/global_keys/elevation/windows_elevation.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../helpers/instance_runtime_config_override.dart';
import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';
import '../../desktop_toasts/support/fake_windows_notifications.dart';

final String _kProduct = InstanceRuntimeConfig.defaults.productName;

const ForegroundElevation _game = ForegroundElevation(
  blocked: true,
  pid: 42,
  programName: 'game.exe',
);

class _FakeAttention extends WindowAttentionNotifier {
  _FakeAttention(this._initial);

  final WindowAttention _initial;

  @override
  WindowAttention build() => _initial;

  // Stands in for the platform event; a setter would not read like one.
  // ignore: use_setters_to_change_properties
  void set(WindowAttention value) => state = value;
}

class _Flag extends Notifier<bool> {
  _Flag(this._initial);

  final bool _initial;

  @override
  bool build() => _initial;

  // Stands in for the app state it replaces.
  // ignore: use_setters_to_change_properties
  void set({required bool value}) => state = value;
}

class _FakeProbe implements ElevationProbe {
  ForegroundElevation? next = _game;
  bool? running = true;
  int reads = 0;
  final List<int> runningAsked = <int>[];

  @override
  ForegroundElevation? readForeground() {
    reads++;
    return next;
  }

  @override
  bool? isRunning(int pid) {
    runningAsked.add(pid);
    return running;
  }
}

class _Harness {
  _Harness({
    WindowAttention attention = WindowAttention.focused,
    bool listening = true,
    bool inVoice = true,
    bool realPresenter = false,
  }) {
    _listening = NotifierProvider<_Flag, bool>(() => _Flag(listening));
    _inVoice = NotifierProvider<_Flag, bool>(() => _Flag(inVoice));
    container = ProviderContainer(
      overrides: [
        elevationProbeProvider.overrideWithValue(probe),
        windowAttentionProvider.overrideWith(() => _FakeAttention(attention)),
        elevatedNoticeKeysListeningProvider.overrideWith(
          (Ref ref) => ref.watch(_listening),
        ),
        elevatedNoticeInVoiceProvider.overrideWith(
          (Ref ref) => ref.watch(_inVoice),
        ),
        if (realPresenter) ...<Override>[
          ..._offline,
          notificationPreferencesProvider.overrideWith(
            () => _Prefs(notificationsEnabled: false),
          ),
          streamerModeProvider.overrideWith(() => _Streamer(on: false)),
          partyOpenGamingSettingsProvider.overrideWithValue(() {}),
        ] else
          elevatedNoticePresenterProvider.overrideWithValue(
            ElevatedNoticePresenter(
              notify: (String? name, {required bool partyVisible}) {
                shown.add(name);
                notifiedVisible.add(partyVisible);
                return Future<void>.value();
              },
              showInApp: inApp.add,
            ),
          ),
      ],
    );
    listen();
  }

  /// Subscribes to the watcher, as the shell does.
  void listen() =>
      shell = container.listen<void>(elevatedNoticeWatcherProvider, (_, _) {});

  final _FakeProbe probe = _FakeProbe();
  final List<String?> shown = <String?>[];
  final List<bool> notifiedVisible = <bool>[];
  final List<String?> inApp = <String?>[];
  late final NotifierProvider<_Flag, bool> _listening;
  late final NotifierProvider<_Flag, bool> _inVoice;
  late final ProviderContainer container;
  late ProviderSubscription<void> shell;

  ElevatedKeysBlock? get block => container.read(elevatedKeysBlockProvider);

  void attention(WindowAttention value) =>
      (container.read(windowAttentionProvider.notifier) as _FakeAttention).set(
        value,
      );

  /// The lines in Party's window, without one that is on its way out.
  List<String> get lines => <String>[
    for (final ToastEntry entry in container.read(toastProvider))
      if (entry.isVisible) entry.toast.message,
  ];

  /// The player closes the line that is up.
  void closeLine() => container
      .read(toastProvider.notifier)
      .dismiss(container.read(toastProvider).single.id);

  /// Another line in Party's window, up for five seconds.
  void otherLine() => container
      .read(toastProvider.notifier)
      .show(
        const FluxerToast(message: 'other', duration: Duration(seconds: 5)),
      );

  void listening({required bool value}) =>
      container.read(_listening.notifier).set(value: value);

  void inVoice({required bool value}) =>
      container.read(_inVoice.notifier).set(value: value);
}

class _Prefs extends NotificationPreferences {
  _Prefs({required this.notificationsEnabled});

  final bool notificationsEnabled;

  @override
  NotificationPreferencesState build() =>
      NotificationPreferencesState(notificationsEnabled: notificationsEnabled);
}

class _Streamer extends StreamerMode {
  _Streamer({required this.on});

  final bool on;

  @override
  StreamerModeState build() =>
      StreamerModeState(manualEnabled: on, disableNotifications: on);
}

class _Shortcuts extends GlobalShortcuts {
  _Shortcuts(this._initial);

  final GlobalShortcutsState _initial;

  @override
  GlobalShortcutsState build() => _initial;

  // Stands in for the listener starting and stopping.
  // ignore: use_setters_to_change_properties
  void set(GlobalShortcutsState value) => state = value;
}

class _Voice extends VoiceSession {
  _Voice(this._initial);

  final VoiceSessionState _initial;

  @override
  VoiceSessionState build() => _initial;

  // Stands in for joining and leaving voice.
  // ignore: use_setters_to_change_properties
  void set(VoiceSessionState value) => state = value;
}

const GlobalShortcutsState _kKeysRunning = GlobalShortcutsState(
  running: true,
  supported: true,
);

const VoiceSessionState _kInVoice = VoiceSessionState(
  isConnected: true,
  channelId: 'voice-1',
  guildId: 'g1',
  activeConnectionId: 'conn-1',
);

/// Keeps the presenter's product name and strings off the network.
final List<Override> _offline = <Override>[
  instanceRuntimeConfigOverride(),
  appLocalizationsProvider.overrideWithValue(testL10n),
];

const ElevatedKeysBlock _gameBlock = ElevatedKeysBlock(
  pid: 42,
  programName: 'game.exe',
);

void main() {
  test('never reads while Party is focused', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.reads, 0);
      expect(async.pendingTimers, isEmpty);
      expect(h.shown, isEmpty);
      h.container.dispose();
    });
  });

  test('never reads out of voice or with the listener stopped', () {
    fakeAsync((FakeAsync async) {
      final _Harness out = _Harness(
        attention: WindowAttention.visibleUnfocused,
        inVoice: false,
      );
      final _Harness off = _Harness(
        attention: WindowAttention.hidden,
        listening: false,
      );
      async.elapse(const Duration(minutes: 1));
      expect(out.probe.reads, 0);
      expect(off.probe.reads, 0);
      expect(async.pendingTimers, isEmpty);
      out.container.dispose();
      off.container.dispose();
    });
  });

  test('reads at once when focus leaves, then every 5 seconds', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..attention(WindowAttention.visibleUnfocused);
      async.flushTimers(flushPeriodicTimers: false);
      expect(h.probe.reads, 1);
      async.elapse(kElevationCheckInterval * 3);
      expect(h.probe.reads, 4);

      // Hidden is still unfocused: the same cadence, no extra timer.
      h.attention(WindowAttention.hidden);
      async.elapse(kElevationCheckInterval);
      expect(h.probe.reads, 5);
      expect(async.pendingTimers, hasLength(1));

      h.attention(WindowAttention.focused);
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.reads, 5);
      expect(async.pendingTimers, isEmpty);
      h.container.dispose();
    });
  });

  test('stops by itself once the shell is gone, and starts again', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(attention: WindowAttention.visibleUnfocused);
      async.elapse(kElevationCheckInterval);
      expect(h.block, _gameBlock);

      // Nothing keeps the watcher up to date now; its next check is the last.
      h.shell.close();
      h.inVoice(value: false);
      async.elapse(kElevationCheckInterval);
      final int reads = h.probe.reads;
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.reads, reads);
      expect(async.pendingTimers, isEmpty);
      expect(h.block, isNull);

      h
        ..listen()
        ..inVoice(value: true);
      async.elapse(kElevationCheckInterval);
      expect(h.block, _gameBlock);
      expect(h.shown, hasLength(1), reason: 'told once per program');
      h.container.dispose();
    });
  });

  test('tells the player once per program, and keeps the line', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(attention: WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.shown, <String?>['game.exe']);
      expect(h.block, _gameBlock);

      async.elapse(kElevationCheckInterval * 4);
      expect(h.shown, hasLength(1));

      // Back to Party and into the game again: no second toast.
      h
        ..attention(WindowAttention.focused)
        ..attention(WindowAttention.visibleUnfocused);
      async.elapse(kElevationCheckInterval);
      expect(h.shown, hasLength(1));

      // The same game restarted (new process): still no second toast.
      h.probe.next = const ForegroundElevation(
        blocked: true,
        pid: 43,
        programName: 'GAME.exe',
      );
      async.elapse(kElevationCheckInterval);
      expect(h.shown, hasLength(1));
      expect(
        h.block,
        const ElevatedKeysBlock(pid: 43, programName: 'GAME.exe'),
      );

      // Another program gets its own toast.
      h.probe.next = const ForegroundElevation(
        blocked: true,
        pid: 50,
        programName: 'launcher.exe',
      );
      async.elapse(kElevationCheckInterval);
      expect(h.shown, <String?>['game.exe', 'launcher.exe']);
      h.container.dispose();
    });
  });

  test(
    'a foreground that does not block clears the line; unknown keeps it',
    () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          attention: WindowAttention.visibleUnfocused,
        );
        async.elapse(Duration.zero);
        expect(h.block, _gameBlock);

        h.probe.next = null;
        async.elapse(kElevationCheckInterval);
        expect(h.block, _gameBlock);

        h.probe.next = const ForegroundElevation(blocked: false, pid: 9);
        async.elapse(kElevationCheckInterval);
        expect(h.block, isNull);

        // Back to the game: the line again, no second toast.
        h.probe.next = _game;
        async.elapse(kElevationCheckInterval);
        expect(h.block, _gameBlock);
        expect(h.shown, hasLength(1));
        h.container.dispose();
      });
    },
  );

  test('leaving voice or turning the keys off clears and stops', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(attention: WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.block, _gameBlock);

      h.inVoice(value: false);
      async.elapse(Duration.zero);
      expect(h.block, isNull);
      expect(async.pendingTimers, isEmpty);
      final int reads = h.probe.reads;
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.reads, reads);

      h.inVoice(value: true);
      async.elapse(Duration.zero);
      expect(h.block, _gameBlock);
      expect(h.shown, hasLength(1));

      h.listening(value: false);
      async.elapse(Duration.zero);
      expect(h.block, isNull);
      expect(async.pendingTimers, isEmpty);
      h.container.dispose();
    });
  });

  test('on focus the line stays while the program runs and goes after', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(attention: WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);

      h.attention(WindowAttention.focused);
      expect(h.probe.runningAsked, <int>[42]);
      expect(h.block, _gameBlock);

      h
        ..attention(WindowAttention.visibleUnfocused)
        ..probe.running = false
        ..attention(WindowAttention.focused);
      expect(h.block, isNull);
      h.container.dispose();
    });
  });

  group('the watcher as the shell runs it', () {
    test('registered as a shell binding', () {
      expect(partyShellBindings, contains(elevatedNoticeWatcherProvider));
    });

    tearDown(() => debugDefaultTargetPlatformOverride = null);

    // Nothing here overrides elevatedNoticeKeysListeningProvider or
    // elevatedNoticeInVoiceProvider: they derive from the real shortcut
    // listener and voice session states.
    ({ProviderContainer container, _FakeProbe probe, List<String?> shown})
    start() {
      final _FakeProbe probe = _FakeProbe();
      final List<String?> shown = <String?>[];
      final ProviderContainer container = ProviderContainer(
        overrides: [
          elevationProbeProvider.overrideWithValue(probe),
          windowAttentionProvider.overrideWith(
            () => _FakeAttention(WindowAttention.visibleUnfocused),
          ),
          globalShortcutsProvider.overrideWith(() => _Shortcuts(_kKeysRunning)),
          voiceSessionProvider.overrideWith(() => _Voice(_kInVoice)),
          elevatedNoticePresenterProvider.overrideWithValue(
            ElevatedNoticePresenter(
              notify: (String? name, {required bool partyVisible}) {
                shown.add(name);
                return Future<void>.value();
              },
              showInApp: (_) {},
            ),
          ),
        ],
      )..listen<void>(elevatedNoticeWatcherProvider, (_, _) {});
      return (container: container, probe: probe, shown: shown);
    }

    test('reads on Windows with the keys running, in voice', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      fakeAsync((FakeAsync async) {
        final (:container, :probe, :shown) = start();
        expect(container.read(elevatedNoticeKeysListeningProvider), isTrue);
        expect(container.read(elevatedNoticeInVoiceProvider), isTrue);
        async.elapse(Duration.zero);
        expect(probe.reads, 1);
        expect(shown, <String?>['game.exe']);
        expect(container.read(elevatedKeysBlockProvider), _gameBlock);
        container.dispose();
      });
    });

    test('stops when the listener stops, though shortcuts stay supported', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      fakeAsync((FakeAsync async) {
        final (:container, :probe, shown: _) = start();
        async.elapse(Duration.zero);
        expect(probe.reads, 1);

        (container.read(globalShortcutsProvider.notifier) as _Shortcuts).set(
          const GlobalShortcutsState(supported: true),
        );
        async.elapse(Duration.zero);
        expect(container.read(elevatedNoticeKeysListeningProvider), isFalse);
        expect(container.read(elevatedKeysBlockProvider), isNull);
        expect(async.pendingTimers, isEmpty);
        async.elapse(const Duration(minutes: 1));
        expect(probe.reads, 1);
        container.dispose();
      });
    });

    test('stops when the player leaves voice', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      fakeAsync((FakeAsync async) {
        final (:container, :probe, shown: _) = start();
        async.elapse(Duration.zero);
        expect(probe.reads, 1);

        (container.read(voiceSessionProvider.notifier) as _Voice).set(
          const VoiceSessionState(),
        );
        async.elapse(Duration.zero);
        expect(container.read(elevatedNoticeInVoiceProvider), isFalse);
        expect(container.read(elevatedKeysBlockProvider), isNull);
        expect(async.pendingTimers, isEmpty);
        async.elapse(const Duration(minutes: 1));
        expect(probe.reads, 1);
        container.dispose();
      });
    });

    test('never reads off Windows, even with a listener running', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      fakeAsync((FakeAsync async) {
        final (:container, :probe, :shown) = start();
        expect(container.read(elevatedNoticeKeysListeningProvider), isFalse);
        async.elapse(const Duration(minutes: 1));
        expect(probe.reads, 0);
        expect(shown, isEmpty);
        container.dispose();
      });
    });
  });

  group('presentElevatedNotice', () {
    Future<List<String>> run({
      bool desktopAllowed = true,
      bool desktopWorks = true,
      bool partyVisible = false,
    }) async {
      final List<String> calls = <String>[];
      await presentElevatedNotice(
        title: 'T',
        body: 'B',
        desktopAllowed: desktopAllowed,
        partyVisible: partyVisible,
        showDesktop: (String title, String body) async {
          calls.add('desktop $title/$body');
          return desktopWorks;
        },
        showInApp: (String message) => calls.add('in-app $message'),
      );
      return calls;
    }

    test('uses a Windows notification', () async {
      expect(await run(), <String>['desktop T/B']);
      expect(await run(partyVisible: true), <String>['desktop T/B']);
    });

    test('falls back to the in-app toast when it cannot show', () async {
      expect(await run(desktopWorks: false, partyVisible: true), <String>[
        'desktop T/B',
        'in-app B',
      ]);
    });

    test('keeps to the in-app toast when notifications are off', () async {
      expect(await run(desktopAllowed: false, partyVisible: true), <String>[
        'in-app B',
      ]);
    });

    test('shows no in-app toast into a hidden window', () async {
      expect(await run(desktopAllowed: false), isEmpty);
      expect(await run(desktopWorks: false), <String>['desktop T/B']);
    });
  });

  group('the in-app notice on focus', () {
    test('shows once when Party is next focused, while the game runs', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(attention: WindowAttention.hidden);
        async.elapse(Duration.zero);
        expect(h.shown, <String?>['game.exe']);
        expect(h.notifiedVisible, <bool>[false]);
        expect(h.inApp, isEmpty);

        async.elapse(kElevationCheckInterval * 3);
        expect(h.inApp, isEmpty);

        h.attention(WindowAttention.focused);
        expect(h.inApp, <String?>['game.exe']);

        // Seen: another round in the game and back shows nothing more.
        h.attention(WindowAttention.hidden);
        async.elapse(kElevationCheckInterval * 2);
        h.attention(WindowAttention.focused);
        expect(h.inApp, hasLength(1));
        expect(h.shown, hasLength(1));
        h.container.dispose();
      });
    });

    test('comes after the line that is up, not in its place', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(attention: WindowAttention.hidden);
        async.elapse(Duration.zero);
        h
          ..otherLine()
          ..attention(WindowAttention.focused);
        expect(h.inApp, isEmpty);
        async.elapse(const Duration(seconds: 4));
        expect(h.inApp, isEmpty);
        async.elapse(
          const Duration(seconds: 1) +
              fluxerToastAnimationDuration +
              kElevatedNoticeGap,
        );
        expect(h.inApp, <String?>['game.exe']);
        h.container.dispose();
      });
    });

    test('waiting for a line, it stays for the next look at Party', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(attention: WindowAttention.hidden);
        async.elapse(Duration.zero);
        h
          ..otherLine()
          ..attention(WindowAttention.focused)
          ..attention(WindowAttention.hidden);
        async.elapse(const Duration(seconds: 30));
        expect(h.inApp, isEmpty);
        h.attention(WindowAttention.focused);
        expect(h.inApp, <String?>['game.exe']);
        h.container.dispose();
      });
    });

    test('waiting for a line, it is dropped when the game exits', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(attention: WindowAttention.hidden);
        async.elapse(Duration.zero);
        h
          ..otherLine()
          ..attention(WindowAttention.focused);
        h.probe.running = false;
        async.elapse(const Duration(seconds: 30));
        expect(h.inApp, isEmpty);
        h.container.dispose();
      });
    });

    test('says whether the window was on screen', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          attention: WindowAttention.visibleUnfocused,
        );
        async.elapse(Duration.zero);
        expect(h.notifiedVisible, <bool>[true]);
        h.container.dispose();
      });
    });

    test('is dropped when the game has exited', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(attention: WindowAttention.hidden);
        async.elapse(Duration.zero);
        h.probe.running = false;
        h.attention(WindowAttention.focused);
        expect(h.inApp, isEmpty);
        expect(h.block, isNull);
        h.container.dispose();
      });
    });

    test('is dropped when the player left voice', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(attention: WindowAttention.hidden);
        async.elapse(Duration.zero);
        h.inVoice(value: false);
        async.elapse(Duration.zero);
        h
          ..inVoice(value: true)
          ..attention(WindowAttention.focused);
        expect(h.inApp, isEmpty);
        h.container.dispose();
      });
    });
  });

  // Party on a second monitor with its desktop notifications off: the notice
  // is an in-app toast the moment the game takes focus.
  group('the notice already up in the window on focus', () {
    test('is not shown again once closed', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          attention: WindowAttention.visibleUnfocused,
          realPresenter: true,
        );
        async.elapse(const Duration(seconds: 2));
        expect(h.lines, <Matcher>[contains('game.exe')]);

        h.attention(WindowAttention.focused);
        async.elapse(const Duration(seconds: 1));
        expect(h.lines, <Matcher>[contains('game.exe')]);
        h.closeLine();
        for (int i = 0; i < 20; i++) {
          async.elapse(const Duration(milliseconds: 100));
          expect(h.lines, isEmpty);
        }
        h.container.dispose();
      });
    });

    test('is not shown again when it took over from another line', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          attention: WindowAttention.visibleUnfocused,
          realPresenter: true,
        )..otherLine();
        // The other line is on its way out; the notice is not up yet.
        async.elapse(Duration.zero);
        expect(h.lines, isEmpty);
        h.attention(WindowAttention.focused);
        async.elapse(fluxerToastAnimationDuration);
        expect(h.lines, <Matcher>[contains('game.exe')]);
        h.closeLine();
        async.elapse(const Duration(seconds: 2));
        expect(h.lines, isEmpty);
        h.container.dispose();
      });
    });

    test('is shown once more when it went before the player looked', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          attention: WindowAttention.visibleUnfocused,
          realPresenter: true,
        );
        async.elapse(const Duration(seconds: 30));
        expect(h.lines, isEmpty);
        h.attention(WindowAttention.focused);
        expect(h.lines, <Matcher>[contains('game.exe')]);
        h.container.dispose();
      });
    });

    test('for another program, does not count as this one seen', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(attention: WindowAttention.hidden);
        async.elapse(Duration.zero);
        h.container
            .read(toastProvider.notifier)
            .show(
              const ElevatedNoticeToast(
                programName: 'other.exe',
                message: 'other.exe',
              ),
            );
        h.attention(WindowAttention.focused);
        expect(h.inApp, isEmpty);
        async.elapse(const Duration(seconds: 30));
        expect(h.inApp, <String?>['game.exe']);
        h.container.dispose();
      });
    });
  });

  group('the real presenter', () {
    // The Windows notification is shown through this fake, so each test sees
    // whether the presenter's own gate (notifications on, streamer mode not
    // muting them) let it through, not just the in-app fallback.
    final FakeWindowsNotifications plugin = FakeWindowsNotifications();

    setUpAll(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      FlutterLocalNotificationsPlatform.instance = plugin;
    });
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      plugin.reset();
    });
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    ProviderContainer containerFor({
      required bool notificationsOn,
      required bool streamer,
    }) {
      return ProviderContainer(
        overrides: [
          ..._offline,
          notificationPreferencesProvider.overrideWith(
            () => _Prefs(notificationsEnabled: notificationsOn),
          ),
          streamerModeProvider.overrideWith(() => _Streamer(on: streamer)),
          partyOpenGamingSettingsProvider.overrideWithValue(() {}),
        ],
      );
    }

    Future<ProviderContainer> notify({
      required bool notificationsOn,
      required bool streamer,
      required bool partyVisible,
    }) async {
      final ProviderContainer c = containerFor(
        notificationsOn: notificationsOn,
        streamer: streamer,
      );
      addTearDown(c.dispose);
      await c
          .read(elevatedNoticePresenterProvider)
          .notify('game.exe', partyVisible: partyVisible);
      return c;
    }

    test('notifications on: a Windows notification, no in-app toast', () async {
      for (final bool partyVisible in <bool>[false, true]) {
        plugin.reset();
        final ProviderContainer c = await notify(
          notificationsOn: true,
          streamer: false,
          partyVisible: partyVisible,
        );
        final FakeShown shown = plugin.shown.single;
        expect(shown.id, kElevatedNoticeNotificationId);
        expect(shown.title, testL10n.partyElevatedKeysTitle);
        expect(shown.body, contains('game.exe'));
        expect(jsonDecode(shown.payload!), kElevatedNoticePayload);
        expect(c.read(toastProvider), isEmpty);
      }
    });

    test(
      'a failed Windows notification falls back in a visible window',
      () async {
        plugin.failShows = true;
        final ProviderContainer c = await notify(
          notificationsOn: true,
          streamer: false,
          partyVisible: true,
        );
        expect(plugin.shown, isEmpty);
        expect(c.read(toastProvider), hasLength(1));
      },
    );

    test('a hidden window with notifications off gets no toast now', () async {
      final ProviderContainer c = await notify(
        notificationsOn: false,
        streamer: false,
        partyVisible: false,
      );
      expect(plugin.shown, isEmpty);
      expect(c.read(toastProvider), isEmpty);
    });

    test('notifications off on a visible window: the in-app toast', () async {
      final ProviderContainer c = await notify(
        notificationsOn: false,
        streamer: false,
        partyVisible: true,
      );
      expect(plugin.shown, isEmpty);
      expect(c.read(toastProvider), hasLength(1));
    });

    test('streamer mode on a visible window: the in-app toast', () async {
      final ProviderContainer c = await notify(
        notificationsOn: true,
        streamer: true,
        partyVisible: true,
      );
      expect(plugin.shown, isEmpty);
      expect(c.read(toastProvider), hasLength(1));
    });

    test('streamer mode on a hidden window: nothing names the game', () async {
      final ProviderContainer c = await notify(
        notificationsOn: true,
        streamer: true,
        partyVisible: false,
      );
      expect(plugin.shown, isEmpty);
      expect(c.read(toastProvider), isEmpty);
    });

    test('the in-app toast opens the Gaming settings', () {
      int opened = 0;
      final ProviderContainer c = ProviderContainer(
        overrides: [
          ..._offline,
          partyOpenGamingSettingsProvider.overrideWithValue(() => opened++),
        ],
      );
      addTearDown(c.dispose);
      c.read(elevatedNoticePresenterProvider).showInApp('game.exe');
      final FluxerToast toast = c.read(toastProvider).single.toast;
      expect(toast.message, contains('game.exe'));
      expect(toast.action?.label, testL10n.partyElevatedKeysOpenSettings);
      toast.action!.onPressed();
      expect(opened, 1);
    });
  });

  group('notification tap', () {
    test('a Party payload opens the Gaming settings', () {
      int opened = 0;
      final ProviderContainer c = ProviderContainer(
        overrides: [
          ..._offline,
          partyOpenGamingSettingsProvider.overrideWithValue(() => opened++),
        ],
      );
      addTearDown(c.dispose);
      final Provider<bool> tap = Provider<bool>(
        (Ref ref) => handlePartyNotificationTap(ref, kElevatedNoticePayload),
      );
      final Provider<bool> other = Provider<bool>(
        (Ref ref) => handlePartyNotificationTap(ref, const <String, String>{
          'channel_id': '1',
        }),
      );
      expect(c.read(tap), isTrue);
      expect(opened, 1);
      expect(c.read(other), isFalse);
      expect(opened, 1);
    });

    test('the tap handler routes it there', () {
      int opened = 0;
      final ProviderContainer c = ProviderContainer(
        overrides: [
          ..._offline,
          partyOpenGamingSettingsProvider.overrideWithValue(() => opened++),
        ],
      );
      addTearDown(c.dispose);
      c
          .read(pushNotificationTapHandlerProvider.notifier)
          .handlePayloadJson(jsonEncode(kElevatedNoticePayload));
      expect(opened, 1);
    });
  });

  test('the notice names the program and the fix', () {
    expect(
      elevatedKeysNoticeText(
        testL10n,
        productName: _kProduct,
        programName: 'game.exe',
      ),
      '${testL10n.partyElevatedKeysBlocked(_kProduct, 'game.exe')} '
      '${testL10n.partyElevatedKeysFix(_kProduct)}',
    );
    expect(
      elevatedKeysNoticeText(
        testL10n,
        productName: _kProduct,
        programName: null,
      ),
      startsWith(testL10n.partyElevatedKeysBlockedUnknown(_kProduct)),
    );
  });

  testWidgets('the settings line shows while blocked, icon plus text', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(child: const Scaffold(body: ElevatedKeysLine())),
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold)),
    );
    final String text = elevatedKeysNoticeText(
      testL10n,
      productName: _kProduct,
      programName: 'game.exe',
    );
    expect(find.text(text), findsNothing);

    container.read(elevatedKeysBlockProvider.notifier).set(_gameBlock);
    await tester.pump();
    expect(find.text(text), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget w) => w is Icon && w.icon == PhosphorIconsFill.warning,
      ),
      findsOneWidget,
    );

    container.read(elevatedKeysBlockProvider.notifier).set(null);
    await tester.pump();
    expect(find.text(text), findsNothing);
  });
}
