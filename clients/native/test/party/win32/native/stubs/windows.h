// Test stub: only the Win32 surface windows/runner/uipi_message_filter.h
// uses, so it can be compiled and run on any host. Behaviour comes from
// uipi_message_filter_harness.cpp, which defines the functions declared here.
#ifndef PARTY_TEST_UIPI_STUB_WINDOWS_H_
#define PARTY_TEST_UIPI_STUB_WINDOWS_H_

using BOOL = int;
using UINT = unsigned int;
using DWORD = unsigned long;
using HWND = struct HWND__*;
struct CHANGEFILTERSTRUCT;
using PCHANGEFILTERSTRUCT = CHANGEFILTERSTRUCT*;

constexpr UINT WM_COPYDATA = 0x004A;
constexpr DWORD MSGFLT_ALLOW = 1;

UINT RegisterWindowMessageW(const wchar_t* name);
BOOL ChangeWindowMessageFilterEx(HWND window, UINT message, DWORD action,
                                 PCHANGEFILTERSTRUCT info);

#endif  // PARTY_TEST_UIPI_STUB_WINDOWS_H_
