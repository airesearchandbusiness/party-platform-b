import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/ui/animation/animation_controller_visibility_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';

typedef _AmbientRequest = ({
  bool isVisible,
  bool animationsEnabled,
  double restingValue,
});

/// Where [AmbientAnimationLifecycle] reads desktop window focus: a
/// `listenable` that notifies on change and a `focused` reader that returns
/// null when there is no desktop window to track.
typedef AmbientWindowFocusSource = ({
  Listenable listenable,
  bool? Function() focused,
});

final AmbientWindowFocusSource _desktopWindowFocusSource = (
  listenable: desktopMainWindow,
  focused: () => isFluxerDesktopOs && desktopMainWindow.isAttached
      ? isDesktopMainWindowFocused()
      : null,
);

/// Replaces the desktop window focus source in tests. Set it before the
/// widgets using [AmbientAnimationLifecycle] mount, and reset it to null.
@visibleForTesting
AmbientWindowFocusSource? debugAmbientWindowFocusSource;

/// Keeps repeating ambient loops (spinners, pulsing status dots, shimmers) in
/// step with window focus, so they stop drawing while Party is not the
/// focused window and start again by themselves when it is. Focus is the app
/// lifecycle (`resumed`) and, on desktop, the main window's own focus report
/// (see [resolveAmbientAnimationForeground]).
///
/// This does not follow the "Pause GIFs and animated images" setting: like
/// upstream, ambient loops never run outside `resumed`, and the setting only
/// covers animated content.
///
/// Use [syncAmbientAnimation] where the widget called
/// `controller.syncWithVisibility(...)`. The mixin remembers each request and
/// re-applies it on every lifecycle change, without a rebuild. A loop pauses
/// [kWindowAttentionPauseHold] after focus leaves (a quick Alt-Tab does not
/// touch it) and parks on its resting value, so an indicator stays fully
/// visible instead of freezing mid-fade. It resumes as soon as focus returns.
///
/// Only for ambient loops. Voice speaking indicators and transitions must not
/// use it: they have to keep running whatever the focus.
mixin AmbientAnimationLifecycle<T extends StatefulWidget> on State<T> {
  final Map<AnimationController, _AmbientRequest> _ambientRequests =
      <AnimationController, _AmbientRequest>{};
  late final _AmbientLifecycleObserver _ambientObserver =
      _AmbientLifecycleObserver(_onAmbientLifecycleChanged);
  late final AmbientWindowFocusSource _ambientFocusSource =
      debugAmbientWindowFocusSource ?? _desktopWindowFocusSource;
  Timer? _ambientHold;
  bool _ambientForeground = true;

  /// Whether ambient loops may run now, after the pause hold.
  @protected
  bool get ambientAnimationsForeground => _ambientForeground;

  @override
  void initState() {
    super.initState();
    _ambientForeground = _readAmbientForeground();
    WidgetsBinding.instance.addObserver(_ambientObserver);
    _ambientFocusSource.listenable.addListener(_onAmbientFocusChanged);
  }

  bool _readAmbientForeground({AppLifecycleState? lifecycle}) {
    return resolveAmbientAnimationForeground(
      lifecycle: lifecycle ?? SchedulerBinding.instance.lifecycleState,
      desktopWindowFocused: _ambientFocusSource.focused(),
    );
  }

  @override
  void dispose() {
    _ambientHold?.cancel();
    _ambientHold = null;
    WidgetsBinding.instance.removeObserver(_ambientObserver);
    _ambientFocusSource.listenable.removeListener(_onAmbientFocusChanged);
    _ambientRequests.clear();
    super.dispose();
  }

  /// Runs [controller] in a loop while [isVisible], [animationsEnabled] and
  /// the app is focused; otherwise stops it. When it stops for focus, it
  /// rests at [restingValue].
  @protected
  void syncAmbientAnimation(
    AnimationController controller, {
    required bool isVisible,
    bool animationsEnabled = true,
    double restingValue = 0,
  }) {
    final _AmbientRequest request = (
      isVisible: isVisible,
      animationsEnabled: animationsEnabled,
      restingValue: restingValue,
    );
    _ambientRequests[controller] = request;
    _applyAmbient(controller, request);
  }

  void _applyAmbient(AnimationController controller, _AmbientRequest request) {
    controller.syncWithVisibility(
      isVisible: request.isVisible,
      animationsEnabled: request.animationsEnabled,
      isForeground: _ambientForeground,
      restingValue: request.restingValue,
    );
  }

  void _onAmbientLifecycleChanged(AppLifecycleState state) =>
      _reevaluateAmbient(lifecycle: state);

  void _onAmbientFocusChanged() => _reevaluateAmbient();

  void _reevaluateAmbient({AppLifecycleState? lifecycle}) {
    if (!mounted) {
      return;
    }
    if (_readAmbientForeground(lifecycle: lifecycle)) {
      _ambientHold?.cancel();
      _ambientHold = null;
      _setAmbientForeground(foreground: true);
      return;
    }
    if (!_ambientForeground) {
      return;
    }
    _ambientHold ??= Timer(kWindowAttentionPauseHold, () {
      _ambientHold = null;
      if (mounted) {
        _setAmbientForeground(foreground: false);
      }
    });
  }

  void _setAmbientForeground({required bool foreground}) {
    if (_ambientForeground == foreground) {
      return;
    }
    _ambientForeground = foreground;
    for (final MapEntry<AnimationController, _AmbientRequest> entry
        in _ambientRequests.entries.toList()) {
      _applyAmbient(entry.key, entry.value);
    }
  }
}

class _AmbientLifecycleObserver with WidgetsBindingObserver {
  _AmbientLifecycleObserver(this._onChanged);

  final void Function(AppLifecycleState state) _onChanged;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => _onChanged(state);
}
