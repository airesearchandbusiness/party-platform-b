import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_actions.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_icon.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_menu.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_state.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_binding.dart';
import 'package:tray_manager/tray_manager.dart';
import 'package:window_manager/window_manager.dart';

/// Resolves the tray icon file; [resolveDesktopTrayIcon] outside tests.
typedef DesktopTrayIconResolver =
    Future<String> Function(
      DesktopBehaviorPreferencesState preferences, {
      DesktopVoiceGlyph voiceGlyph,
    });

class DesktopTray with TrayListener, WindowListener {
  DesktopTray._(this._container, [this._resolveIcon = resolveDesktopTrayIcon]) {
    _actions = DesktopTrayActions(
      _container,
      showWindow: _showWindow,
      quit: _quit,
    );
  }

  static DesktopTray? _instance;

  final ProviderContainer _container;
  final DesktopTrayIconResolver _resolveIcon;
  late final DesktopTrayActions _actions;
  bool _trayVisible = false;
  bool _quitting = false;
  _TrayIconStyle? _iconStyle;
  String? _visibilityLabelShown;
  String? _tooltipShown;

  static Future<void> start(ProviderContainer container) async {
    if (_instance != null) {
      return;
    }
    final DesktopTray tray = DesktopTray._(container);
    _instance = tray;
    await tray._start();
  }

  /// Starts a tray outside the app's single instance, with [resolveIcon] in
  /// place of the icon renderer. Stop it with [debugStop].
  @visibleForTesting
  factory DesktopTray.debugStart(
    ProviderContainer container, {
    required DesktopTrayIconResolver resolveIcon,
  }) {
    final DesktopTray tray = DesktopTray._(container, resolveIcon);
    unawaited(tray._start());
    return tray;
  }

  /// Removes the listeners [DesktopTray.debugStart] added.
  @visibleForTesting
  void debugStop() {
    windowManager.removeListener(this);
    trayManager.removeListener(this);
    desktopMainWindow.removeListener(_syncVisibilityLabel);
  }

  static void quit() {
    final DesktopTray? tray = _instance;
    if (tray == null) {
      unawaited(quitDesktopApp());
      return;
    }
    tray._quit();
  }

  DesktopBehaviorPreferencesState get _preferences =>
      _container.read(desktopBehaviorPreferencesProvider);

  DesktopTrayMenuState get _menuState =>
      _container.read(desktopTrayMenuStateProvider);

  DesktopVoiceIndicatorState get _voiceIndicator =>
      _container.read(desktopVoiceIndicatorProvider);

  Future<void> _start() async {
    windowManager.addListener(this);
    trayManager.addListener(this);
    desktopMainWindow.addListener(_syncVisibilityLabel);
    WidgetsBinding.instance.addPostFrameCallback((_) => _attach());
  }

  void _attach() {
    _container
      ..listen<DesktopBehaviorPreferencesState>(
        desktopBehaviorPreferencesProvider,
        (_, next) => _applyPreferences(next),
      )
      ..listen<DesktopTrayMenuState>(
        desktopTrayMenuStateProvider,
        (_, next) => _rebuildMenu(next),
      )
      ..listen<DesktopVoiceIndicatorState>(
        desktopVoiceIndicatorProvider,
        _applyVoiceIndicator,
      );
    _applyPreferences(_preferences);
  }

  // Party: voice state and Game mode on the tray (tooltip, menu check and
  // icon mark), without bringing the window forward.
  void _applyVoiceIndicator(
    DesktopVoiceIndicatorState? previous,
    DesktopVoiceIndicatorState next,
  ) {
    if (previous?.gameMode != next.gameMode) {
      _rebuildMenu(_menuState);
    } else if (_trayVisible) {
      _applyTooltip(next.tooltip);
    }
    if (_trayVisible && previous?.glyph != next.glyph) {
      unawaited(_refreshIcon());
    }
  }

  void _applyTooltip(String tooltip) {
    // defaultTargetPlatform rather than Platform, so tests can reach it.
    if (defaultTargetPlatform == TargetPlatform.linux ||
        tooltip == _tooltipShown) {
      return;
    }
    _tooltipShown = tooltip;
    unawaited(_guard('update tooltip', () => trayManager.setToolTip(tooltip)));
  }

  void _applyPreferences(DesktopBehaviorPreferencesState preferences) {
    if (!preferences.showTrayIcon) {
      _disposeTray();
    } else if (!_trayVisible) {
      unawaited(_createTray());
    } else {
      unawaited(_refreshIcon());
    }
  }

  _TrayIconStyle _currentIconStyle() => (
    colored: _preferences.coloredTrayIcon,
    tone: _preferences.monochromeTrayIconTone,
    glyph: _voiceIndicator.glyph,
  );

  Future<void> _refreshIcon() async {
    final _TrayIconStyle style = _currentIconStyle();
    if (!_trayVisible || style == _iconStyle) {
      return;
    }
    _iconStyle = style;
    final String iconPath = await _resolveIcon(
      _preferences,
      voiceGlyph: style.glyph,
    );
    if (!_trayVisible || style != _iconStyle) {
      return;
    }
    await _guard(
      'update icon',
      () => trayManager.setIcon(iconPath, isTemplate: Platform.isMacOS),
    );
  }

  Future<void> _createTray() async {
    _trayVisible = true;
    try {
      final _TrayIconStyle style = _currentIconStyle();
      _iconStyle = style;
      final String iconPath = await _resolveIcon(
        _preferences,
        voiceGlyph: style.glyph,
      );
      await trayManager.setIcon(iconPath, isTemplate: Platform.isMacOS);
    } on Object catch (error, stackTrace) {
      _trayVisible = false;
      talker.error(
        '[DesktopTray] Unable to create tray icon',
        error,
        stackTrace,
      );
      return;
    }
    _rebuildMenu(_menuState);
  }

  void _disposeTray() {
    // Party: with no icon to remove, a window that waits minimised at login
    // stays there instead of coming up over a game.
    if (!_trayVisible) {
      return;
    }
    _trayVisible = false;
    _iconStyle = null;
    _visibilityLabelShown = null;
    _tooltipShown = null;
    unawaited(_guard('destroy', trayManager.destroy));
    if (!_quitting && !isDesktopMainWindowShown()) {
      _showWindow();
    }
  }

  void _rebuildMenu(DesktopTrayMenuState state) {
    if (!_trayVisible) {
      return;
    }
    final String visibilityLabel = _visibilityLabel(state);
    _visibilityLabelShown = visibilityLabel;
    final DesktopVoiceIndicatorState voice = _voiceIndicator;
    final Menu menu = buildDesktopTrayMenu(
      state: state,
      visibilityLabel: visibilityLabel,
      onToggleWindow: _toggleWindow,
      actions: _actions,
      gameModeOn: voice.gameMode,
    );
    _applyTooltip(voice.tooltip);
    unawaited(_guard('update menu', () => trayManager.setContextMenu(menu)));
  }

  Future<void> _guard(String action, Future<void> Function() run) async {
    try {
      await run();
    } on Object catch (error, stackTrace) {
      talker.warning('[DesktopTray] Failed to $action', error, stackTrace);
    }
  }

  @override
  void onTrayIconMouseDown() {
    if (Platform.isMacOS) {
      unawaited(_guard('open menu', trayManager.popUpContextMenu));
    } else {
      _toggleWindow();
    }
  }

  @override
  void onTrayIconRightMouseDown() {
    unawaited(_guard('open menu', trayManager.popUpContextMenu));
  }

  @override
  void onWindowClose() {
    if (_quitting) {
      return;
    }
    if (_preferences.closeToTray && _trayVisible) {
      _hideWindow();
    } else {
      _quit();
    }
  }

  @override
  void onWindowMinimize() {
    if (_preferences.minimizeToTray && _trayVisible) {
      _hideWindow();
    }
  }

  String _visibilityLabel(DesktopTrayMenuState state) {
    return isDesktopMainWindowShown()
        ? state.l10n.desktopTrayHide(state.productName)
        : state.l10n.desktopTrayShow(state.productName);
  }

  void _syncVisibilityLabel() {
    if (_trayVisible && _visibilityLabel(_menuState) != _visibilityLabelShown) {
      _rebuildMenu(_menuState);
    }
  }

  void _showWindow() {
    revealDesktopMainWindow();
  }

  void _hideWindow() {
    hideDesktopMainWindow();
  }

  void _toggleWindow() {
    if (isDesktopMainWindowShown()) {
      _hideWindow();
    } else {
      _showWindow();
    }
  }

  void _quit() {
    if (_quitting) {
      return;
    }
    _quitting = true;
    _disposeTray();
    unawaited(quitDesktopApp());
  }
}

typedef _TrayIconStyle = ({
  bool colored,
  MonochromeTrayIconTone tone,
  DesktopVoiceGlyph glyph,
});
