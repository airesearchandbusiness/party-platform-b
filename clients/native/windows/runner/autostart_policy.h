#ifndef RUNNER_AUTOSTART_POLICY_H_
#define RUNNER_AUTOSTART_POLICY_H_

#include <string>

#include "url_scheme_policy.h"

// Whether a startup command (the Run value that
// lib/core/desktop/autostart/desktop_autostart.dart writes) starts this copy,
// so an uninstall leaves another copy's entry alone. Paths on Windows are
// case-insensitive.
inline bool IsOwnAutostartCommand(const std::wstring& command,
                                  const std::wstring& exe_path) {
  return !exe_path.empty() &&
         ToLower(command).find(ToLower(exe_path)) != std::wstring::npos;
}

#endif  // RUNNER_AUTOSTART_POLICY_H_
