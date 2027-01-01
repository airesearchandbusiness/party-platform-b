// Checks the pure launch rules of windows/runner: which argument names the
// copy of Party a restart waits for, and which startup entry an uninstall may
// remove. Built and run by launch_policy_native_test.dart; exits non-zero and
// names the failed check when one fails.

#include <cstdio>

#include "autostart_policy.h"
#include "relaunch_policy.h"

namespace {

int g_failures = 0;

void Check(bool ok, const char* what) {
  if (!ok) {
    std::fprintf(stderr, "FAILED: %s\n", what);
    ++g_failures;
  }
}

}  // namespace

int main() {
  Check(RelaunchProcessId("--relaunch-after=4242") == 4242, "a process id");
  Check(RelaunchProcessId("--relaunch-after=4294967295") == 4294967295u,
        "the largest process id");
  Check(RelaunchProcessId("--relaunch-after=4294967296") == 0, "too large");
  Check(RelaunchProcessId("--relaunch-after=99999999999999999999999") == 0,
        "far too large");
  Check(RelaunchProcessId("--relaunch-after=") == 0, "no process id");
  Check(RelaunchProcessId("--relaunch-after=12x") == 0, "not a number");
  Check(RelaunchProcessId("--relaunch-after=-1") == 0, "negative");
  Check(RelaunchProcessId("--autostart") == 0, "another argument");
  Check(RelaunchProcessId("party://x--relaunch-after=12") == 0, "a link");
  Check(IsRelaunchArgument("--relaunch-after=12x"), "malformed is stripped");
  Check(!IsRelaunchArgument("--autostart"), "autostart is kept");
  Check(!IsRelaunchArgument("party://invite"), "a link is kept");

  const std::wstring exe = L"C:\\Users\\a\\AppData\\Local\\Party\\Party.exe";
  Check(IsOwnAutostartCommand(L"\"" + exe + L"\" --autostart", exe),
        "this copy's entry");
  Check(IsOwnAutostartCommand(
            L"\"c:\\users\\A\\appdata\\local\\party\\PARTY.EXE\" --autostart",
            exe),
        "paths ignore case");
  Check(!IsOwnAutostartCommand(L"\"D:\\portable\\Party.exe\" --autostart", exe),
        "another copy's entry");
  Check(!IsOwnAutostartCommand(L"", exe), "no entry");
  Check(!IsOwnAutostartCommand(L"\"D:\\x.exe\"", L""), "unknown own path");
  return g_failures == 0 ? 0 : 1;
}
