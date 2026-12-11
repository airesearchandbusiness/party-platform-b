import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blip_policy.dart';

const Duration _kWindow = Duration(minutes: 4);

PartySendBlipDecision _decide({
  bool enabled = true,
  bool connectionError = true,
  bool hasAttachments = false,
  bool upstreamWouldAwaitReconnect = false,
  int attemptsSoFar = 0,
  Duration? sinceNonce = const Duration(seconds: 1),
  Random? random,
}) => decidePartySendBlip(
  enabled: enabled,
  isTransientConnectionError: connectionError,
  hasAttachments: hasAttachments,
  upstreamWouldAwaitReconnect: upstreamWouldAwaitReconnect,
  attemptsSoFar: attemptsSoFar,
  sinceNonce: sinceNonce,
  dedupeWindow: _kWindow,
  random: random ?? Random(7),
);

/// A Random whose nextInt always returns [value], to pin the jitter.
class _FixedRandom implements Random {
  _FixedRandom(this.value);

  final int value;

  @override
  int nextInt(int max) => value.clamp(0, max - 1);

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0;
}

void main() {
  group('decidePartySendBlip', () {
    test('a connection error while connected is retried after about 2 s', () {
      final PartySendBlipDecision decision = _decide();
      expect(decision.action, PartySendBlipAction.retryAfterDelay);
      expect(decision.delay!.inMilliseconds, inInclusiveRange(1500, 2500));
    });

    test('later attempts back off to about 4 s and 8 s', () {
      expect(
        _decide(attemptsSoFar: 1).delay!.inMilliseconds,
        inInclusiveRange(3000, 5000),
      );
      expect(
        _decide(attemptsSoFar: 2).delay!.inMilliseconds,
        inInclusiveRange(6000, 10000),
      );
    });

    final Map<String, PartySendBlipDecision Function()> upstreamRows =
        <String, PartySendBlipDecision Function()>{
          'the setting is off': () => _decide(enabled: false),
          'the error is not a connection error': () =>
              _decide(connectionError: false),
          'the send has attachments': () => _decide(hasAttachments: true),
          'upstream parks it for the reconnect': () =>
              _decide(upstreamWouldAwaitReconnect: true),
          'three retries were made': () => _decide(attemptsSoFar: 3),
          'more than three retries were made': () => _decide(attemptsSoFar: 9),
          'the nonce time cannot be read': () => _decide(sinceNonce: null),
          'the dedupe window is nearly over': () =>
              _decide(sinceNonce: const Duration(minutes: 3, seconds: 29)),
        };
    for (final MapEntry<String, PartySendBlipDecision Function()> row
        in upstreamRows.entries) {
      test('stays upstream when ${row.key}', () {
        final PartySendBlipDecision decision = row.value();
        expect(decision.action, PartySendBlipAction.upstream);
        expect(decision.delay, isNull);
      });
    }

    test('the attempt cap allows the second retry and stops the third', () {
      expect(
        _decide(attemptsSoFar: 2).action,
        PartySendBlipAction.retryAfterDelay,
      );
      expect(_decide(attemptsSoFar: 3).action, PartySendBlipAction.upstream);
    });

    test('a resend landing exactly at the window margin stays upstream; '
        '1 ms earlier is retried', () {
      // With the jitter pinned to its lowest value the first delay is
      // 2000 - 500 = 1500 ms.
      const Duration delay = Duration(milliseconds: 1500);
      final Duration edge = _kWindow - kPartySendBlipWindowMargin - delay;
      final PartySendBlipDecision atEdge = _decide(
        sinceNonce: edge,
        random: _FixedRandom(0),
      );
      expect(atEdge.action, PartySendBlipAction.upstream);
      final PartySendBlipDecision justBefore = _decide(
        sinceNonce: edge - const Duration(milliseconds: 1),
        random: _FixedRandom(0),
      );
      expect(justBefore.action, PartySendBlipAction.retryAfterDelay);
      expect(justBefore.delay, delay);
    });

    test('the constants match the documented behaviour', () {
      expect(kPartySendBlipMaxRetries, 3);
      expect(kPartySendBlipBaseDelay, const Duration(seconds: 2));
      expect(kPartySendBlipMaxDelay, const Duration(seconds: 8));
      expect(kPartySendBlipWindowMargin, const Duration(seconds: 30));
    });
  });

  group('partySendPendingCaptionFor', () {
    for (final bool hasEntry in <bool>[false, true]) {
      for (final bool retryScheduled in <bool>[false, true]) {
        for (final bool resending in <bool>[false, true]) {
          for (final bool connected in <bool>[false, true]) {
            test('not sending: none (entry $hasEntry, retry $retryScheduled, '
                'resending $resending, connected $connected)', () {
              expect(
                partySendPendingCaptionFor(
                  isSending: false,
                  hasEntry: hasEntry,
                  retryScheduled: retryScheduled,
                  resending: resending,
                  gatewayConnected: connected,
                ),
                PartySendPendingState.none,
              );
            });
          }
        }
      }
    }

    final List<(bool, bool, bool, bool, PartySendPendingState)>
    sendingRows = <(bool, bool, bool, bool, PartySendPendingState)>[
      // (hasEntry, retryScheduled, resending, connected, expected)
      (false, false, false, true, PartySendPendingState.none),
      (false, false, false, false, PartySendPendingState.waitingForConnection),
      // Parked: tracked, nothing scheduled or in flight.
      (true, false, false, true, PartySendPendingState.waitingForConnection),
      (true, false, false, false, PartySendPendingState.waitingForConnection),
      (true, true, false, true, PartySendPendingState.retryingSoon),
      (true, true, false, false, PartySendPendingState.retryingSoon),
      (false, true, false, true, PartySendPendingState.retryingSoon),
      (false, true, false, false, PartySendPendingState.retryingSoon),
      // Timer fired, resend in flight: still "trying again", never a
      // false "waiting for connection" while the gateway is connected.
      (true, false, true, true, PartySendPendingState.retryingSoon),
      (true, false, true, false, PartySendPendingState.retryingSoon),
      (false, false, true, true, PartySendPendingState.retryingSoon),
    ];
    for (final (bool, bool, bool, bool, PartySendPendingState) row
        in sendingRows) {
      test('sending, entry ${row.$1}, retry ${row.$2}, resending ${row.$3}, '
          'connected ${row.$4}: ${row.$5.name}', () {
        expect(
          partySendPendingCaptionFor(
            isSending: true,
            hasEntry: row.$1,
            retryScheduled: row.$2,
            resending: row.$3,
            gatewayConnected: row.$4,
          ),
          row.$5,
        );
      });
    }
  });

  group('partyShouldSuppressSendErrorDialog', () {
    for (final (bool, bool, bool) row in <(bool, bool, bool)>[
      (false, false, false),
      (false, true, false),
      (true, false, false),
      (true, true, true),
    ]) {
      test('enabled ${row.$1}, connection error ${row.$2}: ${row.$3}', () {
        expect(
          partyShouldSuppressSendErrorDialog(
            enabled: row.$1,
            isTransientConnectionError: row.$2,
          ),
          row.$3,
        );
      });
    }
  });
}
