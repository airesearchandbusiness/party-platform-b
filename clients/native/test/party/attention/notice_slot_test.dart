import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_binding.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_binding.dart';

const Duration _gap = Duration(milliseconds: 200);
const FluxerToast _long = FluxerToast(
  message: 'other',
  duration: Duration(seconds: 10),
);

void main() {
  late ProviderContainer container;
  late PartyNoticeSlot slot;
  late int calls;

  void start() {
    calls = 0;
    container = ProviderContainer();
    final Provider<void> host = Provider<void>((Ref ref) {
      slot = PartyNoticeSlot(ref, gap: _gap, onFree: () => calls++);
    });
    container.listen<void>(host, (_, _) {});
  }

  Toast toasts() => container.read(toastProvider.notifier);

  test('waits for the line on screen to go, then calls once', () {
    fakeAsync((FakeAsync async) {
      start();
      toasts().show(_long);
      expect(slot.isFree, isFalse);
      slot.wait();
      async.elapse(const Duration(seconds: 10));
      expect(calls, 0);
      async.elapse(fluxerToastAnimationDuration + _gap);
      expect(calls, 1);
      expect(slot.isFree, isTrue);
      toasts().show(_long);
      async.elapse(const Duration(minutes: 1));
      expect(calls, 1);
      container.dispose();
    });
  });

  test('does not cut in where one line replaces another', () {
    fakeAsync((FakeAsync async) {
      start();
      toasts().show(_long);
      slot.wait();
      async.elapse(const Duration(seconds: 1));
      toasts().show(const FluxerToast(message: 'next'));
      async.elapse(fluxerToastAnimationDuration);
      expect(container.read(toastProvider).single.toast.message, 'next');
      expect(calls, 0);
      async.elapse(const Duration(seconds: 5));
      expect(calls, 1);
      container.dispose();
    });
  });

  test('nobody waiting, no call; gone, no call', () {
    fakeAsync((FakeAsync async) {
      start();
      toasts().show(const FluxerToast(message: 'one'));
      async.elapse(const Duration(seconds: 5));
      expect(calls, 0);
      toasts().show(const FluxerToast(message: 'two'));
      slot.wait();
      container.dispose();
      async.elapse(const Duration(seconds: 5));
      expect(calls, 0);
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('the more urgent the news, the shorter the wait', () {
    final List<Duration> gaps = <Duration>[
      kRejoinNoticeGap,
      kPlayReminderNoticeGap,
      kSquadNoticeGap,
      kGameModeSummaryNoticeGap,
      kElevatedNoticeGap,
      kReminderToastGap,
      kMatchQuietNoticeGap,
    ];
    for (int i = 1; i < gaps.length; i++) {
      expect(gaps[i], greaterThan(gaps[i - 1]));
    }
  });
}
