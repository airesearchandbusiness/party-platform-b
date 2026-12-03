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
  void ReleaseDevice(HANDLE device);
  void PruneReleasedModifiers(int scan_code, UINT virtual_key);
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

  // A filtered key that is down: its virtual key for the GetAsyncKeyState
  // watchdog, and the Raw Input device that pressed it (null for injected
  // input), so removing one keyboard releases only its own keys.
  struct HeldKey {
    UINT virtual_key;
    HANDLE device;
  };

  // Filtered keys currently down by scan code, and how many watchdog reads
  // in a row saw each one up.
  std::map<int, HeldKey> down_keys_;
  std::map<int, int> missed_reads_;

  // A modifier key that is down: the Raw Input device that pressed it (null
  // for injected input) and how many watchdog reads in a row saw it up.
  struct HeldModifier {
    HANDLE device;
    int missed_reads;
  };

  // Modifier keys currently down by scan code (all of them, reported or
  // not), so each reported key carries the right modifier flags.
  std::map<int, HeldModifier> modifiers_down_;

  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;

  static GlobalInput* instance_;
};

#endif
