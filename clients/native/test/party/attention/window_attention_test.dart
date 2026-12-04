import 'dart:ui' show AppLifecycleState;

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';

void main() {
  group('resolveWindowAttention', () {
    // (appForeground, tracks, shown, focused) -> expected
    const List<(bool, bool, bool, bool, WindowAttention)> table =
        <(bool, bool, bool, bool, WindowAttention)>[
          // Not in the foreground wins over everything.
          (false, false, false, false, WindowAttention.hidden),
          (false, false, true, true, WindowAttention.hidden),
          (false, true, true, true, WindowAttention.hidden),
          (false, true, true, false, WindowAttention.hidden),
          (false, true, false, false, WindowAttention.hidden),
          // No desktop window to track (Android, iOS): foreground is focus.
          (true, false, false, false, WindowAttention.focused),
          (true, false, true, false, WindowAttention.focused),
          (true, false, false, true, WindowAttention.focused),
          (true, false, true, true, WindowAttention.focused),
          // Desktop: minimised or hidden to the tray.
          (true, true, false, false, WindowAttention.hidden),
          (true, true, false, true, WindowAttention.hidden),
          // Desktop: on screen behind another window.
          (true, true, true, false, WindowAttention.visibleUnfocused),
          // Desktop: the focused window.
          (true, true, true, true, WindowAttention.focused),
        ];
    for (final (bool fg, bool tracks, bool shown, bool focused, expected)
        in table) {
      test('foreground=$fg tracks=$tracks shown=$shown focused=$focused '
          '-> ${expected.name}', () {
        expect(
          resolveWindowAttention(
            appForeground: fg,
            tracksDesktopWindow: tracks,
            desktopWindowShown: shown,
            desktopWindowFocused: focused,
          ),
          expected,
        );
      });
    }

    test('states are ordered from least to most attention', () {
      expect(
        WindowAttention.hidden.index,
        lessThan(WindowAttention.visibleUnfocused.index),
      );
      expect(
        WindowAttention.visibleUnfocused.index,
        lessThan(WindowAttention.focused.index),
      );
    });
  });

  group('resolveContentAnimationActive', () {
    for (final WindowAttention attention in WindowAttention.values) {
      test('${attention.name} with the setting on', () {
        expect(
          resolveContentAnimationActive(
            attention: attention,
            pauseWhenUnfocused: true,
          ),
          attention == WindowAttention.focused,
        );
      });
      test('${attention.name} with the setting off always plays', () {
        expect(
          resolveContentAnimationActive(
            attention: attention,
            pauseWhenUnfocused: false,
          ),
          isTrue,
        );
      });
    }
  });

  test('lifecycleAllowsAmbientAnimation only allows resumed or unknown', () {
    expect(lifecycleAllowsAmbientAnimation(null), isTrue);
    expect(lifecycleAllowsAmbientAnimation(AppLifecycleState.resumed), isTrue);
    for (final AppLifecycleState state in <AppLifecycleState>[
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.detached,
    ]) {
      expect(lifecycleAllowsAmbientAnimation(state), isFalse, reason: '$state');
    }
  });

  test('resolveAmbientAnimationForeground needs resumed and, when tracked, '
      'desktop window focus', () {
    for (final AppLifecycleState? lifecycle in <AppLifecycleState?>[
      null,
      ...AppLifecycleState.values,
    ]) {
      final bool lifecycleOk = lifecycleAllowsAmbientAnimation(lifecycle);
      for (final bool? focused in <bool?>[null, true, false]) {
        expect(
          resolveAmbientAnimationForeground(
            lifecycle: lifecycle,
            desktopWindowFocused: focused,
          ),
          lifecycleOk && (focused ?? true),
          reason: '$lifecycle, focused: $focused',
        );
      }
    }
    // The case the lifecycle alone misses: resumed while the window manager
    // reports the window lost focus.
    expect(
      resolveAmbientAnimationForeground(
        lifecycle: AppLifecycleState.resumed,
        desktopWindowFocused: false,
      ),
      isFalse,
    );
  });

  test('the pause hold is about 300 ms', () {
    expect(kWindowAttentionPauseHold, const Duration(milliseconds: 300));
  });
}
