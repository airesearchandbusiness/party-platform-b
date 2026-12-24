import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/call_time/call_clock.dart';

final DateTime _t0 = DateTime(2026, 3, 1, 20);

typedef _Step = ({bool inVoice, bool connected, String? channel});

const _Step _idle = (inVoice: false, connected: false, channel: null);
const _Step _joiningA = (inVoice: true, connected: false, channel: 'a');
const _Step _inA = (inVoice: true, connected: true, channel: 'a');
const _Step _joiningB = (inVoice: true, connected: false, channel: 'b');
const _Step _inB = (inVoice: true, connected: true, channel: 'b');

/// Runs [steps] one minute apart; the clock after each.
List<CallClock?> _run(List<_Step> steps) {
  final List<CallClock?> seen = <CallClock?>[];
  CallClock? clock;
  for (int i = 0; i < steps.length; i++) {
    clock = nextCallClock(
      previous: clock,
      isInVoice: steps[i].inVoice,
      isConnected: steps[i].connected,
      channelId: steps[i].channel,
      now: _t0.add(Duration(minutes: i)),
    );
    seen.add(clock);
  }
  return seen;
}

CallClock _at(String channel, int minute) => CallClock(
  channelId: channel,
  startedAt: _t0.add(Duration(minutes: minute)),
);

void main() {
  group('nextCallClock', () {
    final Map<String, (List<_Step>, List<CallClock?>)> table =
        <String, (List<_Step>, List<CallClock?>)>{
          'joining waits, connected starts': (
            <_Step>[_idle, _joiningA, _inA],
            <CallClock?>[null, null, _at('a', 2)],
          ),
          'a failed join never starts': (
            <_Step>[_joiningA, _idle],
            <CallClock?>[null, null],
          ),
          'a leave and a rejoin of the same channel start again': (
            <_Step>[_inA, _idle, _joiningA, _inA],
            <CallClock?>[_at('a', 0), null, null, _at('a', 3)],
          ),
          'an own switch starts again once connected': (
            <_Step>[_inA, _joiningB, _inB],
            <CallClock?>[_at('a', 0), null, _at('b', 2)],
          ),
          'a move that arrives connected starts again at once': (
            <_Step>[_inA, _inB],
            <CallClock?>[_at('a', 0), _at('b', 1)],
          ),
        };
    for (final MapEntry<String, (List<_Step>, List<CallClock?>)> row
        in table.entries) {
      test(row.key, () => expect(_run(row.value.$1), row.value.$2));
    }

    test('a recovery, a region swap and a mesh conversion keep the very '
        'same clock', () {
      // An SDK resume stays connected; the other three drop isConnected.
      final List<CallClock?> seen = _run(<_Step>[_inA, _inA, _joiningA, _inA]);
      expect(seen.first, isNotNull);
      for (final CallClock? clock in seen) {
        expect(identical(clock, seen.first), isTrue);
      }
    });

    test('no channel is no clock', () {
      expect(
        _run(<_Step>[
          (inVoice: true, connected: true, channel: null),
          (inVoice: true, connected: true, channel: ''),
        ]),
        <CallClock?>[null, null],
      );
    });
  });

  test('elapsed time is never negative', () {
    final CallClock clock = _at('a', 10);
    expect(
      clock.elapsedAt(_t0.add(const Duration(minutes: 12))),
      const Duration(minutes: 2),
    );
    expect(clock.elapsedAt(_t0), Duration.zero);
  });

  test('equality covers both fields', () {
    expect(_at('a', 1), _at('a', 1));
    expect(_at('a', 1).hashCode, _at('a', 1).hashCode);
    expect(_at('a', 1), isNot(_at('b', 1)));
    expect(_at('a', 1), isNot(_at('a', 2)));
  });
}
