#ifndef RUNNER_GLOBAL_INPUT_H_
#define RUNNER_GLOBAL_INPUT_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <map>
#include <memory>
#include <set>

// System-wide voice keys (Party). Registers the main window for keyboard
// Raw Input with RIDEV_INPUTSINK, so bound keys reach the app while a game
// has focus. Keys are never consumed: the focused app still receives them.
// Only keys in the filter set by Dart are reported; every other key is
// dropped here and never leaves this class.
//
// Channel 'party/global_input':
//   setFilter({scanCodes: [int], modifiers: bool})
//   start() -> 'ok' | 'failed'
//   stop()
// Calls into Dart:
//   onKey({down, scanCode, ctrl, alt, shift, meta})
//   onReleaseAll()
//
// Scan codes are the set-1 make code, plus 0xE000 for E0-prefixed keys.
class GlobalInput {
 public:
  GlobalInput(flutter::BinaryMessenger* messenger, HWND window);
  ~GlobalInput();

  GlobalInput(const GlobalInput&) = delete;
  GlobalInput& operator=(const GlobalInput&) = delete;

  // Called for every top-level window message; never consumes it.
  void HandleMessage(UINT message, WPARAM wparam, LPARAM lparam);

 private:
  bool Start();
  void Stop();
  void HandleRawInput(HRAWINPUT handle);
  void TrackModifier(int scan_code, bool down);
  bool IsReported(int scan_code) const;
  void PostKey(int scan_code, bool down);
  void ReleaseAll();
  void CheckHeldKeys();
  void UpdateWatchdog();

  static void CALLBACK DesktopSwitchProc(HWINEVENTHOOK hook, DWORD event,
                                         HWND window, LONG object,
                                         LONG child, DWORD thread,
                                         DWORD time);

  HWND window_;
  bool started_ = false;
  bool session_registered_ = false;
  HWINEVENTHOOK desktop_hook_ = nullptr;
  bool watchdog_running_ = false;

  std::set<int> filter_;
  bool report_modifiers_ = false;

  // Filtered keys currently down: scan code -> virtual key for the
  // GetAsyncKeyState watchdog, and how many watchdog reads in a row saw
  // the key up.
  std::map<int, UINT> down_keys_;
  std::map<int, int> missed_reads_;

  // Modifier keys currently down (all of them, reported or not), so each
  // reported key carries the right modifier flags.
  std::set<int> modifiers_down_;

  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;

  static GlobalInput* instance_;
};

#endif
