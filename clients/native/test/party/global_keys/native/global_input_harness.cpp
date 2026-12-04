// Runs windows/runner/global_input.cpp against the stub Win32 and Flutter
// headers in stubs/, with scripted Raw Input and key state, and checks what
// it reports to Dart. Built and run by global_input_native_test.dart; exits
// non-zero and names the failed check when one fails.

#include <windows.h>

#include <cstdio>
#include <map>
#include <memory>
#include <string>
#include <vector>

#include "global_input.h"

namespace {

// Scripted platform state.
RAWINPUT g_next_input = {};
std::map<int, bool> g_async_down;

using Channel = flutter::MethodChannel<flutter::EncodableValue>;

int g_failures = 0;

void Check(bool ok, const char* what) {
  if (!ok) {
    std::fprintf(stderr, "FAILED: %s\n", what);
    ++g_failures;
  }
}

class NullResult : public flutter::MethodResult<flutter::EncodableValue> {
 protected:
  void SuccessInternal(const flutter::EncodableValue*) override {}
};

void CallFromDart(const std::string& method, flutter::EncodableValue args) {
  Channel::LastHandler()(
      flutter::MethodCall<flutter::EncodableValue>(
          method, std::make_unique<flutter::EncodableValue>(std::move(args))),
      std::make_unique<NullResult>());
}

void StartWithFilter(const std::vector<int>& scan_codes) {
  flutter::EncodableList list;
  for (int code : scan_codes) {
    list.push_back(flutter::EncodableValue(static_cast<int32_t>(code)));
  }
  flutter::EncodableMap args;
  args[flutter::EncodableValue("scanCodes")] =
      flutter::EncodableValue(std::move(list));
  args[flutter::EncodableValue("modifiers")] = flutter::EncodableValue(false);
  CallFromDart("setFilter", flutter::EncodableValue(std::move(args)));
  CallFromDart("start", flutter::EncodableValue());
}

HANDLE Device(int id) { return reinterpret_cast<HANDLE>(0x1000 + id); }

// Raw Input for one key; the live key state follows it, as on Windows.
void Key(GlobalInput& input, HANDLE device, USHORT make_code, bool extended,
         USHORT vkey, bool down) {
  g_next_input = {};
  g_next_input.header.dwType = RIM_TYPEKEYBOARD;
  g_next_input.header.hDevice = device;
  g_next_input.data.keyboard.MakeCode = make_code;
  g_next_input.data.keyboard.Flags = static_cast<USHORT>(
      (down ? 0 : RI_KEY_BREAK) | (extended ? RI_KEY_E0 : 0));
  g_next_input.data.keyboard.VKey = vkey;
  g_async_down[vkey] = down;
  input.HandleMessage(WM_INPUT, 0, reinterpret_cast<LPARAM>(&g_next_input));
}

struct Event {
  USHORT make_code;
  USHORT vkey;
  bool down;
};

// A chord delivered as one batch, as a macro tool's SendInput call (or a
// lagging message loop) delivers it: the system has processed every event,
// so the live key state already shows the end of the batch, before Party
// handles the first queued WM_INPUT. Returns the onKey events it reported.
std::vector<flutter::EncodableMap> Batch(GlobalInput& input, HANDLE device,
                                         const std::vector<Event>& events) {
  for (const Event& event : events) {
    g_async_down[event.vkey] = event.down;
  }
  const size_t before = Channel::Calls().size();
  std::vector<RAWINPUT> queued(events.size());
  for (size_t i = 0; i < events.size(); ++i) {
    RAWINPUT& raw = queued[i];
    raw.header.dwType = RIM_TYPEKEYBOARD;
    raw.header.hDevice = device;
    raw.data.keyboard.MakeCode = events[i].make_code;
    raw.data.keyboard.Flags =
        static_cast<USHORT>(events[i].down ? 0 : RI_KEY_BREAK);
    raw.data.keyboard.VKey = events[i].vkey;
    input.HandleMessage(WM_INPUT, 0, reinterpret_cast<LPARAM>(&raw));
  }
  std::vector<flutter::EncodableMap> reported;
  const auto& calls = Channel::Calls();
  for (size_t i = before; i < calls.size(); ++i) {
    if (calls[i].method == "onKey") {
      if (const auto* map =
              std::get_if<flutter::EncodableMap>(&calls[i].arguments)) {
        reported.push_back(*map);
      }
    }
  }
  return reported;
}

void WatchdogTick(GlobalInput& input) {
  // The runner's watchdog timer id (kWatchdogTimerId in global_input.cpp).
  input.HandleMessage(WM_TIMER, 0x50A7, 0);
}

const flutter::EncodableMap* LastOnKey() {
  const auto& calls = Channel::Calls();
  for (auto it = calls.rbegin(); it != calls.rend(); ++it) {
    if (it->method == "onKey") {
      return std::get_if<flutter::EncodableMap>(&it->arguments);
    }
  }
  return nullptr;
}

bool Flag(const flutter::EncodableMap* event, const char* name) {
  if (event == nullptr) {
    return false;
  }
  auto it = event->find(flutter::EncodableValue(name));
  const bool* value =
      it == event->end() ? nullptr : std::get_if<bool>(&it->second);
  return value != nullptr && *value;
}

int Count(const char* method) {
  int count = 0;
  for (const auto& call : Channel::Calls()) {
    count += call.method == method ? 1 : 0;
  }
  return count;
}

constexpr USHORT kScanD = 0x20;
constexpr USHORT kScanV = 0x2F;
constexpr USHORT kScanCtrl = 0x1D;
constexpr USHORT kScanShift = 0x2A;
constexpr USHORT kScanM = 0x32;
constexpr USHORT kVkD = 'D';
constexpr USHORT kVkM = 'M';
constexpr USHORT kVkV = 'V';

void LostModifierKeyUps() {
  Channel::Calls().clear();
  g_async_down.clear();
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1));
  StartWithFilter({kScanD});
  HANDLE keyboard = Device(1);

  // Ctrl+Shift+D while Party sees everything: the chord is reported.
  Key(input, keyboard, kScanCtrl, false, VK_LCONTROL, true);
  Key(input, keyboard, kScanShift, false, VK_LSHIFT, true);
  Key(input, keyboard, kScanD, false, kVkD, true);
  Check(Flag(LastOnKey(), "ctrl") && Flag(LastOnKey(), "shift"),
        "a real Ctrl+Shift+D carries both modifiers");
  Key(input, keyboard, kScanD, false, kVkD, false);

  // Ctrl and Shift go up while an elevated window is in front: no key-ups
  // reach Party, only the live key state changes.
  g_async_down[VK_LCONTROL] = false;
  g_async_down[VK_LSHIFT] = false;

  // Back in the game, a bare D is a bare D (not deafen).
  Key(input, keyboard, kScanD, false, kVkD, true);
  Check(!Flag(LastOnKey(), "ctrl"), "a lost Ctrl key-up is not kept");
  Check(!Flag(LastOnKey(), "shift"), "a lost Shift key-up is not kept");
  Key(input, keyboard, kScanD, false, kVkD, false);

  // A modifier that is really held still counts.
  Key(input, keyboard, kScanCtrl, false, VK_LCONTROL, true);
  Key(input, keyboard, kScanD, false, kVkD, true);
  Check(Flag(LastOnKey(), "ctrl") && !Flag(LastOnKey(), "shift"),
        "a held Ctrl still counts");
}

// Ctrl+Shift+M as one SendInput batch from a macro tool (Stream Deck,
// AutoHotkey, Steam Input): injected input has no device handle.
const std::vector<Event> kCtrlShiftMBatch = {
    {kScanCtrl, VK_LCONTROL, true}, {kScanShift, VK_LSHIFT, true},
    {kScanM, kVkM, true},           {kScanM, kVkM, false},
    {kScanShift, VK_LSHIFT, false}, {kScanCtrl, VK_LCONTROL, false},
};

void InjectedChord() {
  Channel::Calls().clear();
  g_async_down.clear();
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1));
  StartWithFilter({kScanM});

  const auto reported = Batch(input, nullptr, kCtrlShiftMBatch);
  Check(reported.size() == 2, "an injected chord reports M down and up");
  Check(!reported.empty() && Flag(&reported[0], "down") &&
            Flag(&reported[0], "ctrl") && Flag(&reported[0], "shift"),
        "an injected Ctrl+Shift+M carries both modifiers");

  // Nothing is left held once the batch is handled.
  Key(input, Device(1), kScanM, false, kVkM, true);
  Check(!Flag(LastOnKey(), "ctrl") && !Flag(LastOnKey(), "shift"),
        "an injected chord leaves no modifier behind");
}

void LaggedRealChord() {
  Channel::Calls().clear();
  g_async_down.clear();
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1));
  StartWithFilter({kScanM});

  // The same chord from a real keyboard (or a macro driver that has a device
  // handle), handled only after the system has processed all of it.
  const auto reported = Batch(input, Device(1), kCtrlShiftMBatch);
  Check(!reported.empty() && Flag(&reported[0], "ctrl") &&
            Flag(&reported[0], "shift"),
        "a chord handled late carries both modifiers");
}

void LostModifierKeyUpThenLaggedKey() {
  Channel::Calls().clear();
  g_async_down.clear();
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1));
  StartWithFilter({kScanD});
  HANDLE keyboard = Device(1);

  Key(input, keyboard, kScanCtrl, false, VK_LCONTROL, true);
  // Ctrl goes up while an elevated window is in front: no key-up arrives.
  g_async_down[VK_LCONTROL] = false;
  WatchdogTick(input);
  WatchdogTick(input);

  // A bare D, handled after the system has already seen it go up.
  const auto reported =
      Batch(input, keyboard, {{kScanD, kVkD, true}, {kScanD, kVkD, false}});
  Check(!reported.empty() && !Flag(&reported[0], "ctrl"),
        "the watchdog drops a modifier whose key-up was lost");
}

void OtherDeviceRemoved() {
  Channel::Calls().clear();
  g_async_down.clear();
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1));
  StartWithFilter({kScanV});
  HANDLE keyboard = Device(1);
  HANDLE mouse_receiver = Device(2);

  Key(input, keyboard, kScanV, false, kVkV, true);
  const int presses = Count("onKey");
  Check(presses == 1 && Flag(LastOnKey(), "down"), "push-to-talk pressed");

  // A gaming mouse with a keyboard collection drops its link.
  input.HandleMessage(WM_INPUT_DEVICE_CHANGE, GIDC_REMOVAL,
                      reinterpret_cast<LPARAM>(mouse_receiver));
  Check(Count("onReleaseAll") == 0, "another device's removal releases all");
  Check(Count("onKey") == presses, "another device's removal releases a key");

  // The keyboard that holds push-to-talk is unplugged: its key is released.
  input.HandleMessage(WM_INPUT_DEVICE_CHANGE, GIDC_REMOVAL,
                      reinterpret_cast<LPARAM>(keyboard));
  Check(Count("onKey") == presses + 1 && !Flag(LastOnKey(), "down"),
        "the removed keyboard's held key is released");
  Check(Count("onReleaseAll") == 0, "a device removal never releases all");
}

}  // namespace

// Stub Win32 functions.
SHORT GetAsyncKeyState(int virtual_key) {
  auto it = g_async_down.find(virtual_key);
  return it != g_async_down.end() && it->second ? static_cast<SHORT>(0x8000)
                                                : 0;
}
BOOL RegisterRawInputDevices(const RAWINPUTDEVICE*, UINT, UINT) { return 1; }
UINT GetRegisteredRawInputDevices(RAWINPUTDEVICE* devices, UINT* count,
                                  UINT) {
  if (devices == nullptr) {
    *count = 1;
    return 0;
  }
  devices[0] = RAWINPUTDEVICE{0x01, 0x06, RIDEV_INPUTSINK,
                              reinterpret_cast<HWND>(1)};
  return 1;
}
UINT GetRawInputData(HRAWINPUT handle, UINT, void* data, UINT* size, UINT) {
  if (data == nullptr) {
    *size = sizeof(RAWINPUT);
    return 0;
  }
  *static_cast<RAWINPUT*>(data) = *reinterpret_cast<RAWINPUT*>(handle);
  return sizeof(RAWINPUT);
}
UINT MapVirtualKeyW(UINT, UINT) { return 0; }
UINT MapVirtualKeyExW(UINT, UINT, HKL) { return 0; }
HKL GetKeyboardLayout(DWORD) { return nullptr; }
UINT_PTR SetTimer(HWND, UINT_PTR id, UINT, TIMERPROC) { return id; }
BOOL KillTimer(HWND, UINT_PTR) { return 1; }
HWINEVENTHOOK SetWinEventHook(DWORD, DWORD, void*, WINEVENTPROC, DWORD,
                              DWORD, DWORD) {
  return reinterpret_cast<HWINEVENTHOOK>(1);
}
BOOL UnhookWinEvent(HWINEVENTHOOK) { return 1; }
BOOL WTSRegisterSessionNotification(HWND, DWORD) { return 1; }
BOOL WTSUnRegisterSessionNotification(HWND) { return 1; }

int main() {
  LostModifierKeyUps();
  InjectedChord();
  LaggedRealChord();
  LostModifierKeyUpThenLaggedKey();
  OtherDeviceRemoved();
  if (g_failures == 0) {
    std::printf("all checks passed\n");
  }
  return g_failures == 0 ? 0 : 1;
}
