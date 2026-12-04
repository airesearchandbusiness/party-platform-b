import 'package:flutter/scheduler.dart';
import 'package:fluxer_app/material_ui.dart';

extension VisibilityAwareAnimationController on AnimationController {
  /// [isForeground] defaults to a snapshot of the app lifecycle. When the loop
  /// stops only because the app is not in the foreground and [restingValue] is
  /// given, the controller parks there instead of freezing mid-cycle.
  /// Otherwise it stops where it is.
  void syncWithVisibility({
    required bool isVisible,
    bool animationsEnabled = true,
    bool? isForeground,
    double? restingValue,
  }) {
    final AppLifecycleState? lifecycleState =
        SchedulerBinding.instance.lifecycleState;
    final bool foreground =
        isForeground ??
        (lifecycleState == null || lifecycleState == AppLifecycleState.resumed);
    final bool shouldAnimate = isVisible && foreground && animationsEnabled;
    if (shouldAnimate && !isAnimating) {
      repeat();
    } else if (isVisible &&
        animationsEnabled &&
        !foreground &&
        restingValue != null) {
      if (isAnimating || value != restingValue) {
        value = restingValue;
      }
    } else if (!shouldAnimate && isAnimating) {
      stop();
    }
  }
}
