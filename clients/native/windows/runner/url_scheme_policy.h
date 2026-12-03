#ifndef RUNNER_URL_SCHEME_POLICY_H_
#define RUNNER_URL_SCHEME_POLICY_H_

#include <algorithm>
#include <cwctype>
#include <string>

// Pure string rules for the per-user URL scheme registration, kept free of
// Win32 calls so they can be compiled and tested on any host.

inline std::wstring ToLower(std::wstring value) {
  std::transform(value.begin(), value.end(), value.begin(), [](wchar_t c) {
    return static_cast<wchar_t>(std::towlower(c));
  });
  return value;
}

// Whether this copy should write its own command for the scheme, given the
// command currently registered. An empty registration is free to claim, and
// one launching another copy of the same executable (an older build folder, a
// portable copy, a deleted install) is taken over so links reach a live copy.
// Registrations of other programs are left alone. Paths on Windows are
// case-insensitive, so all comparisons are too.
inline bool ShouldRegisterUrlScheme(const std::wstring& existing,
                                    const std::wstring& command,
                                    const std::wstring& executable_name) {
  if (existing.empty()) {
    return true;
  }
  const std::wstring current = ToLower(existing);
  if (current == ToLower(command)) {
    return false;
  }
  return current.find(L"\\" + ToLower(executable_name) + L"\"") !=
         std::wstring::npos;
}

#endif  // RUNNER_URL_SCHEME_POLICY_H_
