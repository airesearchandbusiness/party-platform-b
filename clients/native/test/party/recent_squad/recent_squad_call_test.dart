import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_call.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';

import 'support/recent_squad_fakes.dart';

/// Plays rosters against the pure rules.
class _Call {
  _Call(
    RecentSquadRoster roster, {
    List<RecentSquadEntry> baseline = const <RecentSquadEntry>[],
  }) : call = RecentSquadCall.start(roster, nowMs: kStart, baseline: baseline),
       _roster = roster;

  RecentSquadCall call;
  RecentSquadRoster _roster;
  int now = kStart;

  void after(int ms, [RecentSquadRoster? roster]) {
    now += ms;
    _roster = roster ?? _roster;
    call = advanceRecentSquadCall(call, _roster, nowMs: now);
  }

  List<RecentSquadEntry> merge({Set<String> blocked = const <String>{}}) =>
      mergeRecentSquad(call, nowMs: now, blockedIds: blocked);

  int? together(String id) {
    for (final RecentSquadEntry e in merge()) {
      if (e.userId == id) {
        return e.togetherMs;
      }
    }
    return null;
  }
}

void main() {
  test('60 seconds qualify, 59 do not', () {
    final _Call c = _Call(rosterOf(<String>['a']))..after(59 * kSecond);
    expect(c.merge(), isEmpty);
    c.after(kSecond);
    expect(c.merge(), <RecentSquadEntry>[
      entryOf('a', lastAtMs: kStart + kMinute, togetherMs: kMinute),
    ]);
  });

  test('leaving and coming back adds up, a late joiner counts from then', () {
    final _Call c = _Call(rosterOf(<String>['a']))
      ..after(2 * kMinute, rosterOf(<String>['b']))
      ..after(3 * kMinute, rosterOf(<String>['a', 'b']))
      ..after(kMinute);
    expect(c.together('a'), 3 * kMinute);
    expect(c.together('b'), 4 * kMinute);
    expect(c.merge().first.lastAtMs, c.now);
  });

  test('the last time is when they left, not when the call ended', () {
    final _Call c = _Call(rosterOf(<String>['a', 'b']))
      ..after(2 * kMinute, rosterOf(<String>['b']))
      ..after(5 * kMinute);
    expect(idsOf(c.merge()), <String>['b', 'a']);
    expect(c.merge().last.lastAtMs, kStart + 2 * kMinute);
  });

  test('time while reconnecting is not counted', () {
    final _Call c = _Call(rosterOf(<String>['a'], accruing: false))
      ..after(3 * kMinute, rosterOf(<String>['a']))
      ..after(2 * kMinute, rosterOf(<String>['a'], accruing: false))
      ..after(4 * kMinute, rosterOf(<String>['a']))
      ..after(kMinute);
    expect(c.together('a'), 3 * kMinute);
  });

  test('eight hours of sleep add at most 6 minutes', () {
    final _Call c = _Call(rosterOf(<String>['a', 'b']))
      ..after(8 * kHour, rosterOf(<String>['b']));
    expect(c.together('a'), 6 * kMinute);
    final RecentSquadEntry a = c.merge().last;
    expect(a.userId, 'a');
    expect(
      a.lastAtMs,
      kStart + 6 * kMinute,
      reason: 'they were not seen when the PC woke up',
    );
  });

  test('a clock moved back adds nothing and counts on from there', () {
    final _Call c = _Call(rosterOf(<String>['a']))
      ..after(2 * kMinute)
      ..after(-kHour)
      ..after(kMinute);
    expect(c.together('a'), 3 * kMinute);
    expect(c.merge().single.lastAtMs, c.now);
  });

  test('bots never count, also when recognised late or forgotten again', () {
    final _Call c = _Call(rosterOf(<String>['a', 'music']))..after(2 * kMinute);
    expect(idsOf(c.merge()), containsAll(<String>['a', 'music']));
    c.after(0, rosterOf(<String>['a', 'music'], bots: <String>{'music'}));
    expect(idsOf(c.merge()), <String>['a']);
    c
      ..after(2 * kMinute, rosterOf(<String>['a', 'music']))
      ..after(2 * kMinute);
    expect(idsOf(c.merge()), <String>['a']);
  });

  test('a blank name never replaces a known one', () {
    final _Call c = _Call(
      rosterOf(<String>['a', 'b'], names: <String, String>{'a': 'Kestrel'}),
      baseline: <RecentSquadEntry>[
        entryOf('b', name: 'Bram', lastAtMs: kStart - kDay),
      ],
    );
    final RecentSquadRoster blank = rosterOf(
      <String>['a', 'b'],
      names: <String, String>{'a': ' '},
    );
    c.after(kMinute, blank);
    expect(c.merge().first.name, 'Kestrel');
    final _Call unnamed = _Call(
      rosterOf(<String>['b'], names: <String, String>{'b': ''}),
      baseline: <RecentSquadEntry>[
        entryOf('b', name: 'Bram', lastAtMs: kStart - kDay),
      ],
    )..after(2 * kMinute);
    expect(unnamed.merge().single.name, 'Bram');
  });

  group('the same channel again', () {
    List<RecentSquadEntry> after(int gapMs, int callMs, {String? channelId}) {
      final _Call c = _Call(
        rosterOf(<String>['a'], channelId: channelId ?? kChannel),
        baseline: <RecentSquadEntry>[entryOf('a', lastAtMs: kStart - gapMs)],
      )..after(callMs);
      return c.merge();
    }

    test('9 and 10 minutes later continues, with no minimum', () {
      expect(
        after(9 * kMinute, 5 * kSecond).single.togetherMs,
        10 * kMinute + 5 * kSecond,
      );
      expect(after(10 * kMinute, kMinute).single.togetherMs, 11 * kMinute);
    });

    test('11 minutes later replaces, with the minimum', () {
      expect(after(11 * kMinute, kMinute).single.togetherMs, kMinute);
      expect(
        after(11 * kMinute, 59 * kSecond).single,
        entryOf('a', lastAtMs: kStart - 11 * kMinute),
      );
    });

    test('another channel replaces at once', () {
      final RecentSquadEntry e = after(
        kMinute,
        2 * kMinute,
        channelId: 'vc-2',
      ).single;
      expect(e.channelId, 'vc-2');
      expect(e.togetherMs, 2 * kMinute);
    });
  });

  test('merging again and again gives one result', () {
    final _Call c = _Call(
      rosterOf(<String>['a', 'b']),
      baseline: <RecentSquadEntry>[
        entryOf('a', lastAtMs: kStart - kMinute),
        entryOf('old', lastAtMs: kStart - kDay),
      ],
    )..after(2 * kMinute);
    final List<RecentSquadEntry> once = c.merge();
    expect(c.merge(), once);
    expect(c.merge(), once);
    expect(once.first.togetherMs, 12 * kMinute);
    expect(idsOf(once), <String>['a', 'b', 'old']);
  });

  test('blocked, removed and cleared people stay out', () {
    final _Call c = _Call(rosterOf(<String>['a', 'b', 'c']))
      ..after(2 * kMinute);
    expect(idsOf(c.merge(blocked: <String>{'a'})), <String>['b', 'c']);
    c.call = c.call.forget(<String>{'b'});
    c.after(2 * kMinute);
    expect(idsOf(c.merge()), <String>['a', 'c']);
    c
      ..call = c.call.cleared()
      ..after(2 * kMinute, rosterOf(<String>['a', 'b', 'c', 'd']))
      ..after(2 * kMinute);
    expect(idsOf(c.merge()), <String>['d']);
  });

  test('rosters compare by value', () {
    expect(rosterOf(<String>['a', 'b']), rosterOf(<String>['b', 'a']));
    expect(
      rosterOf(<String>['a', 'b']).hashCode,
      rosterOf(<String>['b', 'a']).hashCode,
    );
    expect(rosterOf(<String>['a']), isNot(rosterOf(<String>['b'])));
    expect(
      rosterOf(<String>['a']),
      isNot(rosterOf(<String>['a'], accruing: false)),
    );
  });
}
