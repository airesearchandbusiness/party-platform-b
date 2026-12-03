// Test stub (see windows.h in this folder).
#ifndef PARTY_TEST_STUB_WTSAPI32_H_
#define PARTY_TEST_STUB_WTSAPI32_H_

#include <windows.h>

constexpr DWORD NOTIFY_FOR_THIS_SESSION = 0;
constexpr WPARAM WTS_CONSOLE_DISCONNECT = 0x2;
constexpr WPARAM WTS_REMOTE_DISCONNECT = 0x4;
constexpr WPARAM WTS_SESSION_LOCK = 0x7;

BOOL WTSRegisterSessionNotification(HWND window, DWORD flags);
BOOL WTSUnRegisterSessionNotification(HWND window);

#endif
