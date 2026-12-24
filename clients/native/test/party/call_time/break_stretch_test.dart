import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/call_time/break_stretch.dart';

const Duration _hour = Duration(hours: 1);

/// Drives one stretch the way the controller does, looking at it at least
/// once a minute.
class _Player {
  DateTime now = DateTime(2026, 3, 1, 20);
  BreakStretch? stretch;
  bool active = false;

  void look() => stretch = advanceBreakStretch(
    stretch,
    active: active,
    interval: _hour,
    now: now,
  );

  void set({required bool active}) {
    this.active = active;
    look();
  }

  void pass(Duration time) {
    Duration left = time;
    while (left > Duration.zero) {
      final Duration step = left < kBreakCheck ? left : kBreakCheck;
      now = now.add(step);
      left -= step;
      look();
    }
  }

  /// Time passes with nobody looking: asleep, or a clock jump.
  void jump(Duration time) => now = now.add(time);
}

void main() {
  test('the choices and their intervals', () {
    expect(
      <Duration?>[
        for (final BreakReminderChoice c in BreakReminderChoice.values)
          c.interval,
      ],
      const <Duration?>[
        null,
        Duration(hours: 1),
        Duration(minutes: 90),
        Duration(hours: 2),
        Duration(hours: 3),
      ],
    );
  });

  group('advanceBreakStretch', () {
    test('starts only when active, at zero', () {
      final _Player p = _Player()..look();
      expect(p.stretch, isNull);
      p.set(active: true);
      expect(p.stretch?.played, Duration.zero);
      expect(p.stretch?.nextDue, _hour);
      expect(p.stretch?.due, isFalse);
    });

    test('is due after the interval and not before', () {
      final _Player p = _Player()
        ..set(active: true)
        ..pass(const Duration(minutes: 59, seconds: 59));
      expect(p.stretch?.due, isFalse);
      p.pass(const Duration(seconds: 1));
      expect(p.stretch?.due, isTrue);
      expect(p.stretch?.played, _hour);
    });

    test('a quick game restart goes on without counting the pause', () {
      final _Player p = _Player()
        ..set(active: true)
        ..pass(const Duration(minutes: 30))
        ..set(active: false)
        ..pass(const Duration(minutes: 2))
        ..set(active: true)
        ..pass(const Duration(minutes: 10));
      expect(p.stretch?.played, const Duration(minutes: 40));
      expect(p.stretch?.idleSince, isNull);
    });

    test('a game that ends while the call goes on changes nothing', () {
      // Both together, then one: active all along, so counted once.
      final _Player p = _Player()
        ..set(active: true)
        ..pass(const Duration(minutes: 20))
        ..set(active: true)
        ..pass(const Duration(minutes: 20));
      expect(p.stretch?.played, const Duration(minutes: 40));
    });

    test('a gap of 4:59 continues, 5:00 ends it', () {
      for (final bool ends in <bool>[false, true]) {
        final _Player p = _Player()
          ..set(active: true)
          ..pass(const Duration(minutes: 30))
          ..set(active: false)
          ..jump(Duration(minutes: 4, seconds: ends ? 60 : 59))
          ..set(active: true);
        expect(
          p.stretch?.played,
          ends ? Duration.zero : const Duration(minutes: 30),
        );
      }
      final _Player away = _Player()
        ..set(active: true)
        ..pass(const Duration(minutes: 30))
        ..set(active: false)
        ..pass(kBreakGap);
      expect(away.stretch, isNull);
    });

    test('a night asleep in a call is a break', () {
      final _Player p = _Player()
        ..set(active: true)
        ..pass(const Duration(minutes: 50))
        ..jump(const Duration(hours: 8))
        ..look();
      expect(p.stretch?.played, Duration.zero);
      expect(p.stretch?.lastSeen, p.now);

      p
        ..pass(const Duration(minutes: 50))
        ..jump(const Duration(hours: 8))
        ..set(active: false);
      expect(p.stretch, isNull);
    });

    test('a clock set back adds nothing and goes on from there', () {
      final _Player p = _Player()
        ..set(active: true)
        ..pass(const Duration(minutes: 30))
        ..jump(const Duration(hours: -2))
        ..look();
      expect(p.stretch?.played, const Duration(minutes: 30));
      p.pass(const Duration(minutes: 1));
      expect(p.stretch?.played, const Duration(minutes: 31));

      p
        ..set(active: false)
        ..jump(const Duration(hours: -2))
        ..look();
      expect(p.stretch?.idleSince, p.now);
      p.pass(kBreakGap);
      expect(p.stretch, isNull);
    });
  });

  test('answers: snooze twice, then Got it', () {
    final _Player p = _Player()
      ..set(active: true)
      ..pass(_hour);
    for (int i = 0; i < 2; i++) {
      p.stretch = answerBreak(p.stretch!, snooze: true, interval: _hour);
      p.pass(const Duration(minutes: 14, seconds: 59));
      expect(p.stretch?.due, isFalse);
      p.pass(const Duration(seconds: 1));
      expect(p.stretch?.due, isTrue);
    }
    p.stretch = answerBreak(p.stretch!, snooze: false, interval: _hour);
    expect(
      p.stretch?.nextDue,
      const Duration(hours: 2, minutes: 30),
      reason: 'a whole interval after the answer',
    );
  });

  test('nextBreakCheck', () {
    final DateTime now = DateTime(2026, 3, 1, 20);
    BreakStretch at(Duration played, {DateTime? idleSince}) => BreakStretch(
      played: played,
      nextDue: _hour,
      lastSeen: now,
      idleSince: idleSince,
    );
    expect(nextBreakCheck(null, now), isNull);
    expect(nextBreakCheck(at(Duration.zero), now), kBreakCheck);
    expect(
      nextBreakCheck(at(_hour - const Duration(seconds: 10)), now),
      const Duration(seconds: 10),
    );
    expect(
      nextBreakCheck(at(_hour - const Duration(microseconds: 1)), now),
      const Duration(milliseconds: 50),
    );
    expect(nextBreakCheck(at(_hour), now), kBreakCheck);
    expect(
      nextBreakCheck(
        at(Duration.zero, idleSince: now.subtract(const Duration(minutes: 3))),
        now,
      ),
      const Duration(minutes: 2),
    );
  });

  test('showBreakCard', () {
    bool show({
      bool due = true,
      bool wasShown = false,
      bool game = false,
      bool call = false,
      WindowAttention attention = WindowAttention.focused,
    }) => showBreakCard(
      due: due,
      wasShown: wasShown,
      fullScreenGame: game,
      fullScreenCallView: call,
      attention: attention,
    );
    expect(show(), isTrue);
    expect(show(due: false, wasShown: true), isFalse);
    expect(show(game: true, wasShown: true), isFalse);
    expect(show(call: true, wasShown: true), isFalse);
    expect(show(attention: WindowAttention.visibleUnfocused), isFalse);
    expect(
      show(attention: WindowAttention.visibleUnfocused, wasShown: true),
      isTrue,
    );
    expect(show(attention: WindowAttention.hidden, wasShown: true), isFalse);
  });
}
