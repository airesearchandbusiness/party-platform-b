import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';

import 'os_quiet_test_support.dart';

class _Harness {
  _Harness({WindowAttention initial = WindowAttention.focused}) {
    container = ProviderContainer(
      overrides: [
        osQuietProbeProvider.overrideWithValue(probe.call),
        osQuietLogProvider.overrideWithValue(logs.add),
        windowAttentionProvider.overrideWith(
          () => FakeWindowAttention(initial),
        ),
      ],
    );
    container.listen<OsQuietState>(
      osQuietSamplerProvider,
      (OsQuietState? previous, OsQuietState next) {},
    );
  }

  final FakeProbe probe = FakeProbe();
  final List<String> logs = <String>[];
  late final ProviderContainer container;

  OsQuietState get state => container.read(osQuietSamplerProvider);

  void attention(WindowAttention value) => fakeAttention(container).set(value);
}

void main() {
  test('never samples while Party is focused', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.calls, 0);
      expect(h.state, OsQuietState.none);
      h.container.dispose();
    });
  });

  test('samples at once when focus leaves, then every 5 seconds', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..attention(WindowAttention.visibleUnfocused);
      async.flushTimers(flushPeriodicTimers: false);
      expect(h.probe.calls, 1);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.probe.calls, 4);
      h.container.dispose();
    });
  });

  test('starts sampling when built while Party is already hidden', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(initial: WindowAttention.hidden);
      async.elapse(Duration.zero);
      expect(h.probe.calls, 1);
      h.container.dispose();
    });
  });

  test('two readings in a row enter a state and two leave it', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      // One reading is not enough.
      expect(h.state.fullScreenGame, isFalse);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      // One odd reading (a loading screen, an Alt-Tab) changes nothing.
      h.probe.normal();
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);
      h.probe.game();
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      h.probe.normal();
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isFalse);

      h.probe.quietHours();
      async.elapse(kOsQuietSampleInterval * 2);
      expect(h.state, const OsQuietState(osQuiet: true));
      h.container.dispose();
    });
  });

  test('focus stops sampling but keeps the state for a grace period', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      // A click into Party between rounds keeps the game's state.
      h.attention(WindowAttention.focused);
      expect(h.state.fullScreenGame, isTrue);
      final int calls = h.probe.calls;
      async.elapse(kOsQuietFocusGrace - const Duration(seconds: 1));
      expect(h.probe.calls, calls);
      expect(h.state.fullScreenGame, isTrue);

      // Back in the game before the grace ends: still on, and one reading
      // in the game keeps it on.
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.state.fullScreenGame, isTrue);
      async.elapse(kOsQuietFocusGrace * 2);
      expect(h.state.fullScreenGame, isTrue);
      h.container.dispose();
    });
  });

  test('two readings without the game end it after a brief focus', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval);
      h.attention(WindowAttention.focused);
      async.elapse(const Duration(seconds: 3));

      h.probe.normal();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.state.fullScreenGame, isTrue);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isFalse);
      h.container.dispose();
    });
  });

  test('clears after Party stays focused for the grace period', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.probe.game();
      h.attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);

      h.attention(WindowAttention.focused);
      final int calls = h.probe.calls;
      async.elapse(kOsQuietFocusGrace);
      expect(h.state, OsQuietState.none);
      expect(h.probe.calls, calls);

      // Leaving again starts from scratch: two readings again.
      h.attention(WindowAttention.hidden);
      async.elapse(Duration.zero);
      expect(h.state.fullScreenGame, isFalse);
      async.elapse(kOsQuietSampleInterval);
      expect(h.state.fullScreenGame, isTrue);
      h.container.dispose();
    });
  });

  test('logs each distinct notification state once', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..attention(WindowAttention.visibleUnfocused);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.logs, hasLength(1));
      expect(h.logs.single, contains('${Quns.acceptsNotifications}'));

      h.probe.next = const OsQuietSample(quns: Quns.app);
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.logs, hasLength(2));
      expect(h.logs.last, contains('${Quns.app}'));

      h.probe.normal();
      async.elapse(kOsQuietSampleInterval * 3);
      expect(h.logs, hasLength(2));
      h.container.dispose();
    });
  });

  test('a failing probe counts as a quiet reading and keeps sampling', () {
    fakeAsync((FakeAsync async) {
      int calls = 0;
      final ProviderContainer container =
          ProviderContainer(
            overrides: [
              osQuietProbeProvider.overrideWithValue(() {
                calls++;
                throw StateError('boom');
              }),
              osQuietLogProvider.overrideWithValue((String _) {}),
              windowAttentionProvider.overrideWith(
                () => FakeWindowAttention(WindowAttention.hidden),
              ),
            ],
          )..listen<OsQuietState>(
            osQuietSamplerProvider,
            (OsQuietState? previous, OsQuietState next) {},
          );
      async.elapse(kOsQuietSampleInterval * 2);
      expect(calls, 3);
      expect(container.read(osQuietSamplerProvider), OsQuietState.none);
      container.dispose();
    });
  });
}
