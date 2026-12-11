import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

const LinkQualityLevel _hidden = LinkQualityLevel.hidden;
const LinkQualityLevel _good = LinkQualityLevel.good;
const LinkQualityLevel _fair = LinkQualityLevel.fair;
const LinkQualityLevel _poor = LinkQualityLevel.poor;

/// Feeds [raws] from nothing shown and returns the level shown after each.
List<LinkQualityLevel> _run(List<LinkQualityLevel> raws) {
  LinkQualityHysteresis state = LinkQualityHysteresis.initial;
  final List<LinkQualityLevel> shown = <LinkQualityLevel>[];
  for (final LinkQualityLevel raw in raws) {
    state = stepLinkLevel(state, raw);
    shown.add(state.shown);
  }
  return shown;
}

void main() {
  group('rawLinkLevel', () {
    test('hidden when nothing is known', () {
      expect(rawLinkLevel(), _hidden);
      expect(rawLinkLevel(quality: ConnectionQuality.unknown), _hidden);
    });

    test('good from any single known signal', () {
      expect(rawLinkLevel(quality: ConnectionQuality.excellent), _good);
      expect(rawLinkLevel(quality: ConnectionQuality.good), _good);
      expect(rawLinkLevel(rttMs: 20), _good);
      expect(rawLinkLevel(lossPercent: 0), _good);
      expect(rawLinkLevel(jitterMs: 3), _good);
    });

    test('poor or lost quality is poor', () {
      expect(rawLinkLevel(quality: ConnectionQuality.poor), _poor);
      expect(rawLinkLevel(quality: ConnectionQuality.lost, rttMs: 10), _poor);
    });

    const List<(int, LinkQualityLevel)> rttEdges = <(int, LinkQualityLevel)>[
      (149, _good),
      (150, _fair),
      (299, _fair),
      (300, _poor),
    ];
    for (final (int rtt, LinkQualityLevel expected) in rttEdges) {
      test('rtt $rtt ms is $expected', () {
        expect(rawLinkLevel(rttMs: rtt), expected);
      });
    }

    const List<(double, LinkQualityLevel)> lossEdges =
        <(double, LinkQualityLevel)>[
          (1.9, _good),
          (2, _fair),
          (4.9, _fair),
          (5, _poor),
        ];
    for (final (double loss, LinkQualityLevel expected) in lossEdges) {
      test('loss $loss % is $expected', () {
        expect(rawLinkLevel(lossPercent: loss), expected);
      });
    }

    const List<(double, LinkQualityLevel)> jitterEdges =
        <(double, LinkQualityLevel)>[
          (29, _good),
          (30, _fair),
          (49, _fair),
          (50, _poor),
        ];
    for (final (double jitter, LinkQualityLevel expected) in jitterEdges) {
      test('jitter $jitter ms is $expected', () {
        expect(rawLinkLevel(jitterMs: jitter), expected);
      });
    }

    test('the worst signal wins', () {
      expect(
        rawLinkLevel(
          quality: ConnectionQuality.excellent,
          rttMs: 20,
          lossPercent: 6,
          jitterMs: 1,
        ),
        _poor,
      );
      expect(
        rawLinkLevel(quality: ConnectionQuality.good, rttMs: 20, jitterMs: 31),
        _fair,
      );
    });
  });

  group('stepLinkLevel', () {
    test('the first known sample shows at once', () {
      expect(_run(<LinkQualityLevel>[_poor]), <LinkQualityLevel>[_poor]);
      expect(_run(<LinkQualityLevel>[_hidden, _good]), <LinkQualityLevel>[
        _hidden,
        _good,
      ]);
    });

    test('a worse level needs 2 samples in a row', () {
      expect(_run(<LinkQualityLevel>[_good, _poor, _poor]), <LinkQualityLevel>[
        _good,
        _good,
        _poor,
      ]);
    });

    test('a better level needs 3 samples in a row', () {
      expect(
        _run(<LinkQualityLevel>[_poor, _good, _good, _good]),
        <LinkQualityLevel>[_poor, _poor, _poor, _good],
      );
    });

    test('good/poor/good does not flicker', () {
      expect(
        _run(<LinkQualityLevel>[_good, _poor, _good, _poor, _good]),
        <LinkQualityLevel>[_good, _good, _good, _good, _good],
      );
    });

    test('poor/good/poor/good does not flicker', () {
      expect(
        _run(<LinkQualityLevel>[_poor, _good, _poor, _good, _good, _poor]),
        <LinkQualityLevel>[_poor, _poor, _poor, _poor, _poor, _poor],
      );
    });

    test('a pending level restarts when another level comes in between', () {
      expect(
        _run(<LinkQualityLevel>[_good, _fair, _poor, _poor]),
        <LinkQualityLevel>[_good, _good, _good, _poor],
      );
    });

    test('immediate (lost link) shows at once', () {
      final LinkQualityHysteresis good = stepLinkLevel(
        LinkQualityHysteresis.initial,
        _good,
      );
      expect(stepLinkLevel(good, _poor, immediate: true).shown, _poor);
      expect(stepLinkLevel(good, _poor).shown, _good);
    });

    test('3 hidden samples in a row revert to hidden', () {
      expect(
        _run(<LinkQualityLevel>[_fair, _hidden, _hidden, _hidden]),
        <LinkQualityLevel>[_fair, _fair, _fair, _hidden],
      );
      expect(
        _run(<LinkQualityLevel>[_fair, _hidden, _hidden, _fair, _hidden]),
        <LinkQualityLevel>[_fair, _fair, _fair, _fair, _fair],
      );
    });
  });
}
