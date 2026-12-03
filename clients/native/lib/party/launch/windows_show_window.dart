import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';

/// Shows Party's main window minimised on the taskbar without activating it
/// (`ShowWindow(hwnd, SW_SHOWMINNOACTIVE)`), so a game in the foreground
/// keeps focus.
///
/// Returns false when the window cannot be found or user32 is unavailable
/// (always off Windows). The caller must then leave the window hidden rather
/// than fall back to `window_manager`'s `show`, which calls
/// `SetForegroundWindow`.
bool showPartyWindowMinimizedNoActivate({
  @visibleForTesting int? Function() findWindow = findPartyMainWindow,
  @visibleForTesting int Function(int hwnd, int command)? showWindow,
}) {
  final int Function(int, int)? show = showWindow ?? partyUser32()?.showWindow;
  if (show == null) {
    return false;
  }
  final int? hwnd = findWindow();
  if (hwnd == null) {
    return false;
  }
  try {
    // The return value says whether the window was visible before, not
    // whether the call worked, so it is ignored.
    show(hwnd, kSwShowMinNoActive);
    return true;
  } on Object catch (error) {
    debugPrint('Party: showing the window without focus failed: $error');
    return false;
  }
}

/// Like [showPartyWindowMinimizedNoActivate], but the player's first restore
/// (taskbar click or the tray's Show) opens the window maximised in one
/// step, with no visible pass through the normal size.
///
/// Uses `SetWindowPlacement` with `WPF_RESTORETOMAXIMIZED` and
/// `SW_SHOWMINNOACTIVE`, keeping the normal rectangle and the other fields
/// `GetWindowPlacement` reports. Returns false when the window or user32 is
/// unavailable or either call fails; the window is then left as it was, and
/// the caller can fall back to [showPartyWindowMinimizedNoActivate].
/// The function parameters are for tests.
bool showPartyWindowMinimizedRestoringMaximized({
  @visibleForTesting int? Function() findWindow = findPartyMainWindow,
  @visibleForTesting
  int Function(int hwnd, Pointer<Uint32> placement)? getWindowPlacement,
  @visibleForTesting
  int Function(int hwnd, Pointer<Uint32> placement)? setWindowPlacement,
}) {
  final PartyUser32? api =
      getWindowPlacement == null || setWindowPlacement == null
      ? partyUser32()
      : null;
  final int Function(int, Pointer<Uint32>)? get =
      getWindowPlacement ?? api?.getWindowPlacement;
  final int Function(int, Pointer<Uint32>)? set =
      setWindowPlacement ?? api?.setWindowPlacement;
  if (get == null || set == null) {
    return false;
  }
  final int? hwnd = findWindow();
  if (hwnd == null) {
    return false;
  }
  final Pointer<Uint32> placement = calloc<Uint32>(kWindowPlacementWords);
  try {
    // WINDOWPLACEMENT.length must be set before GetWindowPlacement.
    placement[0] = kWindowPlacementWords * 4;
    if (get(hwnd, placement) == 0) {
      return false;
    }
    placement[0] = kWindowPlacementWords * 4;
    placement[1] = kWpfRestoreToMaximized;
    placement[2] = kSwShowMinNoActive;
    return set(hwnd, placement) != 0;
  } on Object catch (error) {
    debugPrint('Party: showing the window without focus failed: $error');
    return false;
  } finally {
    calloc.free(placement);
  }
}
