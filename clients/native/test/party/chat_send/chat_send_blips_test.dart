import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blips.dart';

import 'support/fake_blip_timers.dart';

void main() {
  late FakeBlipTimers timers;
  late ProviderContainer container;

  PartyChatSendBlips blips() =>
      container.read(partyChatSendBlipsProvider.notifier);

  setUp(() {
    timers = FakeBlipTimers();
    container = ProviderContainer(
      overrides: <Override>[
        partySendBlipTimerFactoryProvider.overrideWithValue(timers.call),
      ],
    );
    addTearDown(container.dispose);
  });

  test('a scheduled retry fires once and then shows as resending', () {
    int due = 0;
    bool? scheduledWhenDue;
    blips().scheduleRetry('m1', const Duration(seconds: 2), () {
      due++;
      scheduledWhenDue = container
          .read(partySendBlipEntryProvider('m1'))
          ?.retryScheduled;
    });
    expect(
      container.read(partySendBlipEntryProvider('m1')),
      const PartySendBlipEntry(attempts: 1, retryScheduled: true),
    );
    expect(timers.created.single.delay, const Duration(seconds: 2));

    timers
      ..fireAll()
      ..fireAll();

    expect(due, 1);
    expect(scheduledWhenDue, isFalse);
    expect(
      container.read(partySendBlipEntryProvider('m1')),
      const PartySendBlipEntry(
        attempts: 1,
        retryScheduled: false,
        resending: true,
      ),
    );
  });

  test('a resend in flight stops showing as resending once it is parked or '
      'rescheduled', () {
    blips().scheduleRetry('m1', const Duration(seconds: 2), () {});
    timers.fireAll();
    expect(container.read(partySendBlipEntryProvider('m1'))?.resending, isTrue);

    blips().scheduleRetry('m1', const Duration(seconds: 4), () {});
    expect(
      container.read(partySendBlipEntryProvider('m1')),
      const PartySendBlipEntry(attempts: 2, retryScheduled: true),
    );

    timers.fireAll();
    blips().noteParked('m1');
    expect(
      container.read(partySendBlipEntryProvider('m1')),
      const PartySendBlipEntry(attempts: 2, retryScheduled: false),
    );
  });

  test('forget cancels the timer and removes the entry', () {
    int due = 0;
    blips().scheduleRetry('m1', const Duration(seconds: 2), () => due++);
    blips().forget('m1');

    expect(timers.created.single.cancelled, isTrue);
    expect(container.read(partySendBlipEntryProvider('m1')), isNull);
    expect(blips().attemptsFor('m1'), 0);
    timers.fireAll();
    expect(due, 0);
  });

  test('forgetAll cancels every timer', () {
    int due = 0;
    blips()
      ..scheduleRetry('m1', const Duration(seconds: 2), () => due++)
      ..scheduleRetry('m2', const Duration(seconds: 2), () => due++)
      ..noteParked('m3')
      ..forgetAll();

    expect(timers.active, isEmpty);
    expect(container.read(partyChatSendBlipsProvider), isEmpty);
    for (final FakeBlipTimer timer in timers.created) {
      timer.fire(evenIfCancelled: true);
    }
    expect(due, 0);
  });

  test('rescheduling the same message cancels the earlier timer', () {
    final List<String> due = <String>[];
    blips()
      ..scheduleRetry('m1', const Duration(seconds: 2), () => due.add('first'))
      ..scheduleRetry(
        'm1',
        const Duration(seconds: 4),
        () => due.add('second'),
      );

    expect(timers.created.first.cancelled, isTrue);
    timers.created.first.fire(evenIfCancelled: true);
    timers.fireAll();
    expect(due, <String>['second']);
  });

  test('attempts accumulate across retries', () {
    for (int i = 0; i < 3; i++) {
      blips().scheduleRetry('m1', const Duration(seconds: 2), () {});
      timers.fireAll();
    }
    expect(blips().attemptsFor('m1'), 3);
    expect(blips().attemptsFor('other'), 0);
  });

  test('noteParked keeps the attempts and cancels a pending retry', () {
    int due = 0;
    blips()
      ..scheduleRetry('m1', const Duration(seconds: 2), () => due++)
      ..noteParked('m1');

    expect(
      container.read(partySendBlipEntryProvider('m1')),
      const PartySendBlipEntry(attempts: 1, retryScheduled: false),
    );
    timers.fireAll();
    expect(due, 0);

    blips().noteParked('fresh');
    expect(
      container.read(partySendBlipEntryProvider('fresh')),
      const PartySendBlipEntry(attempts: 0, retryScheduled: false),
    );
  });

  test('listeners hear each change, and the per-message select only its '
      'own', () {
    final List<Map<String, PartySendBlipEntry>> all =
        <Map<String, PartySendBlipEntry>>[];
    final List<PartySendBlipEntry?> m1 = <PartySendBlipEntry?>[];
    container
      ..listen<Map<String, PartySendBlipEntry>>(
        partyChatSendBlipsProvider,
        (_, Map<String, PartySendBlipEntry> next) => all.add(next),
      )
      ..listen<PartySendBlipEntry?>(
        partySendBlipEntryProvider('m1'),
        (_, PartySendBlipEntry? next) => m1.add(next),
      );

    blips().scheduleRetry('m1', const Duration(seconds: 2), () {});
    blips().noteParked('m2');
    timers.fireAll();
    blips().forget('m1');

    expect(all, hasLength(4));
    expect(m1, <PartySendBlipEntry?>[
      const PartySendBlipEntry(attempts: 1, retryScheduled: true),
      const PartySendBlipEntry(
        attempts: 1,
        retryScheduled: false,
        resending: true,
      ),
      null,
    ]);
  });

  test(
    'releaseFromDispose cancels timers now and clears entries soon',
    () async {
      blips()
        ..scheduleRetry('m1', const Duration(seconds: 2), () {})
        ..releaseFromDispose();
      expect(timers.created.single.cancelled, isTrue);
      await Future<void>.value();
      expect(container.read(partyChatSendBlipsProvider), isEmpty);
    },
  );

  test('disposing the container cancels pending timers', () {
    blips().scheduleRetry('m1', const Duration(seconds: 2), () {});
    container.dispose();
    expect(timers.created.single.cancelled, isTrue);
  });
}
