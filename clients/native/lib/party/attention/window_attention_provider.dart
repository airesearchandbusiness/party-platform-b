import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_focus_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';

final NotifierProvider<DesktopWindowShown, bool?> desktopWindowShownProvider =
    NotifierProvider<DesktopWindowShown, bool?>(DesktopWindowShown.new);

/// Whether the desktop main window is visible and not minimised.
///
/// Null when there is no desktop window to track: on Android and iOS, and on
/// a desktop where the window manager never attached.
class DesktopWindowShown extends Notifier<bool?> {
  @override
  bool? build() {
    if (!isFluxerDesktopOs) {
      return null;
    }
    desktopMainWindow.addListener(_sync);
    ref.onDispose(() => desktopMainWindow.removeListener(_sync));
    return _read();
  }

  bool? _read() =>
      desktopMainWindow.isAttached ? isDesktopMainWindowShown() : null;

  void _sync() {
    if (!ref.mounted) {
      return;
    }
    state = _read();
  }
}

/// [WindowAttention] as the platform reports it, without the pause hold.
final Provider<WindowAttention> rawWindowAttentionProvider =
    Provider<WindowAttention>((Ref ref) {
      final bool? shown = ref.watch(desktopWindowShownProvider);
      final bool tracked = shown != null;
      // AppUiForeground reads false until the platform reports a lifecycle
      // state. Nothing is hidden yet at that point, so do not pause on it.
      final bool appForeground =
          ref.watch(appUiForegroundProvider) ||
          SchedulerBinding.instance.lifecycleState == null;
      return resolveWindowAttention(
        appForeground: appForeground,
        tracksDesktopWindow: tracked,
        desktopWindowShown: shown ?? false,
        desktopWindowFocused:
            tracked && ref.watch(desktopWindowFocusedProvider),
      );
    });

final NotifierProvider<WindowAttentionNotifier, WindowAttention>
windowAttentionProvider =
    NotifierProvider<WindowAttentionNotifier, WindowAttention>(
      WindowAttentionNotifier.new,
    );

/// [WindowAttention] for consumers: a drop waits [kWindowAttentionPauseHold]
/// and is cancelled if attention comes back first; a rise applies at once.
class WindowAttentionNotifier extends Notifier<WindowAttention> {
  Timer? _hold;
  WindowAttention _pending = WindowAttention.focused;

  @override
  WindowAttention build() {
    ref.onDispose(_cancelHold);
    final ProviderSubscription<WindowAttention> raw = ref.listen(
      rawWindowAttentionProvider,
      (WindowAttention? previous, WindowAttention next) => _onRaw(next),
    );
    return raw.read();
  }

  void _onRaw(WindowAttention next) {
    if (next.index >= state.index) {
      _cancelHold();
      state = next;
      return;
    }
    _pending = next;
    _hold ??= Timer(kWindowAttentionPauseHold, () {
      _hold = null;
      if (ref.mounted) {
        state = _pending;
      }
    });
  }

  void _cancelHold() {
    _hold?.cancel();
    _hold = null;
  }
}

/// Whether animated content may play now: the user setting applied to
/// [windowAttentionProvider].
final Provider<bool> contentAnimationActiveProvider = Provider<bool>((Ref ref) {
  return resolveContentAnimationActive(
    attention: ref.watch(windowAttentionProvider),
    pauseWhenUnfocused: ref.watch(pauseAnimationsWhenUnfocusedProvider),
  );
});
