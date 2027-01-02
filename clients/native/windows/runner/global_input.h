#ifndef RUNNER_GLOBAL_INPUT_H_
#define RUNNER_GLOBAL_INPUT_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <map>
#include <memory>
#include <set>
#include <string>

// Posted to the main window by a MouseButtonListener: wparam holds the
// masked Raw Input button flags of one report, lparam the device handle.
constexpr UINT kPartyMouseButtonsMessage = WM_APP + 0x50A;
// Posted to the main window when a mouse is removed; lparam is its handle.
constexpr UINT kPartyMouseDeviceRemovedMessage = WM_APP + 0x50B;

// Reads mouse buttons system-wide off the platform thread and posts only
// the masked button transitions to the notify window (the messages above).
// Mouse motion never reaches the notify window. Implemented by
// GlobalMouseThread (global_mouse_thread.h); GlobalInput only sees this
// interface, so the native test harness can drive it with a fake.
class MouseButtonListener {
 public:
  virtual ~MouseButtonListener() = default;
  // Starts listening; false when Windows refused or did not answer in time.
  virtual bool Start(HWND notify, unsigned mask) = 0;
  // Changes which button flags are posted (global_mouse_buttons.h).
  virtual void SetMask(unsigned mask) = 0;
  // Stops listening; idempotent.
  virtual void Stop() = 0;
};

// System-wide voice keys (Party). Registers the main window for keyboard
// Raw Input with RIDEV_INPUTSINK, so bound keys reach the app while a game
// has focus. Keys are never consumed: the focused app still receives them.
// Only keys in the filter set by Dart are reported; every other key is
// dropped here and never leaves this class.
//
// Mouse buttons (opt-in, off by default in Dart): when the filter names the
// middle or a side button (DOM buttons 1, 3, 4; nothing else is accepted)
// and the keyboard listener is started, a MouseButtonListener reads them;
// clicks are never consumed either. Held buttons are released in the same
// cases as held keys.
//
// Channel 'party/global_input':
//   setFilter({scanCodes: [int], modifiers: bool, mouseButtons: [int]})
//     -> {mouse: 'off' | 'idle' | 'ok' | 'failed'}
//     'off': no buttons requested; 'idle': buttons requested but start()
//     has not succeeded yet (Dart sends the filter again after start);
//     'ok' / 'failed': whether the mouse listener runs.
//   start() -> 'ok' | 'failed'   (the keyboard listener only)
//   stop()
// Calls into Dart:
//   onKey({down, scanCode, ctrl, alt, shift, meta, typesCharacter})
//     typesCharacter: this key-down typed a character with AltGr on the
//     layout of the focused window, such as '@'.
//   onMouse({down, button, ctrl, alt, shift, meta})
//   onReleaseAll()
//
// Scan codes are the set-1 make code, plus 0xE000 for E0-prefixed keys.
class GlobalInput {
 public:
  // A null [mouse] means mouse buttons are unsupported: a filter that asks
  // for buttons replies 'failed'.
  GlobalInput(flutter::BinaryMessenger* messenger, HWND window,
              std::unique_ptr<MouseButtonListener> mouse = nullptr);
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
  void PostKey(int scan_code, bool down, bool types_character = false);
  bool TypesWithAltGr(int scan_code, UINT virtual_key) const;
  void PostMouse(int button, bool down);
  flutter::EncodableMap ModifierFlags() const;
  void HandleMouseButtons(USHORT flags, HANDLE device);
  std::string UpdateMouseListener();
  void StopMouseListener();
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

  // Mouse buttons (DOM numbering) in the filter, the Raw Input flag mask
  // they make, and whether the listener runs. The mask is 0 whenever the
  // listener is not running, so a message posted before a stop or a
  // narrower filter decodes to nothing.
  std::unique_ptr<MouseButtonListener> mouse_;
  std::set<int> mouse_buttons_;
  unsigned mouse_mask_ = 0;
  bool mouse_running_ = false;
  // The mask whose Start failed, so the same buttons are not retried on
  // every setFilter; 0 once the button set empties or the listener stops.
  unsigned mouse_failed_mask_ = 0;

  // Filtered mouse buttons currently down, kept apart from down_keys_ so a
  // button number never collides with a scan code, and how many watchdog
  // reads in a row saw each one up.
  std::map<int, HeldKey> down_buttons_;
  std::map<int, int> button_missed_reads_;

  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;

  static GlobalInput* instance_;
};

#endif
