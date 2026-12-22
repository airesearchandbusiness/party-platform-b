import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/cues/social_cue_policy.dart';
import 'package:fluxer_app/party/spoken_roster/roster_tracker.dart';
import 'package:fluxer_dart/gateway.dart';

final DateTime _t0 = DateTime.utc(2026);

DateTime _at(int ms) => _t0.add(Duration(milliseconds: ms));

VoiceState _voice(
  String userId, {
  String? connection,
  String? guildId = 'g',
  String? channelId = 'c',
}) => VoiceState(
  userId: userId,
  connectionId: connection ?? 'conn-$userId',
  guildId: guildId,
  channelId: channelId,
);

RosterObservation _observe(
  List<VoiceState> states, {
  String? guildId = 'g',
  String? channelId = 'c',
  String? activeConnectionId = 'conn-me',
  bool phaseConnected = true,
  Set<String> blocked = const <String>{},
}) => rosterObservationFrom(
  voiceStates: <String, VoiceState>{
    for (final VoiceState state in states) state.connectionId!: state,
  },
  guildId: guildId,
  channelId: channelId,
  activeConnectionId: activeConnectionId,
  phaseConnected: phaseConnected,
  accountUserId: 'me',
  blockedUserIds: blocked,
);

RosterObservation _look(
  Iterable<String> members, {
  bool trusted = true,
  String? callKey = 'g|c',
}) => RosterObservation(
  callKey: callKey,
  memberIds: members.toSet(),
  trusted: trusted,
);

/// A call with [members] that settled long before t0.
RosterTrackerState _settled(Iterable<String> members) => RosterTrackerState(
  callKey: 'g|c',
  baseline: members.toSet(),
  trustedSince: _at(-60000),
);

/// Feeds [steps], each a time in ms and what the call then looks like.
RosterTrackerState _feed(
  RosterTrackerState start,
  List<(int, RosterObservation)> steps,
) => steps.fold(
  start,
  (RosterTrackerState s, (int, RosterObservation) step) =>
      observeRoster(s, step.$2, _at(step.$1)),
);

List<String> _ids(List<RosterChange> changes) => <String>[
  for (final RosterChange change in changes) change.userId,
];

void main() {
  group('rosterObservationFrom', () {
    test('leaves out the player, on every device', () {
      final RosterObservation seen = _observe(<VoiceState>[
        _voice('me'),
        _voice('me', connection: 'my-phone'),
        _voice('ada'),
      ]);
      expect(seen.memberIds, <String>{'ada'});
      expect(seen.trusted, isTrue);
    });

    test('counts a person with two connections once', () {
      expect(
        _observe(<VoiceState>[
          _voice('me'),
          _voice('ada'),
          _voice('ada', connection: 'ada-phone'),
        ]).memberIds,
        <String>{'ada'},
      );
    });

    test('leaves out blocked people and other channels', () {
      expect(
        _observe(
          <VoiceState>[
            _voice('me'),
            _voice('ada'),
            _voice('troll'),
            _voice('sam', channelId: 'other'),
            _voice('kim', guildId: 'other'),
          ],
          blocked: <String>{'troll'},
        ).memberIds,
        <String>{'ada'},
      );
    });

    test('a private call has a null or an empty guild id', () {
      final List<VoiceState> states = <VoiceState>[
        _voice('me', guildId: null),
        _voice('ada', guildId: ''),
      ];
      final RosterObservation withNull = _observe(states, guildId: null);
      final RosterObservation withEmpty = _observe(states, guildId: '');
      expect(withNull.memberIds, <String>{'ada'});
      expect(withNull.trusted, isTrue);
      expect(withEmpty.memberIds, <String>{'ada'});
      expect(withEmpty.callKey, withNull.callKey);
    });

    test('is trusted only while connected and listed with this device', () {
      final List<VoiceState> states = <VoiceState>[
        _voice('me', connection: 'my-phone'),
        _voice('ada'),
      ];
      expect(_observe(states).trusted, isFalse);
      expect(_observe(states, activeConnectionId: null).trusted, isTrue);
      expect(
        _observe(
          states,
          activeConnectionId: null,
          phaseConnected: false,
        ).trusted,
        isFalse,
      );
      expect(
        _observe(<VoiceState>[_voice('me', channelId: 'moved')]).trusted,
        isFalse,
      );
      expect(_observe(<VoiceState>[]).trusted, isFalse);
    });

    test('outside voice there is no call', () {
      final RosterObservation seen = _observe(<VoiceState>[
        _voice('ada'),
      ], channelId: null);
      expect(seen.callKey, isNull);
      expect(seen.trusted, isFalse);
    });
  });

  group('observeRoster', () {
    test('the first look at a call is silent', () {
      final RosterTrackerState s = observeRoster(
        const RosterTrackerState(),
        _look(<String>['ada', 'sam']),
        _t0,
      );
      expect(s.baseline, <String>{'ada', 'sam'});
      expect(s.pendingIds, isEmpty);
    });

    test('changes in the first 3 seconds are silent, later ones are not', () {
      final RosterTrackerState settling = _feed(
        const RosterTrackerState(),
        <(int, RosterObservation)>[
          (0, _look(<String>[])),
          (2999, _look(<String>['ada'])),
        ],
      );
      expect(settling.pendingIds, isEmpty);
      final RosterTrackerState after = _feed(
        settling,
        <(int, RosterObservation)>[
          (3000, _look(<String>['ada', 'sam'])),
        ],
      );
      expect(_ids(after.joined), <String>['sam']);
    });

    test('losing trust drops what was pending and settles again', () {
      final RosterTrackerState s = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>['ada', 'sam'])),
          (100, _look(<String>['ada', 'sam'], trusted: false)),
          (200, _look(<String>['ada', 'sam', 'kim'])),
        ],
      );
      expect(s.pendingIds, isEmpty);
      expect(s.trustedSince, _at(200));
      expect(s.baseline, <String>{'ada', 'sam', 'kim'});
    });

    test('an emptied list that comes back in part stays silent, and the '
        'missing person is news again only after that', () {
      RosterTrackerState s = _feed(
        _settled(<String>['ada', 'sam']),
        <(int, RosterObservation)>[
          (0, _look(<String>[], trusted: false)),
          (500, _look(<String>['ada'])),
        ],
      );
      expect(s.pendingIds, isEmpty);
      expect(s.returning, <String>{'sam'});

      // Sam was there all along: their next mute puts them on the list.
      s = _feed(s, <(int, RosterObservation)>[
        (9000, _look(<String>['ada', 'sam'])),
      ]);
      expect(s.pendingIds, isEmpty);
      expect(s.returning, isEmpty);

      s = _feed(s, <(int, RosterObservation)>[
        (10000, _look(<String>['ada'])),
      ]);
      expect(_ids(s.left), <String>['sam']);
      s = takeDue(s, _at(12500))!.state;
      s = _feed(s, <(int, RosterObservation)>[
        (13000, _look(<String>['ada', 'sam'])),
      ]);
      expect(_ids(s.joined), <String>['sam']);
    });

    test('the people who may return are forgotten with the call', () {
      final RosterTrackerState s =
          _feed(_settled(<String>['sam']), <(int, RosterObservation)>[
            (0, _look(<String>[], trusted: false)),
            (100, _look(<String>[])),
            (200, _look(<String>[], callKey: 'g|other')),
          ]);
      expect(s.returning, isEmpty);
    });

    test('three changes at once are a snapshot, two are people', () {
      final RosterTrackerState three = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>['ada', 'zed'])),
          (10, _look(<String>['zed', 'sam', 'kim'])),
        ],
      );
      expect(three.pendingIds, isEmpty);
      expect(three.baseline, <String>{'zed', 'sam', 'kim'});

      final RosterTrackerState two = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>['ada', 'sam', 'kim'])),
        ],
      );
      expect(_ids(two.joined), <String>['sam', 'kim']);
    });

    test('a short blip says nothing, in either order', () {
      final RosterTrackerState joinedAndLeft = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>['ada', 'sam'])),
          (500, _look(<String>['ada'])),
        ],
      );
      expect(joinedAndLeft.pendingIds, isEmpty);
      final RosterTrackerState leftAndJoined = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>[])),
          (2400, _look(<String>['ada'])),
        ],
      );
      expect(leftAndJoined.pendingIds, isEmpty);
    });

    test('above 25 people including the player it is silent', () {
      List<String> crowd(int n) => <String>[for (int i = 0; i < n; i++) 'u$i'];
      const int others = kSocialCueMaxParticipants - 1;
      expect(
        _ids(
          _feed(_settled(crowd(others - 1)), <(int, RosterObservation)>[
            (0, _look(crowd(others))),
          ]).joined,
        ),
        hasLength(1),
      );
      final RosterTrackerState over = _feed(
        _settled(crowd(others - 1)),
        <(int, RosterObservation)>[
          (0, _look(crowd(others))),
          (10, _look(crowd(others + 1))),
        ],
      );
      expect(over.pendingIds, isEmpty);
      expect(over.baseline, hasLength(others + 1));
    });

    test('another call, or none, starts over', () {
      final RosterTrackerState pending = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>['ada', 'sam'])),
        ],
      );
      final RosterTrackerState other = observeRoster(
        pending,
        _look(<String>['kim'], callKey: 'g|other'),
        _at(100),
      );
      expect(other.pendingIds, isEmpty);
      expect(other.baseline, <String>{'kim'});
      final RosterTrackerState none = observeRoster(
        pending,
        _look(<String>[], callKey: null, trusted: false),
        _at(100),
      );
      expect(none, const RosterTrackerState());
    });

    test('at most 25 changes wait; the oldest go first', () {
      RosterTrackerState s = _settled(<String>[]);
      // One in, one out keeps the call small while leaves pile up.
      for (int i = 0; i < 30; i++) {
        s = RosterTrackerState(
          callKey: s.callKey,
          baseline: <String>{'u$i'},
          trustedSince: s.trustedSince,
          left: s.left,
        );
        s = observeRoster(s, _look(<String>[]), _at(i));
      }
      expect(s.left, hasLength(kRosterMaxPending));
      expect(s.left.first.userId, 'u5');
    });

    test('adoptSilently follows the call with nothing to say', () {
      RosterTrackerState s = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>['ada', 'sam'])),
        ],
      );
      s = adoptSilently(s, _look(<String>['ada', 'sam', 'kim']), _at(100));
      expect(s.pendingIds, isEmpty);
      expect(s.baseline, <String>{'ada', 'sam', 'kim'});
      expect(s.trustedSince, _at(-60000));
    });
  });

  group('takeDue', () {
    test('five single joins become one flush after exactly 1200 ms', () {
      final List<String> squad = <String>[];
      RosterTrackerState s = _settled(<String>[]);
      for (int i = 0; i < 5; i++) {
        squad.add('u$i');
        s = observeRoster(s, _look(squad), _at(i * 200));
      }
      expect(nextDueAt(s), _at(1200));
      expect(takeDue(s, _at(1199)), isNull);
      final RosterFlush flush = takeDue(s, _at(1200))!;
      expect(flush.direction, RosterDirection.joined);
      expect(flush.userIds, squad);
      expect(flush.state.pendingIds, isEmpty);
      expect(nextDueAt(flush.state), isNull);
    });

    test('a leave is due after exactly 2500 ms', () {
      final RosterTrackerState s = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[(0, _look(<String>[]))],
      );
      expect(nextDueAt(s), _at(2500));
      expect(takeDue(s, _at(2499)), isNull);
      final RosterFlush flush = takeDue(s, _at(2500))!;
      expect(flush.direction, RosterDirection.left);
      expect(flush.userIds, <String>['ada']);
    });

    test('the direction due first goes first', () {
      final RosterTrackerState leaveFirst = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>[])),
          (2000, _look(<String>['sam'])),
        ],
      );
      final RosterFlush first = takeDue(leaveFirst, _at(4000))!;
      expect(first.direction, RosterDirection.left);
      expect(_ids(first.state.joined), <String>['sam']);
      final RosterFlush second = takeDue(first.state, _at(4000))!;
      expect(second.direction, RosterDirection.joined);

      final RosterTrackerState joinFirst = _feed(
        _settled(<String>['ada']),
        <(int, RosterObservation)>[
          (0, _look(<String>[])),
          (1000, _look(<String>['sam'])),
        ],
      );
      expect(takeDue(joinFirst, _at(4000))!.direction, RosterDirection.joined);
    });

    test('a change older than 12 seconds is dropped unsaid', () {
      final RosterTrackerState s = _feed(
        _settled(<String>[]),
        <(int, RosterObservation)>[
          (0, _look(<String>['ada'])),
          (12000, _look(<String>['ada', 'sam'])),
        ],
      );
      expect(takeDue(s, _at(12000))!.userIds, <String>['ada', 'sam']);
      final RosterFlush dropped = takeDue(s, _at(12001))!;
      expect(dropped.userIds, isEmpty);
      expect(_ids(dropped.state.joined), <String>['sam']);
      expect(takeDue(dropped.state, _at(12001)), isNull);
    });
  });

  group('RosterMentionLimiter', () {
    test('says one person at most four times a minute', () {
      final RosterMentionLimiter limiter = RosterMentionLimiter();
      for (int i = 0; i < 4; i++) {
        expect(limiter.take(<String>['ada'], _at(i * 1000)), <String>['ada']);
      }
      expect(limiter.take(<String>['ada', 'sam'], _at(5000)), <String>['sam']);
      expect(limiter.take(<String>['ada'], _at(59999)), isEmpty);
      expect(limiter.take(<String>['ada'], _at(60000)), <String>['ada']);
    });

    test('forgets people over time and stays bounded', () {
      final RosterMentionLimiter limiter = RosterMentionLimiter()
        ..take(<String>[for (int i = 0; i < 500; i++) 'u$i'], _t0);
      expect(limiter.tracked, RosterMentionLimiter.kMaxTracked);
      limiter.take(<String>['ada'], _at(60000));
      expect(limiter.tracked, 1);
    });
  });
}
