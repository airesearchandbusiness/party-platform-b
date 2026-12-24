import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/voice_desktop_fullscreen_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/call_time/break_reminder_controller.dart';
import 'package:fluxer_app/party/call_time/break_stretch.dart';
import 'package:fluxer_app/party/call_time/call_time_settings.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import 'support/call_time_fakes.dart';

class _Game extends Notifier<bool> {
  @override
  bool build() => false;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void run({required bool running}) => state = running;
}

final NotifierProvider<_Game, bool> _game = NotifierProvider<_Game, bool>(
  _Game.new,
);

class _FullScreenCall extends VoiceDesktopFullscreen {
  @override
  bool build() => false;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void show({required bool shown}) => state = shown;
}

class _Rig {
  _Rig(this.async, this.call, this.container, this.fullScreenCall, this.timers);

  final FakeAsync async;
  final CallTimeRig call;
  final ProviderContainer container;
  final _FullScreenCall fullScreenCall;
  final List<Duration> timers;

  BreakReminderView get view => container.read(breakReminderProvider);
  bool get visible => view.visible;
  BreakReminderController get controller =>
      container.read(breakReminderProvider.notifier);
  BreakReminderChoice get choice =>
      container.read(partySettingProvider(kBreakReminder));

  void choose(BreakReminderChoice next) {
    container.read(partySettingProvider(kBreakReminder).notifier).set(next);
    settle();
  }

  void game({required bool running}) {
    container.read(_game.notifier).run(running: running);
    settle();
  }

  void attention(WindowAttention next) {
    // While off nothing has built it, so a set alone would throw.
    container.read(windowAttentionProvider);
    call.attention.set(next);
    settle();
  }

  void pass(Duration time) {
    async.elapse(time);
    settle();
  }

  /// Runs provider rebuilds that Riverpod put off.
  void settle() {
    async.flushMicrotasks();
    container.read(breakReminderProvider);
  }
}

const Duration _hour = Duration(hours: 1);

void _run(
  void Function(_Rig rig) body, {
  BreakReminderChoice choice = BreakReminderChoice.oneHour,
  bool inCall = true,
  FakeCallSession? session,
  DateTime Function()? now,
}) {
  fakeAsync((FakeAsync async) {
    final CallTimeRig call = CallTimeRig(
      session: inCall ? kInCall : kIdle,
      fakeSession: session,
      now: now,
    );
    final _FullScreenCall fullScreenCall = _FullScreenCall();
    final List<Duration> timers = <Duration>[];
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        ...call.overrides,
        voiceDesktopFullscreenProvider.overrideWith(() => fullScreenCall),
        partyOsQuietProvider.overrideWith(
          (Ref ref) => OsQuietState(fullScreenGame: ref.watch(_game)),
        ),
        breakReminderTimerFactoryProvider.overrideWithValue((
          Duration wait,
          void Function() onFire,
        ) {
          timers.add(wait);
          return Timer(wait, onFire);
        }),
      ],
    );
    final _Rig rig = _Rig(async, call, container, fullScreenCall, timers);
    container.read(partySettingProvider(kBreakReminder).notifier).set(choice);
    // As the shell does.
    container.listen(breakReminderProvider, (_, _) {});
    rig.settle();
    body(rig);
    container.dispose();
    // The settings store's own write timers are not this package's.
    final int before = timers.length;
    async.elapse(const Duration(hours: 1));
    expect(timers, hasLength(before), reason: 'no timer outlives dispose');
  });
}

void main() {
  test('is a shell binding', () {
    expect(partyShellBindings, contains(breakReminderProvider));
  });

  test('off: no timer at all, whatever happens', () {
    _run(choice: BreakReminderChoice.off, (_Rig rig) {
      rig
        ..game(running: true)
        ..pass(const Duration(hours: 5))
        ..game(running: false)
        ..attention(WindowAttention.hidden)
        ..attention(WindowAttention.focused);
      expect(rig.visible, isFalse);
      expect(rig.timers, isEmpty);
    });
  });

  test('on but doing nothing: no timer either', () {
    _run(inCall: false, (_Rig rig) {
      rig.pass(const Duration(hours: 5));
      expect(rig.timers, isEmpty);
      expect(rig.visible, isFalse);
    });
  });

  test('suggests a break after the chosen time in a call', () {
    _run((_Rig rig) {
      rig.pass(const Duration(minutes: 59, seconds: 59));
      expect(rig.visible, isFalse);
      rig.pass(const Duration(seconds: 1));
      expect(rig.visible, isTrue);
      expect(rig.view.played, _hour);
      // The text stays still while the card is up.
      rig.pass(const Duration(minutes: 20));
      expect(rig.view.played, _hour);
    });
  });

  test('waits for the game to end, then for the player to look', () {
    _run(inCall: false, (_Rig rig) {
      rig
        ..attention(WindowAttention.visibleUnfocused)
        ..game(running: true)
        ..pass(const Duration(hours: 1, minutes: 30));
      expect(rig.visible, isFalse);
      rig.attention(WindowAttention.focused);
      expect(rig.visible, isFalse, reason: 'the game is still full screen');
      rig
        ..attention(WindowAttention.visibleUnfocused)
        ..game(running: false);
      expect(rig.visible, isFalse, reason: 'nobody looks at Party');
      rig.attention(WindowAttention.focused);
      expect(rig.visible, isTrue);
      expect(rig.view.played, const Duration(hours: 1, minutes: 30));
    });
  });

  test('a new game or a full-screen stream hides it, and it returns', () {
    _run((_Rig rig) {
      rig.pass(_hour);
      expect(rig.visible, isTrue);
      rig.game(running: true);
      expect(rig.visible, isFalse);
      rig.game(running: false);
      expect(rig.visible, isTrue);
      rig.fullScreenCall.show(shown: true);
      rig.settle();
      expect(rig.visible, isFalse);
      rig.fullScreenCall.show(shown: false);
      rig.settle();
      expect(rig.visible, isTrue);
    });
  });

  test('another window taking focus leaves it up; hiding Party does not', () {
    _run((_Rig rig) {
      rig
        ..pass(_hour)
        ..attention(WindowAttention.visibleUnfocused)
        ..pass(const Duration(minutes: 3));
      expect(rig.visible, isTrue);
      rig.attention(WindowAttention.hidden);
      expect(rig.visible, isFalse);
      rig.attention(WindowAttention.focused);
      expect(rig.visible, isTrue);
    });
  });

  test('a five-minute break takes it down and starts over', () {
    _run((_Rig rig) {
      rig.pass(_hour);
      rig.call.session.go(kIdle);
      rig.pass(const Duration(minutes: 4, seconds: 59));
      expect(rig.visible, isTrue);
      rig.pass(const Duration(seconds: 1));
      expect(rig.visible, isFalse);
      rig.call.session.go(kInCall);
      rig.pass(const Duration(minutes: 59));
      expect(rig.visible, isFalse);
      rig.pass(const Duration(minutes: 1));
      expect(rig.visible, isTrue);
    });
  });

  test('a call that recovers goes on counting', () {
    _run((_Rig rig) {
      rig.pass(const Duration(minutes: 30));
      rig.call.session.go(kRecovering);
      rig.pass(const Duration(minutes: 1));
      rig.call.session.go(kInCall);
      rig.pass(const Duration(minutes: 29));
      expect(rig.visible, isTrue);
    });
  });

  test('Got it: another whole stretch', () {
    _run((_Rig rig) {
      rig.pass(_hour + const Duration(seconds: 30));
      rig.controller.gotIt();
      expect(rig.visible, isFalse);
      rig.pass(const Duration(minutes: 59, seconds: 59));
      expect(rig.visible, isFalse);
      rig.pass(const Duration(seconds: 1));
      expect(rig.visible, isTrue);
    });
  });

  test('In 15 minutes', () {
    _run((_Rig rig) {
      rig.pass(_hour);
      rig.controller.snooze();
      expect(rig.visible, isFalse);
      rig.pass(const Duration(minutes: 14, seconds: 59));
      expect(rig.visible, isFalse);
      rig.pass(const Duration(seconds: 1));
      expect(rig.visible, isTrue);
      expect(rig.view.played, const Duration(hours: 1, minutes: 15));
    });
  });

  test('Turn off sets the setting and stops everything', () {
    _run((_Rig rig) {
      rig.pass(_hour);
      rig.controller.turnOff();
      rig.settle();
      expect(rig.choice, BreakReminderChoice.off);
      expect(rig.visible, isFalse);
      final int timers = rig.timers.length;
      rig.pass(const Duration(hours: 3));
      expect(rig.timers, hasLength(timers));
      expect(rig.visible, isFalse);
    });
  });

  test('answers before anything is due do nothing', () {
    _run((_Rig rig) {
      rig.pass(const Duration(minutes: 30));
      rig.controller
        ..snooze()
        ..gotIt();
      rig.pass(const Duration(minutes: 30));
      expect(rig.visible, isTrue, reason: 'still due after one hour');
    });
  });

  test('answers without a stretch do nothing', () {
    _run(inCall: false, (_Rig rig) {
      rig.controller
        ..snooze()
        ..gotIt();
      expect(rig.visible, isFalse);
    });
  });

  test('another time, another account and a sign-out start over', () {
    _run((_Rig rig) {
      rig
        ..pass(const Duration(minutes: 50))
        ..choose(BreakReminderChoice.ninetyMinutes)
        ..pass(const Duration(minutes: 89));
      expect(rig.visible, isFalse);
      rig.pass(const Duration(minutes: 1));
      expect(rig.visible, isTrue);

      rig.call.user.become('someone-else');
      rig.settle();
      expect(rig.visible, isFalse);
      rig.pass(const Duration(minutes: 90));
      expect(rig.visible, isTrue);

      rig.call.user.become(null);
      rig.settle();
      expect(rig.visible, isFalse);
      final int timers = rig.timers.length;
      rig.pass(const Duration(hours: 3));
      expect(rig.timers, hasLength(timers));
    });
  });

  test('a session that cannot be read: hidden, no timer, no error', () {
    _run(session: ThrowingCallSession(), (_Rig rig) {
      expect(rig.view, BreakReminderView.hidden);
      rig
        ..game(running: true)
        ..pass(const Duration(hours: 3))
        ..game(running: false);
      expect(rig.view, BreakReminderView.hidden);
      expect(rig.timers, isEmpty);
    });
  });

  test('a failed start stays stopped until the setting changes', () {
    bool broken = true;
    _run(now: () => broken ? throw StateError('broken') : clock.now(), (
      _Rig rig,
    ) {
      broken = false;
      rig
        ..game(running: true)
        ..game(running: false)
        ..pass(const Duration(hours: 3));
      expect(rig.visible, isFalse);
      expect(rig.timers, isEmpty);

      rig
        ..choose(BreakReminderChoice.ninetyMinutes)
        ..pass(const Duration(minutes: 90));
      expect(rig.visible, isTrue);
    });
  });

  test('a check that fails hides the card and stops until the setting '
      'changes', () {
    bool broken = false;
    _run(now: () => broken ? throw StateError('broken') : clock.now(), (
      _Rig rig,
    ) {
      rig.pass(_hour);
      expect(rig.visible, isTrue);
      final int timers = rig.timers.length;

      broken = true;
      rig.pass(kBreakCheck);
      expect(rig.visible, isFalse);

      // The clock works again, but nothing starts by itself.
      broken = false;
      rig
        ..game(running: true)
        ..game(running: false)
        ..pass(const Duration(hours: 3));
      expect(rig.visible, isFalse);
      expect(rig.timers, hasLength(timers));

      rig
        ..choose(BreakReminderChoice.ninetyMinutes)
        ..pass(const Duration(minutes: 89));
      expect(rig.visible, isFalse);
      rig.pass(const Duration(minutes: 1));
      expect(rig.visible, isTrue);
    });
  });

  test('checks at most once a minute', () {
    _run((_Rig rig) {
      rig.pass(const Duration(hours: 3));
      expect(rig.timers.length, lessThanOrEqualTo(3 * 60 + 1));
    });
  });

  test('disposed, the controller does nothing', () {
    late BreakReminderController controller;
    _run((_Rig rig) {
      rig.pass(_hour);
      controller = rig.controller;
    });
    controller
      ..gotIt()
      ..snooze()
      ..turnOff();
  });
}
