#ifndef RUNNER_UIPI_MESSAGE_FILTER_H_
#define RUNNER_UIPI_MESSAGE_FILTER_H_

#include <windows.h>

// The elevated-keys notice suggests running Party as administrator. Windows
// then drops messages that lower-integrity processes send to Party's window
// (User Interface Privilege Isolation), and three of them matter:
//  - WM_COPYDATA: a second Party.exe started for a party:// link (an invite,
//    the sign-in callback) hands the link to this one through app_links. When
//    it is dropped, app_links starts a full second instance instead. Its
//    handler acts only on its own payload id, so this widens nothing.
//  - TaskbarCreated: Explorer's broadcast after it restarts, on which
//    tray_manager re-adds the tray icon.
//  - TaskbarButtonCreated: Explorer's message on which TaskbarBadge applies
//    the mute, deafen and disconnected overlay.
// These calls change nothing when Party does not run elevated. Drag and drop
// from Explorer stays blocked while elevated; the runner cannot fix that.
inline void AllowLowerIntegrityMessages(HWND window) {
  ::ChangeWindowMessageFilterEx(window, WM_COPYDATA, MSGFLT_ALLOW, nullptr);
  ::ChangeWindowMessageFilterEx(window,
                                ::RegisterWindowMessageW(L"TaskbarCreated"),
                                MSGFLT_ALLOW, nullptr);
  ::ChangeWindowMessageFilterEx(
      window, ::RegisterWindowMessageW(L"TaskbarButtonCreated"), MSGFLT_ALLOW,
      nullptr);
}

#endif  // RUNNER_UIPI_MESSAGE_FILTER_H_
