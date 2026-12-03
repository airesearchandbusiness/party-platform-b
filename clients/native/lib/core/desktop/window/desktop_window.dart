import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/desktop/autostart/desktop_autostart.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_placement.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_state.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';
import 'package:fluxer_app/party/launch/launch_presentation.dart';
import 'package:fluxer_app/party/launch/window_ops.dart';
import 'package:fluxer_app/party/narrow_shell/party_window_size.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';
import 'package:window_manager/window_manager.dart';

const Size _kDefaultSize = Size(1280, 800);

bool _usesNativeTitleBar = false;

bool get desktopUsesNativeTitleBar =>
    (Platform.isWindows || Platform.isLinux) && _usesNativeTitleBar;

TitleBarStyle? _titleBarStyle() {
  if (Platform.isMacOS || (Platform.isWindows && !_usesNativeTitleBar)) {
    return TitleBarStyle.hidden;
  }
  return null;
}

Future<void> configureDesktopWindow(
  List<String> args, {
  required LocalSettingsStore localSettings,
}) async {
  await windowManager.ensureInitialized();

  await DesktopAutostart.resolveLaunch(args);
  final DesktopBehaviorPreferencesState behavior =
      readDesktopBehaviorPreferences(localSettings);
  final (List<Rect> workAreas, Rect? primary) = await (
    displayWorkAreas(),
    primaryWorkArea(),
  ).wait;
  _usesNativeTitleBar = behavior.useNativeTitleBar;
  final DesktopWindowState? saved = behavior.rememberWindowState
      ? readDesktopWindowState(localSettings)
      : null;

  final Rect? savedArea = saved == null
      ? null
      : workAreaShowingTitlebar(saved.bounds, workAreas);
  final Size size = fitToWorkArea(
    saved?.bounds.size ?? _kDefaultSize,
    savedArea ?? primary,
  );

  await windowManager.waitUntilReadyToShow(
    WindowOptions(
      size: size,
      minimumSize: kDesktopWindowMinimumSize,
      center: savedArea == null,
      titleBarStyle: _titleBarStyle(),
      windowButtonVisibility: Platform.isMacOS ? true : null,
    ),
  );
  // Party: the minimum size follows a zoom read before the window existed.
  await partyApplyRecordedWindowMinimum();
  if (saved != null && savedArea != null) {
    await windowManager.setPosition(
      clampIntoWorkArea(saved.bounds.topLeft, size, savedArea),
    );
  }
  if (!Platform.isMacOS) {
    await windowManager.setPreventClose(true);
  }
  await applyStoredPartyAlwaysOnTop(localSettings);

  await desktopMainWindow.attach();
  unawaited(macPermissions.attach());
  windowManager.addListener(
    DesktopWindowStateTracker(await windowManager.getBounds(), localSettings),
  );

  final bool maximized = saved?.maximized ?? false;
  // Party: a launch at login never takes focus from a game.
  final LaunchPresentation presentation = desktopLaunchPresentation(
    launchedAtLogin: DesktopAutostart.launchedAtLogin,
    startMinimized: behavior.startMinimized,
    maximized: maximized,
  );
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(
      presentDesktopLaunch(
        presentation: presentation,
        savedMaximized: maximized,
        ops: const DesktopPartyWindowOps(),
      ),
    );
  });
}
