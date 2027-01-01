#include "global_input.h"

#include <flutter/standard_method_codec.h>
#include <wtsapi32.h>

#include "global_mouse_buttons.h"

#include <string>
#include <utility>
#include <variant>
#include <vector>

namespace {

constexpr UINT_PTR kWatchdogTimerId = 0x50A7;
constexpr UINT kWatchdogIntervalMs = 25;
// Two consecutive "up" reads end a key whose key-up never arrived.
constexpr int kMissedReadsForRelease = 2;

constexpr USHORT kUsagePageGeneric = 0x01;
constexpr USHORT kUsageKeyboard = 0x06;

constexpr int kExtendedPrefix = 0xE000;
constexpr int kPauseScanCode = 0x0045;
constexpr int kNumLockScanCode = 0xE045;

constexpr int kControlLeft = 0x001D;
constexpr int kControlRight = 0xE01D;
constexpr int kShiftLeft = 0x002A;
constexpr int kShiftRight = 0x0036;
constexpr int kAltLeft = 0x0038;
constexpr int kAltRight = 0xE038;
constexpr int kMetaLeft = 0xE05B;
constexpr int kMetaRight = 0xE05C;

bool IsModifier(int scan_code) {
  switch (scan_code) {
    case kControlLeft:
    case kControlRight:
    case kShiftLeft:
    case kShiftRight:
    case kAltLeft:
    case kAltRight:
    case kMetaLeft:
    case kMetaRight:
      return true;
    default:
      return false;
  }
}

// The other virtual key a numpad key (no E0 prefix) can have. Raw Input
// reports the navigation key (VK_INSERT for Numpad0) whatever the NumLock
// state, while the async key state follows NumLock (VK_NUMPAD0), so the
// watchdog must accept either or it would cut a held push-to-talk.
UINT NumpadAlternateVirtualKey(int scan_code, UINT virtual_key) {
  switch (scan_code) {
    case 0x47:
      return virtual_key == VK_NUMPAD7 ? VK_HOME : VK_NUMPAD7;
    case 0x48:
      return virtual_key == VK_NUMPAD8 ? VK_UP : VK_NUMPAD8;
    case 0x49:
      return virtual_key == VK_NUMPAD9 ? VK_PRIOR : VK_NUMPAD9;
    case 0x4B:
      return virtual_key == VK_NUMPAD4 ? VK_LEFT : VK_NUMPAD4;
    case 0x4C:
      return virtual_key == VK_NUMPAD5 ? VK_CLEAR : VK_NUMPAD5;
    case 0x4D:
      return virtual_key == VK_NUMPAD6 ? VK_RIGHT : VK_NUMPAD6;
    case 0x4F:
      return virtual_key == VK_NUMPAD1 ? VK_END : VK_NUMPAD1;
    case 0x50:
      return virtual_key == VK_NUMPAD2 ? VK_DOWN : VK_NUMPAD2;
    case 0x51:
      return virtual_key == VK_NUMPAD3 ? VK_NEXT : VK_NUMPAD3;
    case 0x52:
      return virtual_key == VK_NUMPAD0 ? VK_INSERT : VK_NUMPAD0;
    case 0x53:
      return virtual_key == VK_DECIMAL ? VK_DELETE : VK_DECIMAL;
    default:
      return 0;
  }
}

bool IsVirtualKeyDown(UINT virtual_key) {
  return virtual_key != 0 &&
         (::GetAsyncKeyState(static_cast<int>(virtual_key)) & 0x8000) != 0;
}

// The side-specific virtual key of a modifier scan code, for reading its
// live state; 0 for other keys.
UINT ModifierVirtualKey(int scan_code) {
  switch (scan_code) {
    case kControlLeft:
      return VK_LCONTROL;
    case kControlRight:
      return VK_RCONTROL;
    case kShiftLeft:
      return VK_LSHIFT;
    case kShiftRight:
      return VK_RSHIFT;
    case kAltLeft:
      return VK_LMENU;
    case kAltRight:
      return VK_RMENU;
    case kMetaLeft:
      return VK_LWIN;
    case kMetaRight:
      return VK_RWIN;
    default:
      return 0;
  }
}

const flutter::EncodableValue* FindArgument(const flutter::EncodableMap& map,
                                            const char* key) {
  auto it = map.find(flutter::EncodableValue(key));
  return it == map.end() ? nullptr : &it->second;
}

bool ReadInt(const flutter::EncodableValue& value, int* out) {
  if (const auto* v32 = std::get_if<int32_t>(&value)) {
    *out = *v32;
    return true;
  }
  if (const auto* v64 = std::get_if<int64_t>(&value)) {
    *out = static_cast<int>(*v64);
    return true;
  }
  return false;
}

}  // namespace

GlobalInput* GlobalInput::instance_ = nullptr;

GlobalInput::GlobalInput(flutter::BinaryMessenger* messenger, HWND window,
                         std::unique_ptr<MouseButtonListener> mouse)
    : window_(window), mouse_(std::move(mouse)) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "party/global_input",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<flutter::EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
                 result) {
        const std::string& method = call.method_name();
        if (method == "setFilter") {
          std::set<int> filter;
          std::set<int> buttons;
          bool modifiers = false;
          if (const auto* args =
                  std::get_if<flutter::EncodableMap>(call.arguments())) {
            if (const auto* value = FindArgument(*args, "scanCodes")) {
              if (const auto* list =
                      std::get_if<flutter::EncodableList>(value)) {
                for (const flutter::EncodableValue& item : *list) {
                  int code = 0;
                  if (ReadInt(item, &code) && code > 0) {
                    filter.insert(code);
                  }
                }
              }
            }
            if (const auto* value = FindArgument(*args, "modifiers")) {
              if (const auto* flag = std::get_if<bool>(value)) {
                modifiers = *flag;
              }
            }
            // Optional: an older Dart side that does not send it asks for
            // no buttons. Only the middle and side buttons are kept.
            if (const auto* value = FindArgument(*args, "mouseButtons")) {
              if (const auto* list =
                      std::get_if<flutter::EncodableList>(value)) {
                for (const flutter::EncodableValue& item : *list) {
                  int button = 0;
                  if (ReadInt(item, &button) &&
                      IsReportableMouseButton(button)) {
                    buttons.insert(button);
                  }
                }
              }
            }
          }
          filter_ = std::move(filter);
          report_modifiers_ = modifiers;
          mouse_buttons_ = std::move(buttons);
          // Forget held keys that are no longer reported; Dart releases
          // the bindings it dropped itself.
          for (auto it = down_keys_.begin(); it != down_keys_.end();) {
            if (IsReported(it->first)) {
              ++it;
            } else {
              missed_reads_.erase(it->first);
              it = down_keys_.erase(it);
            }
          }
          for (auto it = down_buttons_.begin(); it != down_buttons_.end();) {
            if (mouse_buttons_.count(it->first) != 0) {
              ++it;
            } else {
              button_missed_reads_.erase(it->first);
              it = down_buttons_.erase(it);
            }
          }
          const std::string mouse = UpdateMouseListener();
          UpdateWatchdog();
          result->Success(flutter::EncodableValue(flutter::EncodableMap{
              {flutter::EncodableValue("mouse"),
               flutter::EncodableValue(mouse)},
          }));
          return;
        }
        if (method == "start") {
          const bool ok = Start();
          result->Success(flutter::EncodableValue(
              std::string(ok ? "ok" : "failed")));
          return;
        }
        if (method == "stop") {
          Stop();
          result->Success();
          return;
        }
        result->NotImplemented();
      });
}

GlobalInput::~GlobalInput() {
  Stop();
  channel_->SetMethodCallHandler(nullptr);
}

bool GlobalInput::Start() {
  if (started_) {
    return true;
  }
  // Never RIDEV_NOLEGACY: the focused app, including this one, keeps
  // receiving ordinary key messages.
  RAWINPUTDEVICE device = {};
  device.usUsagePage = kUsagePageGeneric;
  device.usUsage = kUsageKeyboard;
  device.dwFlags = RIDEV_INPUTSINK | RIDEV_DEVNOTIFY;
  device.hwndTarget = window_;
  if (!::RegisterRawInputDevices(&device, 1, sizeof(device))) {
    return false;
  }

  // A later registration in this process would silently replace ours, so
  // check what is actually registered.
  bool registered = false;
  UINT count = 0;
  if (::GetRegisteredRawInputDevices(nullptr, &count,
                                     sizeof(RAWINPUTDEVICE)) == 0 &&
      count > 0) {
    std::vector<RAWINPUTDEVICE> devices(count);
    const UINT read = ::GetRegisteredRawInputDevices(
        devices.data(), &count, sizeof(RAWINPUTDEVICE));
    if (read != static_cast<UINT>(-1)) {
      for (UINT i = 0; i < read; ++i) {
        const RAWINPUTDEVICE& entry = devices[i];
        if (entry.usUsagePage == kUsagePageGeneric &&
            entry.usUsage == kUsageKeyboard && entry.hwndTarget == window_ &&
            (entry.dwFlags & RIDEV_INPUTSINK) != 0) {
          registered = true;
        }
      }
    }
  }
  if (!registered) {
    RAWINPUTDEVICE remove = {};
    remove.usUsagePage = kUsagePageGeneric;
    remove.usUsage = kUsageKeyboard;
    remove.dwFlags = RIDEV_REMOVE;
    remove.hwndTarget = nullptr;
    ::RegisterRawInputDevices(&remove, 1, sizeof(remove));
    return false;
  }

  session_registered_ =
      ::WTSRegisterSessionNotification(window_, NOTIFY_FOR_THIS_SESSION) !=
      FALSE;
  instance_ = this;
  desktop_hook_ = ::SetWinEventHook(
      EVENT_SYSTEM_DESKTOPSWITCH, EVENT_SYSTEM_DESKTOPSWITCH, nullptr,
      &GlobalInput::DesktopSwitchProc, 0, 0, WINEVENT_OUTOFCONTEXT);
  started_ = true;
  return true;
}

void GlobalInput::Stop() {
  // The mouse listener only ever runs while started_, but stop it first
  // whatever the state, so no thread outlives a stop.
  StopMouseListener();
  if (!started_) {
    return;
  }
  started_ = false;
  RAWINPUTDEVICE remove = {};
  remove.usUsagePage = kUsagePageGeneric;
  remove.usUsage = kUsageKeyboard;
  remove.dwFlags = RIDEV_REMOVE;
  remove.hwndTarget = nullptr;
  ::RegisterRawInputDevices(&remove, 1, sizeof(remove));
  if (desktop_hook_ != nullptr) {
    ::UnhookWinEvent(desktop_hook_);
    desktop_hook_ = nullptr;
  }
  if (instance_ == this) {
    instance_ = nullptr;
  }
  if (session_registered_) {
    ::WTSUnRegisterSessionNotification(window_);
    session_registered_ = false;
  }
  down_keys_.clear();
  missed_reads_.clear();
  modifiers_down_.clear();
  down_buttons_.clear();
  button_missed_reads_.clear();
  UpdateWatchdog();
}

std::string GlobalInput::UpdateMouseListener() {
  if (mouse_buttons_.empty()) {
    StopMouseListener();
    return "off";
  }
  if (!started_) {
    // Start() never starts the mouse listener; Dart sends the filter again
    // once the keyboard listener runs, so a mouse failure has a reply.
    StopMouseListener();
    return "idle";
  }
  if (!mouse_) {
    return "failed";
  }
  const unsigned mask = MouseMaskForButtons(mouse_buttons_);
  if (mouse_running_) {
    mouse_mask_ = mask;
    mouse_->SetMask(mask);
    return "ok";
  }
  if (mask == mouse_failed_mask_) {
    // Start blocks this (platform) thread for up to a second when it
    // fails; the same buttons are not retried until the filter's button
    // set changes or the listener stops.
    return "failed";
  }
  mouse_running_ = mouse_->Start(window_, mask);
  mouse_mask_ = mouse_running_ ? mask : 0;
  mouse_failed_mask_ = mouse_running_ ? 0 : mask;
  return mouse_running_ ? "ok" : "failed";
}

void GlobalInput::StopMouseListener() {
  mouse_mask_ = 0;
  mouse_failed_mask_ = 0;
  down_buttons_.clear();
  button_missed_reads_.clear();
  if (mouse_running_) {
    mouse_running_ = false;
    mouse_->Stop();
  }
}

void GlobalInput::HandleMessage(UINT message, WPARAM wparam, LPARAM lparam) {
  if (!started_) {
    return;
  }
  switch (message) {
    case WM_INPUT:
      HandleRawInput(reinterpret_cast<HRAWINPUT>(lparam));
      break;
    case WM_INPUT_DEVICE_CHANGE:
      // Any device with a keyboard collection (a gaming mouse, a wireless
      // receiver, a headset) sends this, so only the keys the removed device
      // pressed are released; releasing everything would cut a push-to-talk
      // held on another keyboard. The watchdog covers the rest.
      if (wparam == GIDC_REMOVAL) {
        ReleaseDevice(reinterpret_cast<HANDLE>(lparam));
      }
      break;
    case WM_WTSSESSION_CHANGE:
      if (wparam == WTS_SESSION_LOCK || wparam == WTS_CONSOLE_DISCONNECT ||
          wparam == WTS_REMOTE_DISCONNECT) {
        ReleaseAll();
      }
      break;
    case WM_POWERBROADCAST:
      if (wparam == PBT_APMSUSPEND) {
        ReleaseAll();
      }
      break;
    case WM_TIMER:
      if (wparam == kWatchdogTimerId) {
        CheckHeldKeys();
      }
      break;
    case kPartyMouseButtonsMessage:
      HandleMouseButtons(static_cast<USHORT>(wparam),
                         reinterpret_cast<HANDLE>(lparam));
      break;
    case kPartyMouseDeviceRemovedMessage:
      // Only the removed mouse's buttons (and any keys it pressed).
      ReleaseDevice(reinterpret_cast<HANDLE>(lparam));
      break;
  }
}

void GlobalInput::HandleMouseButtons(USHORT flags, HANDLE device) {
  // Decoded against the current mask: a report posted before the filter
  // shrank or the listener stopped decodes to nothing.
  for (const MouseButtonTransition& transition :
       DecodeMouseButtonFlags(flags, mouse_mask_)) {
    const int button = transition.button;
    if (transition.down) {
      if (down_buttons_.count(button) != 0) {
        button_missed_reads_[button] = 0;
        continue;
      }
      down_buttons_[button] = HeldKey{MouseButtonVirtualKey(button), device};
      button_missed_reads_[button] = 0;
      PostMouse(button, true);
    } else {
      if (down_buttons_.erase(button) == 0) {
        continue;
      }
      button_missed_reads_.erase(button);
      PostMouse(button, false);
    }
  }
  UpdateWatchdog();
}

void GlobalInput::HandleRawInput(HRAWINPUT handle) {
  UINT size = 0;
  if (::GetRawInputData(handle, RID_INPUT, nullptr, &size,
                        sizeof(RAWINPUTHEADER)) != 0 ||
      size == 0 || size > sizeof(RAWINPUT)) {
    return;
  }
  RAWINPUT raw = {};
  UINT copied = size;
  if (::GetRawInputData(handle, RID_INPUT, &raw, &copied,
                        sizeof(RAWINPUTHEADER)) != size ||
      raw.header.dwType != RIM_TYPEKEYBOARD) {
    return;
  }
  const RAWKEYBOARD& keyboard = raw.data.keyboard;
  // 0xFF marks the fake shift codes some keys send around themselves.
  if (keyboard.VKey == 0xFF) {
    return;
  }
  const bool down = (keyboard.Flags & RI_KEY_BREAK) == 0;
  int scan_code = 0;
  if (keyboard.VKey == VK_PAUSE) {
    scan_code = kPauseScanCode;
  } else if (keyboard.VKey == VK_NUMLOCK) {
    scan_code = kNumLockScanCode;
  } else if ((keyboard.Flags & RI_KEY_E1) != 0) {
    return;
  } else if (keyboard.MakeCode == 0 ||
             keyboard.MakeCode == KEYBOARD_OVERRUN_MAKE_CODE) {
    // Some virtual keyboards and macro tools send no scan code; derive one
    // (the E0 prefix comes back in the high byte).
    scan_code = static_cast<int>(
        ::MapVirtualKeyW(keyboard.VKey, MAPVK_VK_TO_VSC_EX));
  } else {
    scan_code = keyboard.MakeCode |
                ((keyboard.Flags & RI_KEY_E0) != 0 ? kExtendedPrefix : 0);
  }
  if (scan_code == 0) {
    return;
  }

  UINT virtual_key = keyboard.VKey;
  if (virtual_key == 0) {
    virtual_key = ::MapVirtualKeyExW(static_cast<UINT>(scan_code),
                                     MAPVK_VSC_TO_VK_EX,
                                     ::GetKeyboardLayout(0));
  }
  if (down) {
    PruneReleasedModifiers(scan_code, virtual_key);
  }
  if (IsModifier(scan_code)) {
    if (down) {
      // An auto-repeat keeps the device of the first press.
      modifiers_down_.emplace(scan_code,
                              HeldModifier{raw.header.hDevice, 0})
          .first->second.missed_reads = 0;
    } else {
      modifiers_down_.erase(scan_code);
    }
    // The watchdog also ends modifiers whose key-up never arrives.
    UpdateWatchdog();
  }
  if (!IsReported(scan_code)) {
    return;
  }
  if (down) {
    if (down_keys_.count(scan_code) != 0) {
      // Auto-repeat: not reported, but it proves the key is still down.
      missed_reads_[scan_code] = 0;
      return;
    }
    down_keys_[scan_code] = HeldKey{virtual_key, raw.header.hDevice};
    missed_reads_[scan_code] = 0;
    PostKey(scan_code, true, TypesWithAltGr(scan_code, virtual_key));
  } else {
    if (down_keys_.erase(scan_code) == 0) {
      return;
    }
    missed_reads_.erase(scan_code);
    PostKey(scan_code, false);
  }
  UpdateWatchdog();
}

bool GlobalInput::IsReported(int scan_code) const {
  return filter_.count(scan_code) != 0 ||
         (report_modifiers_ && IsModifier(scan_code));
}

flutter::EncodableMap GlobalInput::ModifierFlags() const {
  auto held = [this](int left, int right) {
    return modifiers_down_.count(left) != 0 ||
           modifiers_down_.count(right) != 0;
  };
  return flutter::EncodableMap{
      {flutter::EncodableValue("ctrl"),
       flutter::EncodableValue(held(kControlLeft, kControlRight))},
      {flutter::EncodableValue("alt"),
       flutter::EncodableValue(held(kAltLeft, kAltRight))},
      {flutter::EncodableValue("shift"),
       flutter::EncodableValue(held(kShiftLeft, kShiftRight))},
      {flutter::EncodableValue("meta"),
       flutter::EncodableValue(held(kMetaLeft, kMetaRight))},
  };
}

bool GlobalInput::TypesWithAltGr(int scan_code, UINT virtual_key) const {
  // Windows turns AltGr into left Ctrl plus right Alt, which looks like a
  // Ctrl+Alt shortcut. Only the layout says whether the key types then, and
  // each window has its own.
  if (modifiers_down_.count(kAltRight) == 0) {
    return false;
  }
  HKL layout = ::GetKeyboardLayout(
      ::GetWindowThreadProcessId(::GetForegroundWindow(), nullptr));
  if (layout == nullptr) {
    layout = ::GetKeyboardLayout(0);
  }
  const UINT mapped = ::MapVirtualKeyExW(static_cast<UINT>(scan_code),
                                         MAPVK_VSC_TO_VK_EX, layout);
  BYTE state[256] = {};
  state[VK_CONTROL] = state[VK_LCONTROL] = 0x80;
  state[VK_MENU] = state[VK_RMENU] = 0x80;
  if (modifiers_down_.count(kShiftLeft) != 0 ||
      modifiers_down_.count(kShiftRight) != 0) {
    state[VK_SHIFT] = 0x80;
  }
  wchar_t text[8] = {};
  // Bit 2 leaves the keyboard state alone, so a dead key the player just
  // typed is not lost (Windows 10 1607 and later).
  constexpr UINT kKeepKeyboardState = 1 << 2;
  const int count =
      ::ToUnicodeEx(mapped != 0 ? mapped : virtual_key,
                    static_cast<UINT>(scan_code), state, text,
                    static_cast<int>(sizeof(text) / sizeof(text[0])),
                    kKeepKeyboardState, layout);
  // Negative: a dead key, which starts a character.
  return count < 0 || (count > 0 && text[0] >= 0x20 && text[0] != 0x7F);
}

void GlobalInput::PostKey(int scan_code, bool down, bool types_character) {
  flutter::EncodableMap event = ModifierFlags();
  event[flutter::EncodableValue("typesCharacter")] =
      flutter::EncodableValue(types_character);
  event[flutter::EncodableValue("down")] = flutter::EncodableValue(down);
  event[flutter::EncodableValue("scanCode")] =
      flutter::EncodableValue(scan_code);
  channel_->InvokeMethod(
      "onKey", std::make_unique<flutter::EncodableValue>(std::move(event)));
}

void GlobalInput::PostMouse(int button, bool down) {
  flutter::EncodableMap event = ModifierFlags();
  event[flutter::EncodableValue("down")] = flutter::EncodableValue(down);
  event[flutter::EncodableValue("button")] = flutter::EncodableValue(button);
  channel_->InvokeMethod(
      "onMouse", std::make_unique<flutter::EncodableValue>(std::move(event)));
}

void GlobalInput::ReleaseAll() {
  down_keys_.clear();
  missed_reads_.clear();
  modifiers_down_.clear();
  down_buttons_.clear();
  button_missed_reads_.clear();
  UpdateWatchdog();
  channel_->InvokeMethod("onReleaseAll", nullptr);
}

void GlobalInput::ReleaseDevice(HANDLE device) {
  // Keys from injected input have no device and never match; the watchdog
  // releases them as before.
  if (device == nullptr) {
    return;
  }
  std::vector<int> released;
  for (const auto& [scan_code, held] : down_keys_) {
    if (held.device == device) {
      released.push_back(scan_code);
    }
  }
  for (int scan_code : released) {
    down_keys_.erase(scan_code);
    missed_reads_.erase(scan_code);
    modifiers_down_.erase(scan_code);
    PostKey(scan_code, false);
  }
  std::vector<int> released_buttons;
  for (const auto& [button, held] : down_buttons_) {
    if (held.device == device) {
      released_buttons.push_back(button);
    }
  }
  for (int button : released_buttons) {
    down_buttons_.erase(button);
    button_missed_reads_.erase(button);
    PostMouse(button, false);
  }
  UpdateWatchdog();
}

void GlobalInput::PruneReleasedModifiers(int scan_code, UINT virtual_key) {
  // A modifier key-up can be lost (an elevated window such as Task Manager
  // is in front, so UIPI keeps its input from us), so a lost Ctrl or Shift
  // would stay "down" and turn a bare D or M into Ctrl+Shift+D or
  // Ctrl+Shift+M. The watchdog (CheckHeldKeys) ends such a modifier within
  // a few ticks; this drops it at once when a key-down shows the live state
  // can be trusted.
  //
  // The live state is read when this queued event is handled, not when it
  // happened. A chord sent in one batch (a macro tool's SendInput: Stream
  // Deck, AutoHotkey, Steam Input) or handled after a stall has already
  // been processed in full by the system, so its modifiers read up while
  // their key-downs are still ahead of their key-ups in our queue; pruning
  // then would drop them from the chord. So prune only when:
  //  - this key itself still reads down: the live state has not moved past
  //    this event, so a modifier that reads up was released before it;
  //  - the modifier came from a real device: a macro tool's injected
  //    modifier (no device) is left to the watchdog, so its chord never
  //    depends on how fast this queue is drained.
  // This event's own key is left to the insert or erase that follows.
  const UINT own_key =
      IsModifier(scan_code) ? ModifierVirtualKey(scan_code) : virtual_key;
  if (!IsVirtualKeyDown(own_key) &&
      !IsVirtualKeyDown(NumpadAlternateVirtualKey(scan_code, own_key))) {
    return;
  }
  for (auto it = modifiers_down_.begin(); it != modifiers_down_.end();) {
    if (it->first != scan_code && it->second.device != nullptr &&
        !IsVirtualKeyDown(ModifierVirtualKey(it->first))) {
      it = modifiers_down_.erase(it);
    } else {
      ++it;
    }
  }
}

void GlobalInput::CheckHeldKeys() {
  // GetAsyncKeyState returns 0 in every failure case (another desktop, a
  // blocked foreground), so a lost key-up always ends in a release.
  std::vector<int> released;
  for (const auto& [scan_code, held] : down_keys_) {
    const UINT virtual_key = held.virtual_key;
    const bool pressed =
        IsVirtualKeyDown(virtual_key) ||
        IsVirtualKeyDown(NumpadAlternateVirtualKey(scan_code, virtual_key));
    int& missed = missed_reads_[scan_code];
    missed = pressed ? 0 : missed + 1;
    if (missed >= kMissedReadsForRelease) {
      released.push_back(scan_code);
    }
  }
  for (int scan_code : released) {
    down_keys_.erase(scan_code);
    missed_reads_.erase(scan_code);
    modifiers_down_.erase(scan_code);
    PostKey(scan_code, false);
  }
  // Unreported modifiers whose key-up was lost. WM_TIMER is only generated
  // once no input is queued, so a batched chord has been handled in full
  // before this reads the live state. Reported modifiers are in down_keys_
  // and were checked above.
  for (auto it = modifiers_down_.begin(); it != modifiers_down_.end();) {
    if (down_keys_.count(it->first) != 0) {
      ++it;
      continue;
    }
    int& missed = it->second.missed_reads;
    missed = IsVirtualKeyDown(ModifierVirtualKey(it->first)) ? 0 : missed + 1;
    if (missed >= kMissedReadsForRelease) {
      it = modifiers_down_.erase(it);
    } else {
      ++it;
    }
  }
  // Mouse buttons whose button-up was lost, read the same way.
  std::vector<int> released_buttons;
  for (const auto& [button, held] : down_buttons_) {
    int& missed = button_missed_reads_[button];
    missed = IsVirtualKeyDown(held.virtual_key) ? 0 : missed + 1;
    if (missed >= kMissedReadsForRelease) {
      released_buttons.push_back(button);
    }
  }
  for (int button : released_buttons) {
    down_buttons_.erase(button);
    button_missed_reads_.erase(button);
    PostMouse(button, false);
  }
  UpdateWatchdog();
}

void GlobalInput::UpdateWatchdog() {
  const bool needed =
      started_ && (!down_keys_.empty() || !modifiers_down_.empty() ||
                   !down_buttons_.empty());
  if (needed && !watchdog_running_) {
    watchdog_running_ =
        ::SetTimer(window_, kWatchdogTimerId, kWatchdogIntervalMs, nullptr) !=
        0;
  } else if (!needed && watchdog_running_) {
    ::KillTimer(window_, kWatchdogTimerId);
    watchdog_running_ = false;
  }
}

void CALLBACK GlobalInput::DesktopSwitchProc(HWINEVENTHOOK /*hook*/,
                                             DWORD event, HWND /*window*/,
                                             LONG /*object*/, LONG /*child*/,
                                             DWORD /*thread*/,
                                             DWORD /*time*/) {
  // The secure desktop (UAC, Ctrl+Alt+Del) hides key-ups from us.
  if (event == EVENT_SYSTEM_DESKTOPSWITCH && instance_ != nullptr &&
      instance_->started_) {
    instance_->ReleaseAll();
  }
}
