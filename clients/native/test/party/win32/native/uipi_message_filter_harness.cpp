// Runs windows/runner/uipi_message_filter.h against the stub Win32 header in
// stubs/ and checks which messages it lets through to an elevated Party.
// Built and run by uipi_message_filter_native_test.dart; exits non-zero and
// names the failed check when one fails.

#include <windows.h>

#include <cstdio>
#include <map>
#include <string>
#include <vector>

#include "uipi_message_filter.h"

namespace {

struct FilterCall {
  HWND window;
  UINT message;
  DWORD action;
  PCHANGEFILTERSTRUCT info;
};

std::map<std::wstring, UINT> g_registered;
std::vector<FilterCall> g_calls;
int g_failures = 0;

void Check(bool ok, const char* what) {
  if (!ok) {
    std::fprintf(stderr, "FAILED: %s\n", what);
    ++g_failures;
  }
}

bool Allowed(HWND window, UINT message) {
  for (const FilterCall& call : g_calls) {
    if (call.window == window && call.message == message &&
        call.action == MSGFLT_ALLOW && call.info == nullptr) {
      return true;
    }
  }
  return false;
}

}  // namespace

UINT RegisterWindowMessageW(const wchar_t* name) {
  auto found = g_registered.find(name);
  if (found != g_registered.end()) {
    return found->second;
  }
  const UINT id = 0xC000 + static_cast<UINT>(g_registered.size());
  g_registered.emplace(name, id);
  return id;
}

BOOL ChangeWindowMessageFilterEx(HWND window, UINT message, DWORD action,
                                 PCHANGEFILTERSTRUCT info) {
  g_calls.push_back({window, message, action, info});
  return 1;
}

int main() {
  HWND window = reinterpret_cast<HWND>(0x1234);
  AllowLowerIntegrityMessages(window);

  Check(Allowed(window, WM_COPYDATA),
        "WM_COPYDATA (app_links single-instance hand-off) is allowed");
  Check(Allowed(window, RegisterWindowMessageW(L"TaskbarCreated")),
        "TaskbarCreated (tray icon restore) is allowed");
  Check(Allowed(window, RegisterWindowMessageW(L"TaskbarButtonCreated")),
        "TaskbarButtonCreated (taskbar overlay) is allowed");
  Check(g_calls.size() == 3, "exactly these three messages are allowed");

  if (g_failures == 0) {
    std::printf("uipi_message_filter: all checks passed\n");
  }
  return g_failures == 0 ? 0 : 1;
}
