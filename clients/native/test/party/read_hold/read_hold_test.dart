import 'package:fake_async/fake_async.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_read_viewport_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/read_hold/read_hold.dart';

import '../../helpers/open_test_database.dart';
import 'support/fake_window.dart';

/// Stands in for Game mode's full-screen detector: the test says what
/// Windows reports.
class _FakeSampler extends OsQuietSampler {
  @override
  OsQuietState build() => OsQuietState.none;

  // A setter would not read like the system report it stands in for.
  // ignore: use_setters_to_change_properties
  void report(OsQuietState value) => state = value;
}

class _Harness {
  _Harness({bool? shown = true, bool focused = true}) {
    window = FakeDesktopWindow(shown: shown, focused: focused);
    container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        appUiForegroundProvider.overrideWithValue(true),
        // Windows, with the full-screen detector reporting by hand.
        osQuietProbeProvider.overrideWithValue(() => const OsQuietSample()),
        osQuietSamplerProvider.overrideWith(_FakeSampler.new),
        ...window.overrides,
      ],
    );
    container.listen<bool>(
      partyReadAttentionProvider,
      (bool? previous, bool next) => published.add(next),
    );
  }

  late final FakeDesktopWindow window;
  late final ProviderContainer container;
  final List<bool> published = <bool>[];

  bool get reading => container.read(partyReadAttentionProvider);

  void holdWhileUnfocused({required bool enabled}) => container
      .read(partySettingProvider(kHoldReadWhileUnfocused).notifier)
      .set(enabled);

  void autoFullScreen({required bool enabled}) => container
      .read(partySettingProvider(kGameModeAutoFullScreen).notifier)
      .set(enabled);

  /// Game mode's detector reports a full-screen game in front, or none;
  /// [beside] says the game's monitor is wholly beside Party's window.
  void fullScreenGame({required bool inFront, bool beside = false}) =>
      (container.read(osQuietSamplerProvider.notifier) as _FakeSampler).report(
        OsQuietState(fullScreenGame: inFront, gameBesideParty: beside),
      );

  /// Unfocused and settled, then the game reported as given.
  void unfocusedWithGame(FakeAsync async, {required bool beside}) {
    window.focus(focused: false);
    async.elapse(kWindowAttentionPauseHold + kReadHoldRefocusDwell);
    fullScreenGame(inFront: true, beside: beside);
    async.flushMicrotasks();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    SchedulerBinding.instance.resetInternalState();
  });

  test('the setting is device-local, off by default and named party_', () {
    expect(kHoldReadWhileUnfocused.name, 'party_hold_read_visible_unfocused');
    expect(kHoldReadWhileUnfocused.defaultValue, isFalse);
  });

  group('resolveReadAttention', () {
    test('a hidden window never reads, whatever the setting', () {
      for (final bool hold in <bool>[false, true]) {
        expect(
          resolveReadAttention(
            tracksDesktopWindow: true,
            attention: WindowAttention.hidden,
            holdWhileUnfocused: hold,
          ),
          isFalse,
        );
      }
    });

    test('a visible unfocused window reads only with the hold off', () {
      expect(
        resolveReadAttention(
          tracksDesktopWindow: true,
          attention: WindowAttention.visibleUnfocused,
          holdWhileUnfocused: false,
        ),
        isTrue,
      );
      expect(
        resolveReadAttention(
          tracksDesktopWindow: true,
          attention: WindowAttention.visibleUnfocused,
          holdWhileUnfocused: true,
        ),
        isFalse,
      );
    });

    test('without a tracked desktop window (phones) it always reads', () {
      for (final WindowAttention attention in WindowAttention.values) {
        expect(
          resolveReadAttention(
            tracksDesktopWindow: false,
            attention: attention,
            holdWhileUnfocused: true,
            behindFullScreenGame: true,
          ),
          isTrue,
        );
      }
    });

    test('a visible unfocused window behind a full-screen game never reads, '
        'whatever the setting', () {
      for (final bool hold in <bool>[false, true]) {
        expect(
          resolveReadAttention(
            tracksDesktopWindow: true,
            attention: WindowAttention.visibleUnfocused,
            holdWhileUnfocused: hold,
            behindFullScreenGame: true,
          ),
          isFalse,
        );
      }
    });

    test('a focused window reads even with a stale full-screen game', () {
      expect(
        resolveReadAttention(
          tracksDesktopWindow: true,
          attention: WindowAttention.focused,
          holdWhileUnfocused: true,
          behindFullScreenGame: true,
        ),
        isTrue,
      );
    });
  });

  group('partyReadAttentionProvider', () {
    test('hidden gives false with the setting off', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        expect(h.reading, isTrue);
        h.window.show(shown: false);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isFalse);
      });
    });

    test('hidden gives false with the setting on', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()..holdWhileUnfocused(enabled: true);
        addTearDown(h.container.dispose);
        h.window.show(shown: false);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isFalse);
      });
    });

    test('visible and unfocused gives true with the setting off', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        h.window.focus(focused: false);
        async.elapse(const Duration(seconds: 2));
        expect(
          h.container.read(windowAttentionProvider),
          WindowAttention.visibleUnfocused,
        );
        expect(h.reading, isTrue);
        expect(h.published, isEmpty);
      });
    });

    test('visible and unfocused gives false with the setting on', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()..holdWhileUnfocused(enabled: true);
        addTearDown(h.container.dispose);
        h.window.focus(focused: false);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isFalse);
      });
    });

    test('a detected full-screen game holds a visible unfocused window '
        'with the setting off, and the window reads again after the dwell '
        'once the game is gone', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        h.window.focus(focused: false);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isTrue);

        h.fullScreenGame(inFront: true);
        async.flushMicrotasks();
        expect(h.reading, isFalse);

        h.fullScreenGame(inFront: false);
        async.elapse(kReadHoldRefocusDwell - const Duration(milliseconds: 1));
        expect(h.reading, isFalse);
        async.elapse(const Duration(milliseconds: 1));
        expect(h.reading, isTrue);
        expect(h.published, <bool>[false, true]);
      });
    });

    test('a focused window reads while the detector still reports the game '
        '(its grace after the player tabs back)', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        h.window.focus(focused: false);
        async.elapse(kWindowAttentionPauseHold);
        h.fullScreenGame(inFront: true);
        async.flushMicrotasks();
        expect(h.reading, isFalse);

        h.window.focus(focused: true);
        async.elapse(kReadHoldRefocusDwell);
        expect(h.reading, isTrue);
      });
    });

    test('with full-screen detection turned off a game does not hold', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()..autoFullScreen(enabled: false);
        addTearDown(h.container.dispose);
        h.window.focus(focused: false);
        async.elapse(kWindowAttentionPauseHold);
        h.fullScreenGame(inFront: true);
        async.flushMicrotasks();
        expect(h.reading, isTrue);
      });
    });

    group('a game on another monitor beside Party', () {
      test('with the setting off, a window restored beside the game reads '
          'only after the dwell', () {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness(focused: false);
          addTearDown(h.container.dispose);
          h.window.show(shown: false);
          async.elapse(kWindowAttentionPauseHold);
          expect(h.reading, isFalse);
          h.fullScreenGame(inFront: true, beside: true);
          async.flushMicrotasks();
          expect(h.reading, isFalse);

          h.window.show(shown: true);
          async.flushMicrotasks();
          expect(
            h.container.read(windowAttentionProvider),
            WindowAttention.visibleUnfocused,
          );
          async.elapse(kReadHoldRefocusDwell - const Duration(milliseconds: 1));
          expect(h.reading, isFalse);
          async.elapse(const Duration(milliseconds: 1));
          expect(h.reading, isTrue);
        });
      });

      test('with the setting off, a game starting beside a reading window '
          'does not hold', () {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          addTearDown(h.container.dispose);
          h.unfocusedWithGame(async, beside: true);
          expect(h.reading, isTrue);
          expect(h.published, isEmpty);
          expect(
            h.container.read(readHoldBehindFullScreenGameProvider),
            isFalse,
          );
        });
      });

      test('with the setting on, it holds', () {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness()..holdWhileUnfocused(enabled: true);
          addTearDown(h.container.dispose);
          h.unfocusedWithGame(async, beside: true);
          expect(h.reading, isFalse);
        });
      });

      test('a game covering Party holds with the setting off', () {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          addTearDown(h.container.dispose);
          h.unfocusedWithGame(async, beside: false);
          expect(h.reading, isFalse);
          expect(
            h.container.read(readHoldBehindFullScreenGameProvider),
            isTrue,
          );
        });
      });

      test('a game whose placement is unknown holds, as before', () {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          addTearDown(h.container.dispose);
          h.window.focus(focused: false);
          async.elapse(kWindowAttentionPauseHold);
          h.fullScreenGame(inFront: true);
          async.flushMicrotasks();
          expect(h.reading, isFalse);
        });
      });

      test('beside flipping to covering mid-read drops at once', () {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          addTearDown(h.container.dispose);
          h.unfocusedWithGame(async, beside: true);
          expect(h.reading, isTrue);

          h.fullScreenGame(inFront: true);
          async.flushMicrotasks();
          expect(h.reading, isFalse);
          expect(h.published, <bool>[false]);
        });
      });

      test('covering flipping to beside rises only after the dwell', () {
        fakeAsync((FakeAsync async) {
          final _Harness h = _Harness();
          addTearDown(h.container.dispose);
          h.unfocusedWithGame(async, beside: false);
          expect(h.reading, isFalse);

          h.fullScreenGame(inFront: true, beside: true);
          async.elapse(kReadHoldRefocusDwell - const Duration(milliseconds: 1));
          expect(h.reading, isFalse);
          async.elapse(const Duration(milliseconds: 1));
          expect(h.reading, isTrue);
          expect(h.published, <bool>[false, true]);
        });
      });

      for (final bool beside in <bool>[false, true]) {
        test('a focused window reads (beside: $beside)', () {
          fakeAsync((FakeAsync async) {
            final _Harness h = _Harness()..holdWhileUnfocused(enabled: true);
            addTearDown(h.container.dispose);
            h.fullScreenGame(inFront: true, beside: beside);
            async.elapse(kReadHoldRefocusDwell);
            expect(h.reading, isTrue);
          });
        });

        test('with full-screen detection off, placement changes nothing '
            '(beside: $beside)', () {
          fakeAsync((FakeAsync async) {
            final _Harness h = _Harness()..autoFullScreen(enabled: false);
            addTearDown(h.container.dispose);
            h.unfocusedWithGame(async, beside: beside);
            expect(h.reading, isTrue);
            expect(
              h.container.read(readHoldBehindFullScreenGameProvider),
              isFalse,
            );
          });
        });
      }
    });

    test('turning the setting on while unfocused holds at once', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        h.window.focus(focused: false);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isTrue);
        h.holdWhileUnfocused(enabled: true);
        async.flushMicrotasks();
        expect(h.reading, isFalse);
      });
    });

    test('on refocus from hidden: false at 499 ms, true at 500 ms', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        h.window.show(shown: false);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isFalse);

        h.window.show(shown: true);
        async.flushMicrotasks();
        expect(
          h.container.read(windowAttentionProvider),
          WindowAttention.focused,
        );
        async.elapse(kReadHoldRefocusDwell - const Duration(milliseconds: 1));
        expect(h.reading, isFalse);
        async.elapse(const Duration(milliseconds: 1));
        expect(h.reading, isTrue);
        expect(h.published, <bool>[false, true]);
      });
    });

    test('an Alt-Tab pass-through shorter than the dwell never reads', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()..holdWhileUnfocused(enabled: true);
        addTearDown(h.container.dispose);
        h.window.focus(focused: false);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isFalse);

        h.window.focus(focused: true);
        async.elapse(const Duration(milliseconds: 200));
        h.window.focus(focused: false);
        async.elapse(const Duration(seconds: 2));
        expect(h.reading, isFalse);
        expect(h.published, <bool>[false]);
      });
    });

    test('a drop waits for the window attention hold: 200 ms after '
        'minimising the window still reads (accepted window)', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        addTearDown(h.container.dispose);
        h.window.show(shown: false);
        async.elapse(const Duration(milliseconds: 200));
        expect(h.reading, isTrue);
        async.elapse(kWindowAttentionPauseHold);
        expect(h.reading, isFalse);
      });
    });

    test('without a tracked window (phones) it is always true', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(shown: null)
          ..holdWhileUnfocused(enabled: true);
        addTearDown(h.container.dispose);

        async.elapse(const Duration(seconds: 2));
        expect(h.reading, isTrue);
        expect(h.published, isEmpty);
      });
    });
  });

  test('the chat read viewport cannot auto-ack while the window is hidden', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      addTearDown(h.container.dispose);
      h.container.read(chatReadViewportProvider.notifier)
        ..setActiveChannel('channel-1')
        ..setViewportActive(channelId: 'channel-1', isActive: true);
      async.flushMicrotasks();
      expect(h.container.read(chatReadViewportProvider).canAutoAck, isTrue);

      h.window.show(shown: false);
      async.elapse(kWindowAttentionPauseHold);
      expect(h.container.read(chatReadViewportProvider).foreground, isFalse);
      expect(h.container.read(chatReadViewportProvider).canAutoAck, isFalse);

      h.window.show(shown: true);
      async.elapse(kReadHoldRefocusDwell);
      expect(h.container.read(chatReadViewportProvider).canAutoAck, isTrue);
    });
  });

  test('the chat read viewport cannot auto-ack behind a detected '
      'full-screen game', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      addTearDown(h.container.dispose);
      h.container.read(chatReadViewportProvider.notifier)
        ..setActiveChannel('channel-1')
        ..setViewportActive(channelId: 'channel-1', isActive: true);
      h.window.focus(focused: false);
      async.elapse(kWindowAttentionPauseHold);
      expect(h.container.read(chatReadViewportProvider).canAutoAck, isTrue);

      h.fullScreenGame(inFront: true);
      async.flushMicrotasks();
      expect(h.container.read(chatReadViewportProvider).foreground, isFalse);
      expect(h.container.read(chatReadViewportProvider).canAutoAck, isFalse);
    });
  });
}
