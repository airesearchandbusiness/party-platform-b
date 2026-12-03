import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/background/hidden_budget.dart';

void main() {
  const List<Duration> hiddenFors = <Duration>[
    Duration.zero,
    Duration(minutes: 4, seconds: 59),
    kHiddenAggressiveTrimAfter,
    Duration(hours: 2),
  ];

  test('focused and visible-on-another-monitor never reduce anything', () {
    for (final WindowAttention attention in <WindowAttention>[
      WindowAttention.focused,
      WindowAttention.visibleUnfocused,
    ]) {
      for (final bool saver in <bool>[true, false]) {
        for (final bool inVoice in <bool>[true, false]) {
          for (final Duration hiddenFor in hiddenFors) {
            final HiddenBudget budget = resolveHiddenBudget(
              attention: attention,
              saverEnabled: saver,
              inVoice: inVoice,
              hiddenFor: hiddenFor,
            );
            expect(
              budget,
              HiddenBudget.unrestricted,
              reason: '$attention saver=$saver voice=$inVoice $hiddenFor',
            );
            expect(budget.isReduced, isFalse);
          }
        }
      }
    }
  });

  test('hidden with the saver off keeps everything and trims at once, as '
      'upstream did on a hide', () {
    for (final bool inVoice in <bool>[true, false]) {
      for (final Duration hiddenFor in hiddenFors) {
        final HiddenBudget budget = resolveHiddenBudget(
          attention: WindowAttention.hidden,
          saverEnabled: false,
          inVoice: inVoice,
          hiddenFor: hiddenFor,
        );
        expect(budget.isReduced, isFalse);
        expect(budget.tickersEnabled, isTrue);
        expect(budget.statsPolling, isTrue);
        expect(budget.suspendRemoteVideo, isFalse);
        expect(budget.displayWakelockAllowed, isTrue);
        expect(budget.aggressiveTrimDue, isTrue);
      }
    }
  });

  test('hidden with the saver on stops tickers, stats, video and the '
      'display wakelock, in voice or not', () {
    for (final bool inVoice in <bool>[true, false]) {
      for (final Duration hiddenFor in hiddenFors) {
        final HiddenBudget budget = resolveHiddenBudget(
          attention: WindowAttention.hidden,
          saverEnabled: true,
          inVoice: inVoice,
          hiddenFor: hiddenFor,
        );
        expect(budget.isReduced, isTrue);
        expect(budget.tickersEnabled, isFalse);
        expect(budget.statsPolling, isFalse);
        expect(budget.suspendRemoteVideo, isTrue);
        expect(budget.displayWakelockAllowed, isFalse);
      }
    }
  });

  test('the aggressive trim falls due after five minutes hidden, only '
      'outside voice', () {
    final Map<(bool, Duration), bool> expected = <(bool, Duration), bool>{
      (false, Duration.zero): false,
      (false, const Duration(minutes: 4, seconds: 59)): false,
      (false, kHiddenAggressiveTrimAfter): true,
      (false, const Duration(hours: 2)): true,
      (true, Duration.zero): false,
      (true, const Duration(minutes: 4, seconds: 59)): false,
      (true, kHiddenAggressiveTrimAfter): false,
      (true, const Duration(hours: 2)): false,
    };
    for (final MapEntry<(bool, Duration), bool>(:key, value: due)
        in expected.entries) {
      expect(
        resolveHiddenBudget(
          attention: WindowAttention.hidden,
          saverEnabled: true,
          inVoice: key.$1,
          hiddenFor: key.$2,
        ).aggressiveTrimDue,
        due,
        reason: 'voice=${key.$1} hidden for ${key.$2}',
      );
    }
    expect(kHiddenAggressiveTrimAfter, const Duration(minutes: 5));
  });

  test('budgets compare by value', () {
    expect(
      resolveHiddenBudget(
        attention: WindowAttention.hidden,
        saverEnabled: true,
        inVoice: true,
        hiddenFor: Duration.zero,
      ),
      resolveHiddenBudget(
        attention: WindowAttention.hidden,
        saverEnabled: true,
        inVoice: false,
        hiddenFor: Duration.zero,
      ),
    );
    final HiddenBudget a = resolveHiddenBudget(
      attention: WindowAttention.hidden,
      saverEnabled: true,
      inVoice: false,
      hiddenFor: const Duration(hours: 1),
    );
    final HiddenBudget b = resolveHiddenBudget(
      attention: WindowAttention.hidden,
      saverEnabled: true,
      inVoice: false,
      hiddenFor: const Duration(hours: 2),
    );
    expect(identical(a, b), isFalse);
    expect(a, b);
    expect(a.hashCode, b.hashCode);
  });
}
