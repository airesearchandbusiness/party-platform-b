import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/own_devices/own_device_conflict.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/test_l10n.dart';

const String _me = 'me';
const String _guild = 'g1';
const String _channel = 'vc-squad';
const String _local = 'conn-local';
const String _session = 'gw-session';

VoiceState _vs({
  required String connectionId,
  String userId = _me,
  String? guildId = _guild,
  String channelId = _channel,
  String? sessionId = 'other-session',
}) => VoiceState(
  userId: userId,
  guildId: guildId,
  channelId: channelId,
  connectionId: connectionId,
  sessionId: sessionId,
);

Map<String, VoiceState> _map(List<VoiceState> states) => <String, VoiceState>{
  for (final VoiceState vs in states) vs.connectionId!: vs,
};

List<String?> _ids(List<VoiceState> states) =>
    states.map((VoiceState vs) => vs.connectionId).toList();

void main() {
  group('partyOwnOtherDeviceConnections', () {
    List<String?> run(
      List<VoiceState> states, {
      String? guildId = _guild,
      String? channelId = _channel,
      String? currentUserId = _me,
      String? localConnectionId = _local,
      String? gatewaySessionId = _session,
    }) => _ids(
      partyOwnOtherDeviceConnections(
        voiceStates: _map(states),
        guildId: guildId,
        channelId: channelId,
        currentUserId: currentUserId,
        localConnectionId: localConnectionId,
        gatewaySessionId: gatewaySessionId,
      ),
    );

    final List<VoiceState> call = <VoiceState>[
      _vs(connectionId: _local, sessionId: _session),
      _vs(connectionId: 'phone'),
      _vs(userId: 'friend', connectionId: 'friend-conn'),
      _vs(channelId: 'vc-other', connectionId: 'elsewhere'),
      _vs(connectionId: 'stale', sessionId: _session),
    ];

    test('finds only my other device in this guild call', () {
      expect(run(call), <String>['phone']);
    });

    test('a DM call matches DM states only', () {
      final List<VoiceState> dm = <VoiceState>[
        _vs(guildId: null, connectionId: _local, sessionId: _session),
        _vs(guildId: null, connectionId: 'phone-dm'),
        _vs(connectionId: 'phone-guild'),
      ];
      expect(run(dm, guildId: null), <String>['phone-dm']);
      expect(run(dm), <String>['phone-guild']);
    });

    test('another user, a different channel and the local connection are '
        'never mine', () {
      expect(run(call), isNot(contains('friend-conn')));
      expect(run(call), isNot(contains('elsewhere')));
      expect(run(call), isNot(contains(_local)));
    });

    test(
      'a connection of this same gateway session is stale, not a device',
      () {
        expect(run(call), isNot(contains('stale')));
        expect(run(call, gatewaySessionId: null), contains('stale'));
      },
    );

    test('unknown local connection, user or channel finds nothing', () {
      expect(run(call, localConnectionId: null), isEmpty);
      expect(run(call, currentUserId: null), isEmpty);
      expect(run(call, channelId: null), isEmpty);
    });
  });

  group('partyOwnDeviceNoticeDecision', () {
    const String key = 'g1/vc-squad/conn-local';

    PartyOwnDeviceNoticeDecision decide(
      List<String> others, {
      bool connected = true,
      bool reconnecting = false,
      bool suppressed = false,
      String? callKey = key,
      String? previousCallKey = key,
      Set<String> seen = const <String>{},
    }) => partyOwnDeviceNoticeDecision(
      connected: connected,
      reconnecting: reconnecting,
      alertsSuppressed: suppressed,
      callKey: callKey,
      previousCallKey: previousCallKey,
      seenConnectionIds: seen,
      others: <VoiceState>[
        for (final String id in others) _vs(connectionId: id),
      ],
    );

    test('not connected forgets everything', () {
      final PartyOwnDeviceNoticeDecision d = decide(
        <String>['phone'],
        connected: false,
        seen: <String>{'phone'},
      );
      expect(d.show, isFalse);
      expect(d.nextSeen, isEmpty);
      expect(d.callKey, isNull);
    });

    test('the first snapshot of a call seeds without a notice', () {
      final PartyOwnDeviceNoticeDecision d = decide(<String>[
        'phone',
      ], previousCallKey: null);
      expect(d.show, isFalse);
      expect(d.nextSeen, <String>{'phone'});
      expect(d.callKey, key);
    });

    test('a newcomer shows the notice', () {
      final PartyOwnDeviceNoticeDecision d = decide(<String>['phone']);
      expect(d.show, isTrue);
      expect(_ids(d.newcomers), <String>['phone']);
      expect(d.nextSeen, <String>{'phone'});
    });

    test('suppressed alerts remember the newcomer without a notice', () {
      final PartyOwnDeviceNoticeDecision d = decide(<String>[
        'phone',
      ], suppressed: true);
      expect(d.show, isFalse);
      expect(d.newcomers, isEmpty);
      expect(d.nextSeen, <String>{'phone'});
    });

    test('reconnecting remembers, then a later newcomer shows', () {
      final PartyOwnDeviceNoticeDecision during = decide(<String>[
        'phone',
      ], reconnecting: true);
      expect(during.show, isFalse);
      expect(during.nextSeen, <String>{'phone'});
      final PartyOwnDeviceNoticeDecision after = decide(<String>[
        'phone',
        'tablet',
      ], seen: during.nextSeen);
      expect(after.show, isTrue);
      expect(_ids(after.newcomers), <String>['tablet']);
    });

    test('a new call key re-seeds', () {
      final PartyOwnDeviceNoticeDecision d = decide(
        <String>['phone', 'tablet'],
        callKey: 'g1/vc-squad/conn-new',
        seen: <String>{'phone'},
      );
      expect(d.show, isFalse);
      expect(d.nextSeen, <String>{'phone', 'tablet'});
      expect(d.callKey, 'g1/vc-squad/conn-new');
    });

    test('a device that leaves and comes back is new again', () {
      final PartyOwnDeviceNoticeDecision left = decide(
        <String>[],
        seen: <String>{'phone'},
      );
      expect(left.show, isFalse);
      expect(left.nextSeen, isEmpty);
      final PartyOwnDeviceNoticeDecision back = decide(<String>[
        'phone',
      ], seen: left.nextSeen);
      expect(back.show, isTrue);
    });

    test('two newcomers at once give one decision with both', () {
      final PartyOwnDeviceNoticeDecision d = decide(<String>['phone', 'tab']);
      expect(d.show, isTrue);
      expect(_ids(d.newcomers), <String>['phone', 'tab']);
    });

    test('nothing new shows nothing', () {
      final PartyOwnDeviceNoticeDecision d = decide(
        <String>['phone'],
        seen: <String>{'phone'},
      );
      expect(d.show, isFalse);
    });
  });

  group('partyOwnDeviceNoticeText', () {
    String text({required int count, required bool guardOn}) =>
        partyOwnDeviceNoticeText(
          testL10n,
          channelLabel: '#squad',
          count: count,
          guardOn: guardOn,
          productName: 'Party',
        );

    test('one device, guard on and off', () {
      expect(
        text(count: 1, guardOn: true),
        "You're also in #squad on another device. Party isn't playing it "
        'here.',
      );
      expect(
        text(count: 1, guardOn: false),
        "You're also in #squad on another device. You may hear yourself.",
      );
    });

    test('two devices, guard on and off', () {
      expect(
        text(count: 2, guardOn: true),
        "You're also in #squad on 2 other devices. Party isn't playing them "
        'here.',
      );
      expect(
        text(count: 2, guardOn: false),
        "You're also in #squad on 2 other devices. You may hear yourself.",
      );
    });
  });
}
