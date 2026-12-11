import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show StatsReport;
import 'package:fluxer_app/party/link_quality/link_stats_parser.dart';

StatsReport _report(String id, String type, Map<String, Object?> values) =>
    StatsReport(id, type, 0, <dynamic, dynamic>{...values});

StatsReport _outbound({
  String kindKey = 'kind',
  String kind = 'audio',
  Object? remoteId = 'RI1',
  Object? packetsSent = 1000,
}) => _report('OT1', 'outbound-rtp', <String, Object?>{
  kindKey: kind,
  'remoteId': ?remoteId,
  'packetsSent': ?packetsSent,
});

StatsReport _remoteInbound({
  String id = 'RI1',
  Object? roundTripTime = 0.042,
  Object? jitter = 0.012,
  Object? fractionLost = 0.01,
  Object? packetsLost = 10,
}) => _report(id, 'remote-inbound-rtp', <String, Object?>{
  'kind': 'audio',
  'roundTripTime': ?roundTripTime,
  'jitter': ?jitter,
  'fractionLost': ?fractionLost,
  'packetsLost': ?packetsLost,
});

StatsReport _pair(
  String id, {
  String state = 'succeeded',
  Object? nominated = true,
  Object? rtt = 0.08,
}) => _report(id, 'candidate-pair', <String, Object?>{
  'state': state,
  'nominated': ?nominated,
  'currentRoundTripTime': ?rtt,
});

void main() {
  group('parseLinkStatsReports', () {
    test('reads the remote-inbound report the audio outbound names', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _outbound(),
        _remoteInbound(),
        _pair('CP1', rtt: 0.5),
      ]);
      expect(snapshot, isNotNull);
      expect(snapshot!.rttMs, closeTo(42, 1e-9));
      expect(snapshot.jitterMs, closeTo(12, 1e-9));
      expect(snapshot.fractionLost, 0.01);
      expect(snapshot.packetsLost, 10);
      expect(snapshot.packetsSent, 1000);
    });

    test('accepts mediaType instead of kind', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _outbound(kindKey: 'mediaType'),
        _remoteInbound(),
      ]);
      expect(snapshot?.rttMs, closeTo(42, 1e-9));
    });

    test('falls back to the nominated succeeded candidate pair', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _pair('CP0', nominated: false, rtt: 0.2),
        _pair('CP1', state: 'in-progress', rtt: 0.3),
        _pair('CP2', rtt: 0.07),
      ]);
      expect(snapshot, isNotNull);
      expect(snapshot!.rttMs, closeTo(70, 1e-9));
      expect(snapshot.jitterMs, isNull);
      expect(snapshot.fractionLost, isNull);
      expect(snapshot.packetsSent, isNull);
    });

    test('takes any succeeded pair when none is nominated', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _pair('CP1', state: 'failed', rtt: 0.9),
        _pair('CP2', nominated: false, rtt: 0.11),
      ]);
      expect(snapshot?.rttMs, closeTo(110, 1e-9));
    });

    test('the candidate pair fills only a missing round trip', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _outbound(),
        _remoteInbound(roundTripTime: null),
        _pair('CP1', rtt: 0.09),
      ]);
      expect(snapshot?.rttMs, closeTo(90, 1e-9));
      expect(snapshot?.jitterMs, closeTo(12, 1e-9));
    });

    test('accepts numeric strings', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _outbound(packetsSent: '500'),
        _remoteInbound(
          roundTripTime: '0.25',
          jitter: ' 0.031 ',
          fractionLost: '0.05',
          packetsLost: '7',
        ),
        _pair('CP1', nominated: 'true', rtt: '0.5'),
      ]);
      expect(snapshot!.rttMs, closeTo(250, 1e-9));
      expect(snapshot.jitterMs, closeTo(31, 1e-9));
      expect(snapshot.fractionLost, closeTo(0.05, 1e-9));
      expect(snapshot.packetsLost, 7);
      expect(snapshot.packetsSent, 500);
    });

    test('a missing remoteId keeps only the outbound counters', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _outbound(remoteId: null),
        _remoteInbound(),
      ]);
      expect(snapshot!.rttMs, isNull);
      expect(snapshot.jitterMs, isNull);
      expect(snapshot.packetsSent, 1000);
    });

    test(
      'a remoteId that names no report keeps only the outbound counters',
      () {
        final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
          _outbound(remoteId: 'missing'),
          _remoteInbound(),
        ]);
        expect(snapshot!.rttMs, isNull);
        expect(snapshot.packetsLost, isNull);
      },
    );

    test('a remoteId that names a report of another type is ignored', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _outbound(remoteId: 'CP1'),
        _pair('CP1', rtt: 0.06),
      ]);
      expect(snapshot!.rttMs, closeTo(60, 1e-9));
      expect(snapshot.jitterMs, isNull);
    });

    test('a video-only outbound is ignored', () {
      expect(
        parseLinkStatsReports(<StatsReport>[
          _outbound(kind: 'video'),
          _remoteInbound(),
        ]),
        isNull,
      );
    });

    test('NaN, infinite, negative and non-numeric values read as missing', () {
      expect(
        parseLinkStatsReports(<StatsReport>[
          _outbound(packetsSent: -1),
          _remoteInbound(
            roundTripTime: double.nan,
            jitter: -0.01,
            fractionLost: 'abc',
            packetsLost: double.infinity,
          ),
          _pair('CP1', rtt: 'NaN'),
        ]),
        isNull,
      );
    });

    test('a fractionLost above 1 reads as missing', () {
      final LinkStatsSnapshot? snapshot = parseLinkStatsReports(<StatsReport>[
        _outbound(),
        _remoteInbound(fractionLost: 3),
      ]);
      expect(snapshot!.fractionLost, isNull);
    });

    test('an empty list gives null', () {
      expect(parseLinkStatsReports(<StatsReport>[]), isNull);
    });
  });

  group('lossPercentBetween', () {
    const LinkStatsSnapshot first = LinkStatsSnapshot(
      packetsLost: 10,
      packetsSent: 1000,
    );

    test('uses fractionLost when present', () {
      expect(
        lossPercentBetween(null, const LinkStatsSnapshot(fractionLost: 0.03)),
        closeTo(3, 1e-9),
      );
    });

    test('the first sample without fractionLost gives null', () {
      expect(lossPercentBetween(null, first), isNull);
    });

    test('uses the counter deltas', () {
      expect(
        lossPercentBetween(
          first,
          const LinkStatsSnapshot(packetsLost: 13, packetsSent: 1097),
        ),
        closeTo(3, 1e-9),
      );
    });

    test('a counter that went down (reset) gives null', () {
      expect(
        lossPercentBetween(
          first,
          const LinkStatsSnapshot(packetsLost: 2, packetsSent: 1100),
        ),
        isNull,
      );
      expect(
        lossPercentBetween(
          first,
          const LinkStatsSnapshot(packetsLost: 12, packetsSent: 50),
        ),
        isNull,
      );
    });

    test('a zero delta (muted mic) gives null, not 0 %', () {
      expect(lossPercentBetween(first, first), isNull);
    });

    test('missing counters give null', () {
      expect(
        lossPercentBetween(first, const LinkStatsSnapshot(packetsSent: 1100)),
        isNull,
      );
    });
  });
}
