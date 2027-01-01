#ifndef RUNNER_RELAUNCH_POLICY_H_
#define RUNNER_RELAUNCH_POLICY_H_

#include <cstdint>
#include <string>

// Reading the argument a restarting Party passes to its new copy
// (lib/core/desktop/window/desktop_relaunch.dart), kept free of Win32 calls
// so it can be compiled and tested on any host.

inline constexpr char kRelaunchAfterArgument[] = "--relaunch-after=";

inline bool IsRelaunchArgument(const std::string& argument) {
  return argument.rfind(kRelaunchAfterArgument, 0) == 0;
}

// The process id of the old copy, or 0 when the argument names none. 0 is
// never the id of a Party process.
inline std::uint32_t RelaunchProcessId(const std::string& argument) {
  if (!IsRelaunchArgument(argument)) {
    return 0;
  }
  std::uint64_t process_id = 0;
  for (size_t i = sizeof(kRelaunchAfterArgument) - 1; i < argument.size();
       ++i) {
    const char c = argument[i];
    if (c < '0' || c > '9') {
      return 0;
    }
    process_id = process_id * 10 + static_cast<std::uint64_t>(c - '0');
    if (process_id > UINT32_MAX) {
      return 0;
    }
  }
  return static_cast<std::uint32_t>(process_id);
}

#endif  // RUNNER_RELAUNCH_POLICY_H_
