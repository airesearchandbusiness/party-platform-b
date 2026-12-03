import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:fluxer_app/features/ui/animation/animation_controller_visibility_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';

typedef _AmbientRequest = ({
  bool isVisible,
  bool animationsEnabled,
  double restingValue,
});

/// Keeps repeating ambient loops (spinners, pulsing status dots, shimmers) in
/// step with the app lifecycle, so they stop drawing while Party is not the
/// focused window and start again by themselves when it is.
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
  Timer? _ambientHold;
  bool _ambientForeground = true;

  /// Whether ambient loops may run now, after the pause hold.
  @protected
  bool get ambientAnimationsForeground => _ambientForeground;

  @override
  void initState() {
    super.initState();
    _ambientForeground = lifecycleAllowsAmbientAnimation(
      SchedulerBinding.instance.lifecycleState,
    );
    WidgetsBinding.instance.addObserver(_ambientObserver);
  }

  @override
  void dispose() {
    _ambientHold?.cancel();
    _ambientHold = null;
    WidgetsBinding.instance.removeObserver(_ambientObserver);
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

  void _onAmbientLifecycleChanged(AppLifecycleState state) {
    if (!mounted) {
      return;
    }
    if (lifecycleAllowsAmbientAnimation(state)) {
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
