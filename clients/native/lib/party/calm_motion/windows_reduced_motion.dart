import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/ambient_animation_lifecycle.dart';
import 'package:fluxer_app/party/calm_motion/calm_motion.dart';

/// Reads whether Windows "Animation effects" is on. Null when there is no
/// reading.
typedef WindowsClientAreaAnimationProbe = bool? Function();

/// `SystemParametersInfoW` action that reads the client-area animation
/// switch (Settings > Accessibility > Visual effects > Animation effects).
const int kSpiGetClientAreaAnimation = 0x1042;

/// `SystemParametersInfoW(action, uiParam, pvParam, fWinIni)`, opened on
/// first use only (top-level finals are lazy), and only on Windows.
final int Function(int, int, Pointer<Int32>, int) _systemParametersInfo =
    DynamicLibrary.open('user32.dll').lookupFunction<
      Int32 Function(Uint32, Uint32, Pointer<Int32>, Uint32),
      int Function(int, int, Pointer<Int32>, int)
    >('SystemParametersInfoW');

/// The real probe: one `SystemParametersInfoW` call. Null off Windows, when
/// the call fails and on any exception.
bool? readWindowsClientAreaAnimation() {
  if (!Platform.isWindows) {
    return null;
  }
  try {
    final Pointer<Int32> value = calloc<Int32>();
    try {
      final int ok = _systemParametersInfo(
        kSpiGetClientAreaAnimation,
        0,
        value,
        0,
      );
      if (ok == 0) {
        return null;
      }
      return value.value != 0;
    } finally {
      calloc.free(value);
    }
  } on Object catch (error, stackTrace) {
    talker.warning(
      '[CalmMotion] reading Windows animation effects failed',
      error,
      stackTrace,
    );
    return null;
  }
}

/// The Windows "Animation effects" probe; null off Windows, so nothing
/// below it runs there. Tests override it.
final Provider<WindowsClientAreaAnimationProbe?>
partyWindowsAnimationProbeProvider = Provider<WindowsClientAreaAnimationProbe?>(
  (Ref ref) => Platform.isWindows ? readWindowsClientAreaAnimation : null,
  name: 'partyWindowsAnimationProbe',
);

/// Where the Windows reading learns that Party's window got focus again.
/// Tests override it.
final Provider<AmbientWindowFocusSource> partyCalmMotionFocusSourceProvider =
    Provider<AmbientWindowFocusSource>(
      (Ref ref) => (
        listenable: desktopMainWindow,
        focused: () => isFluxerDesktopOs && desktopMainWindow.isAttached
            ? isDesktopMainWindowFocused()
            : null,
      ),
      name: 'partyCalmMotionFocusSource',
    );

/// Whether Windows "Animation effects" is off, read when Party starts, when
/// the app resumes and when its window gets focus again. The Flutter
/// Windows engine does not report this switch, so without this "Sync
/// reduced motion with system" never turns reduced motion on there.
///
/// False off Windows, with nothing attached. No timer, no polling: a change
/// in Windows Settings applies the next time Party is focused.
final NotifierProvider<PartyWindowsReducedMotion, bool>
partyWindowsReducedMotionProvider =
    NotifierProvider<PartyWindowsReducedMotion, bool>(
      PartyWindowsReducedMotion.new,
      name: 'partyWindowsReducedMotion',
    );

class PartyWindowsReducedMotion extends Notifier<bool> {
  WindowsClientAreaAnimationProbe? _probe;
  bool _warned = false;
  bool? _lastFocused;

  @override
  bool build() {
    final WindowsClientAreaAnimationProbe? probe = ref.watch(
      partyWindowsAnimationProbeProvider,
    );
    _probe = probe;
    if (probe == null) {
      return false;
    }
    final AmbientWindowFocusSource focus = ref.watch(
      partyCalmMotionFocusSourceProvider,
    );
    _lastFocused = focus.focused();
    void onFocusChanged() {
      final bool? focused = focus.focused();
      final bool gained = (focused ?? false) && _lastFocused != true;
      _lastFocused = focused;
      if (gained) {
        _reread();
      }
    }

    final AppLifecycleListener lifecycle = AppLifecycleListener(
      onResume: _reread,
    );
    focus.listenable.addListener(onFocusChanged);
    ref.onDispose(() {
      lifecycle.dispose();
      focus.listenable.removeListener(onFocusChanged);
    });
    return _read();
  }

  bool _read() {
    final WindowsClientAreaAnimationProbe? probe = _probe;
    if (probe == null) {
      return false;
    }
    try {
      return windowsReducedMotionFromProbe(probe()) ?? false;
    } on Object catch (error, stackTrace) {
      if (!_warned) {
        _warned = true;
        talker.warning(
          '[CalmMotion] Windows animation effects probe failed',
          error,
          stackTrace,
        );
      }
      return false;
    }
  }

  void _reread() {
    final bool next = _read();
    if (next != state) {
      state = next;
    }
  }
}
