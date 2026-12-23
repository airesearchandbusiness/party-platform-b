import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';
import 'package:fluxer_app/party/squad_alerts/squad_presence.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';

import 'support/squad_alert_fakes.dart';

final DateTime _t0 = DateTime.utc(2026);

DateTime _at({int minutes = 0, int seconds = 0}) =>
    _t0.add(Duration(minutes: minutes, seconds: seconds));

SquadSeat _seat(
  String userId, [
  String channelId = kSquadId,
  String guildId = kGuildId,
]) => SquadSeat(userId: userId, guildId: guildId, channelId: channelId);

const SquadWatchList _channelWatch = SquadWatchList(
  channels: <SquadWatchedChannel>[kSquadChannel],
);
const SquadWatchList _both = SquadWatchList(
  people: <SquadWatchedPerson>[kAdaPerson, kSamPerson],
  channels: <SquadWatchedChannel>[kSquadChannel],
);

SquadAlertTracker _tracker([
  SquadWatchList watch = kFriendsWatch,
  Set<SquadSeat> seats = const <SquadSeat>{},
]) => SquadAlertTracker(watch: watch)..rebase(seats);

void main() {
  group('people', () {
    test('from no voice to a seat is an arrival', () {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda)}, _t0);
      expect(t.hasPending, isTrue);
      expect(t.drain(_t0), <SquadAlert>[
        const SquadAlert(
          guildId: kGuildId,
          channelId: kSquadId,
          userIds: <String>[kAda],
          fromChannelWatch: false,
          arrivedUserIds: <String>{kAda},
        ),
      ]);
      expect(t.hasPending, isFalse);
    });

    test('moving is not', () {
      final SquadAlertTracker t = _tracker(kFriendsWatch, <SquadSeat>{
        _seat(kAda),
      })..observe(<SquadSeat>{_seat(kAda, kOtherId)}, _t0);
      expect(t.hasPending, isFalse);
    });

    test('moving while pending names the new channel', () {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda)}, _t0)
        ..observe(<SquadSeat>{_seat(kAda, kOtherId)}, _t0);
      expect(t.drain(_t0).single.channelId, kOtherId);
    });

    test('moving while held names the new channel', () {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda)}, _t0);
      t
        ..hold(t.drain(_t0))
        ..observe(<SquadSeat>{_seat(kAda, kOtherId)}, _t0);
      expect(t.releaseHeld(_t0), isTrue);
      expect(t.drain(_t0).single.channelId, kOtherId);
    });

    test('leaving while pending or held drops them', () {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda)}, _t0)
        ..observe(const <SquadSeat>{}, _t0);
      expect(t.hasPending, isFalse);

      t.observe(<SquadSeat>{_seat(kSam)}, _t0);
      t
        ..hold(t.drain(_t0))
        ..observe(const <SquadSeat>{}, _t0);
      expect(t.releaseHeld(_t0), isFalse);
    });

    test('back within the grace is as if never gone', () {
      SquadAlertTracker gone() =>
          _tracker(kFriendsWatch, <SquadSeat>{_seat(kAda)})
            ..observe(const <SquadSeat>{}, _t0);
      expect(
        (gone()..observe(<SquadSeat>{_seat(kAda)}, _at(seconds: 119)))
            .hasPending,
        isFalse,
      );
      expect(
        (gone()..observe(<SquadSeat>{_seat(kAda)}, _at(minutes: 2))).hasPending,
        isTrue,
      );
    });

    test('no grace for someone who left before being announced', () {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda)}, _t0)
        ..observe(const <SquadSeat>{}, _at(seconds: 1))
        ..observe(<SquadSeat>{_seat(kAda)}, _at(seconds: 2));
      expect(t.hasPending, isTrue);
    });

    test('a clock set back does not silence anyone', () {
      final SquadAlertTracker t =
          _tracker(kFriendsWatch, <SquadSeat>{_seat(kAda)})
            ..observe(const <SquadSeat>{}, _t0)
            ..observe(<SquadSeat>{_seat(kAda)}, _at(minutes: -60));
      expect(t.hasPending, isTrue);
    });
  });

  group('channels', () {
    test('empty to occupied counts, later joiners do not', () {
      final SquadAlertTracker t = _tracker(_channelWatch)
        ..observe(<SquadSeat>{_seat(kStranger)}, _t0);
      final SquadAlert alert = t.drain(_t0).single;
      expect(alert.fromChannelWatch, isTrue);
      expect(alert.userIds, <String>[kStranger]);
      expect(alert.arrivedUserIds, isEmpty);
      t
        ..commit(alert, _t0)
        ..observe(<SquadSeat>{_seat(kStranger), _seat('yan')}, _t0);
      expect(t.hasPending, isFalse);
    });

    test('a watched friend joining an occupied one counts for them', () {
      final SquadAlertTracker t = _tracker(_both, <SquadSeat>{_seat(kStranger)})
        ..observe(<SquadSeat>{_seat(kStranger), _seat(kAda)}, _t0);
      final SquadAlert alert = t.drain(_t0).single;
      expect(alert.fromChannelWatch, isFalse);
      expect(alert.userIds, <String>[kAda]);
    });

    test('a friend moving into an empty one counts', () {
      final SquadAlertTracker t = _tracker(_both, <SquadSeat>{
        _seat(kAda, kOtherId),
      })..observe(<SquadSeat>{_seat(kAda)}, _t0);
      expect(t.drain(_t0).single.fromChannelWatch, isTrue);
    });

    test('one alert per channel, watched people named first', () {
      final SquadAlertTracker t = _tracker(_both)
        ..observe(<SquadSeat>{_seat('bob'), _seat(kSam), _seat(kAda)}, _t0);
      expect(t.drain(_t0).single.userIds, <String>[kAda, kSam, 'bob']);
    });

    test('grace and cooldown', () {
      final SquadAlertTracker t =
          _tracker(_channelWatch, <SquadSeat>{_seat(kStranger)})
            ..observe(const <SquadSeat>{}, _t0)
            ..observe(<SquadSeat>{_seat('yan')}, _at(minutes: 1));
      expect(t.hasPending, isFalse, reason: 'empty for a minute only');

      t
        ..observe(const <SquadSeat>{}, _at(minutes: 2))
        ..observe(<SquadSeat>{_seat('yan')}, _at(minutes: 5));
      t.commit(t.drain(_at(minutes: 5)).single, _at(minutes: 5));
      t
        ..observe(const <SquadSeat>{}, _at(minutes: 6))
        ..observe(<SquadSeat>{_seat('yan')}, _at(minutes: 14));
      expect(t.hasPending, isFalse, reason: 'alerted 9 minutes ago');
      t
        ..observe(const <SquadSeat>{}, _at(minutes: 14))
        ..observe(<SquadSeat>{_seat('yan')}, _at(minutes: 17));
      expect(t.hasPending, isTrue);
    });
  });

  test('a person is named again only after the cooldown', () {
    SquadAlertTracker named() {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda)}, _t0);
      return t
        ..commit(t.drain(_t0).single, _t0)
        ..observe(const <SquadSeat>{}, _at(minutes: 1));
    }

    expect(
      (named()..observe(<SquadSeat>{_seat(kAda)}, _at(minutes: 9))).hasPending,
      isFalse,
    );
    expect(
      (named()..observe(<SquadSeat>{_seat(kAda)}, _at(minutes: 10))).hasPending,
      isTrue,
    );
  });

  test('at most three alerts at once, the biggest groups first', () {
    final SquadAlertTracker t =
        _tracker(
          SquadWatchList(
            people: <SquadWatchedPerson>[
              for (int i = 0; i < 6; i++)
                SquadWatchedPerson(userId: 'u$i', name: 'U$i'),
            ],
          ),
        )..observe(<SquadSeat>{
          _seat('u0', 'a'),
          _seat('u1', 'b'),
          _seat('u2', 'c'),
          _seat('u3', 'd'),
          _seat('u4', 'd'),
        }, _t0);
    expect(t.drain(_t0).map((SquadAlert a) => a.channelId), <String>[
      'd',
      'a',
      'b',
    ]);
    expect(t.hasPending, isFalse);
  });

  group('hold and release', () {
    test('comes back once, and not if named meanwhile', () {
      final SquadAlertTracker t = _tracker(_both)
        ..observe(<SquadSeat>{_seat(kAda)}, _t0);
      final List<SquadAlert> alerts = t.drain(_t0);
      t.hold(alerts);
      expect(t.hasPending, isFalse);
      expect(t.releaseHeld(_t0), isTrue);
      expect(t.drain(_t0), alerts);
      expect(t.releaseHeld(_t0), isFalse);

      t
        ..hold(alerts)
        ..commit(alerts.single, _t0);
      expect(t.releaseHeld(_at(minutes: 1)), isFalse);
    });
  });

  test('released arrivals stay held until the drain', () {
    final SquadAlertTracker t = _tracker()
      ..observe(<SquadSeat>{_seat(kAda)}, _t0);
    t
      ..hold(t.drain(_t0))
      ..releaseHeld(_t0)
      ..clearPending()
      ..rebase(<SquadSeat>{_seat(kAda)});
    expect(t.releaseHeld(_t0), isTrue);
    expect(t.drain(_t0), hasLength(1));
    expect(t.releaseHeld(_t0), isFalse);
  });

  test('no grace while the delivery is not over, grace after it', () {
    SquadAlertTracker away({required bool finished}) {
      final SquadAlertTracker t = _tracker(_both)
        ..observe(<SquadSeat>{_seat(kAda)}, _t0);
      final List<SquadAlert> alerts = t.drain(_t0);
      if (finished) {
        t.finish(alerts);
      }
      return t
        ..observe(const <SquadSeat>{}, _t0)
        ..observe(<SquadSeat>{_seat(kAda)}, _at(minutes: 1));
    }

    final SquadAlert again = away(
      finished: false,
    ).drain(_at(minutes: 1)).single;
    expect(again.arrivedUserIds, <String>{kAda});
    expect(again.fromChannelWatch, isTrue);
    expect(away(finished: true).hasPending, isFalse);
  });

  group('rebase', () {
    test('is never an arrival and forgets pending ones', () {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda)}, _t0)
        ..rebase(<SquadSeat>{_seat(kAda), _seat(kSam)});
      expect(t.hasPending, isFalse);
      t.observe(<SquadSeat>{_seat(kAda), _seat(kSam)}, _t0);
      expect(t.hasPending, isFalse);
    });

    test('keeps held people who still sit there, drops the others', () {
      SquadAlertTracker held() {
        final SquadAlertTracker t = _tracker()
          ..observe(<SquadSeat>{_seat(kAda)}, _t0);
        return t..hold(t.drain(_t0));
      }

      expect(
        (held()..rebase(<SquadSeat>{_seat(kAda)})).releaseHeld(_t0),
        isTrue,
      );
      expect((held()..rebase(const <SquadSeat>{})).releaseHeld(_t0), isFalse);
      expect(
        (held()..rebase(<SquadSeat>{_seat(kAda, kOtherId)})).releaseHeld(_t0),
        isFalse,
      );
    });

    test('keeps cooldowns and forgets who just left', () {
      final SquadAlertTracker t = _tracker()
        ..observe(<SquadSeat>{_seat(kAda), _seat(kSam)}, _t0);
      final SquadAlert alert = t.drain(_t0).single;
      t
        ..commit(
          SquadAlert(
            guildId: alert.guildId,
            channelId: alert.channelId,
            userIds: const <String>[kAda],
            fromChannelWatch: false,
          ),
          _t0,
        )
        ..observe(const <SquadSeat>{}, _t0)
        ..rebase(const <SquadSeat>{})
        ..observe(<SquadSeat>{_seat(kAda), _seat(kSam)}, _at(minutes: 1));
      expect(t.drain(_at(minutes: 1)).single.userIds, <String>[kSam]);
    });
  });

  test('adopt replaces one server without arrivals', () {
    const String other = 'g2';
    final SquadAlertTracker t =
        _tracker(kFriendsWatch, <SquadSeat>{_seat(kSam, kOtherId, other)})
          ..observe(<SquadSeat>{_seat(kSam, kOtherId, other), _seat(kAda)}, _t0)
          ..adopt(kGuildId, const <SquadSeat>{}, _t0);
    expect(t.hasPending, isFalse, reason: 'Ada is not in the snapshot');
    expect(t.state.seats, <SquadSeat>{_seat(kSam, kOtherId, other)});

    t
      ..adopt(kGuildId, <SquadSeat>{_seat(kAda)}, _t0)
      ..observe(<SquadSeat>{_seat(kSam, kOtherId, other), _seat(kAda)}, _t0);
    expect(t.hasPending, isFalse);
  });

  test('a changed list keeps what still applies', () {
    final SquadAlertTracker t = _tracker()
      ..observe(<SquadSeat>{_seat(kAda), _seat(kSam)}, _t0)
      ..setWatch(
        const SquadWatchList(
          people: <SquadWatchedPerson>[
            kAdaPerson,
            SquadWatchedPerson(userId: kStranger, name: 'Zed'),
          ],
        ),
        seats: <SquadSeat>{_seat(kAda), _seat(kStranger)},
      );
    expect(t.drain(_t0).single.userIds, <String>[kAda]);
  });
}
