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
import 'package:fluxer_app/party/win32/party_main_window.dart';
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
  final (List<DesktopDisplay> displays, DesktopDisplay? primary) = await (
    desktopDisplays(),
    primaryDesktopDisplay(),
  ).wait;
  _usesNativeTitleBar = behavior.useNativeTitleBar;
  final DesktopWindowState? saved = behavior.rememberWindowState
      ? readDesktopWindowState(localSettings)
      : null;

  final WindowsWindowPlacement? placement = Platform.isWindows
      ? windowsWindowPlacement(
          savedBounds: saved?.bounds,
          savedRatio: saved?.devicePixelRatio,
          defaultSize: _kDefaultSize,
          displays: displays,
          primary: primary,
        )
      : null;
  final Rect? savedArea = saved == null || Platform.isWindows
      ? null
      : workAreaShowingTitlebar(saved.bounds, [
          for (final DesktopDisplay display in displays) display.workArea,
        ]);
  final Size size =
      placement?.logicalBounds.size ??
      fitToWorkArea(
        saved?.bounds.size ?? _kDefaultSize,
        savedArea ?? primary?.workArea,
      );

  await windowManager.waitUntilReadyToShow(
    WindowOptions(
      size: size,
      minimumSize: kDesktopWindowMinimumSize,
      center: placement == null && savedArea == null,
      titleBarStyle: _titleBarStyle(),
      windowButtonVisibility: Platform.isMacOS ? true : null,
    ),
  );
  // Party: the minimum size follows a zoom read before the window existed.
  await partyApplyRecordedWindowMinimum();
  if (placement != null) {
    final Rect target = placement.physicalBounds;
    if (!movePartyMainWindow(target)) {
      // The plugin multiplies by the ratio of this moment.
      await windowManager.setPosition(
        target.topLeft / windowManager.getDevicePixelRatio(),
      );
    }
  } else if (saved != null && savedArea != null) {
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
  final double ratio = windowManager.getDevicePixelRatio();
  windowManager.addListener(
    DesktopWindowStateTracker(
      // After a move to another monitor the ratio may still be the old one.
      placement?.logicalBounds ?? await windowManager.getBounds(),
      localSettings,
      devicePixelRatio: placement?.scale ?? ratio,
    ),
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
