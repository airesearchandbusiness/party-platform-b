import 'package:flutter/widgets.dart';

/// Whether Party's window is minimised, in the tray or otherwise out of view.
/// Flutter then draws no frames, for hours if need be, so work that waits for
/// the next frame has to run at once instead.
bool get partyWindowHidden => switch (WidgetsBinding.instance.lifecycleState) {
  AppLifecycleState.hidden ||
  AppLifecycleState.paused ||
  AppLifecycleState.detached => true,
  AppLifecycleState.resumed || AppLifecycleState.inactive || null => false,
};
