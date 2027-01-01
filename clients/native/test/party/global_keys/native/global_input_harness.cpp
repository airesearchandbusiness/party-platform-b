// Runs windows/runner/global_input.cpp against the stub Win32 and Flutter
// headers in stubs/, with scripted Raw Input and key state, and checks what
// it reports to Dart. Mouse buttons run through a fake MouseButtonListener
// (the real one, global_mouse_thread.cpp, is Windows-only), and the pure
// decode in global_mouse_buttons.h is checked table by table. Built and run by global_input_native_test.dart; exits
// non-zero and names the failed check when one fails.

#include <windows.h>
#include <wtsapi32.h>

#include <cstdio>
#include <map>
#include <memory>
#include <set>
#include <string>
#include <vector>

#include "global_input.h"
#include "global_mouse_buttons.h"

namespace {

// Scripted platform state.
RAWINPUT g_next_input = {};
std::map<int, bool> g_async_down;
WINEVENTPROC g_desktop_switch_proc = nullptr;
// Whether the runner's watchdog timer (kWatchdogTimerId) is armed, as
// SetTimer and KillTimer leave it.
bool g_watchdog_armed = false;
// What ToUnicodeEx returns for 'Q' with Ctrl and Alt held on the layout of
// the focused window: 1 types a character, -1 is a dead key, 0 is nothing.
int g_alt_gr_q = 0;
wchar_t g_alt_gr_char = L'@';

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

// Windows reports AltGr as left Ctrl and right Alt. Only the runner can tell
// that the key then typed a character into the focused app.
void AltGrTypesCharacter() {
  constexpr USHORT kScanQ = 0x10;
  constexpr USHORT kScanAlt = 0x38;
  struct Case {
    const char* what;
    bool right_alt;
    bool ctrl;
    int result;
    wchar_t character;
    bool expected;
  };
  const Case cases[] = {
      {"AltGr+Q on a German layout types", true, true, 1, L'@', true},
      {"AltGr without its left Ctrl types", true, false, 1, L'@', true},
      {"an AltGr dead key types", true, true, -1, L'~', true},
      {"right Alt on a US layout does not type", true, true, 0, 0, false},
      {"a control character is not typing", true, true, 1, 0x11, false},
      {"left Ctrl+left Alt is not AltGr", false, true, 1, L'@', false},
  };
  for (const Case& test : cases) {
    Channel::Calls().clear();
    g_async_down.clear();
    GlobalInput input(nullptr, reinterpret_cast<HWND>(1));
    StartWithFilter({kScanQ});
    HANDLE keyboard = Device(1);
    g_alt_gr_q = test.result;
    g_alt_gr_char = test.character;
    if (test.ctrl) {
      Key(input, keyboard, kScanCtrl, false, VK_LCONTROL, true);
    }
    Key(input, keyboard, kScanAlt, test.right_alt,
        test.right_alt ? VK_RMENU : VK_LMENU, true);
    Key(input, keyboard, kScanQ, false, 'Q', true);
    Check(Flag(LastOnKey(), "down") && Flag(LastOnKey(), "alt") &&
              Flag(LastOnKey(), "typesCharacter") == test.expected,
          test.what);
    Key(input, keyboard, kScanQ, false, 'Q', false);
  }
}

// ---- Mouse buttons ----

// What GlobalInput asked of its mouse listener.
struct MouseLog {
  bool start_result = true;
  int starts = 0;
  int stops = 0;
  bool running = false;
  std::vector<unsigned> masks;  // Every Start and SetMask mask, in order.
};

class FakeMouseListener : public MouseButtonListener {
 public:
  explicit FakeMouseListener(MouseLog* log) : log_(log) {}
  bool Start(HWND, unsigned mask) override {
    ++log_->starts;
    log_->masks.push_back(mask);
    log_->running = log_->start_result;
    return log_->start_result;
  }
  void SetMask(unsigned mask) override { log_->masks.push_back(mask); }
  void Stop() override {
    ++log_->stops;
    log_->running = false;
  }

 private:
  MouseLog* log_;
};

// Keeps the reply, as Dart would receive it.
class CapturingResult : public flutter::MethodResult<flutter::EncodableValue> {
 public:
  explicit CapturingResult(flutter::EncodableValue* out) : out_(out) {}

 protected:
  void SuccessInternal(const flutter::EncodableValue* value) override {
    *out_ = value == nullptr ? flutter::EncodableValue() : *value;
  }

 private:
  flutter::EncodableValue* out_;
};

flutter::EncodableValue CallWithReply(const std::string& method,
                                      flutter::EncodableValue args) {
  flutter::EncodableValue reply;
  Channel::LastHandler()(
      flutter::MethodCall<flutter::EncodableValue>(
          method, std::make_unique<flutter::EncodableValue>(std::move(args))),
      std::make_unique<CapturingResult>(&reply));
  return reply;
}

flutter::EncodableList IntList(const std::vector<int>& values) {
  flutter::EncodableList list;
  for (int value : values) {
    list.push_back(flutter::EncodableValue(static_cast<int32_t>(value)));
  }
  return list;
}

// Sends setFilter and returns its 'mouse' reply ("" when there is none).
std::string MouseFilter(const std::vector<int>& scan_codes,
                        const std::vector<int>& buttons) {
  flutter::EncodableMap args;
  args[flutter::EncodableValue("scanCodes")] =
      flutter::EncodableValue(IntList(scan_codes));
  args[flutter::EncodableValue("modifiers")] = flutter::EncodableValue(false);
  args[flutter::EncodableValue("mouseButtons")] =
      flutter::EncodableValue(IntList(buttons));
  const flutter::EncodableValue reply =
      CallWithReply("setFilter", flutter::EncodableValue(std::move(args)));
  const auto* map = std::get_if<flutter::EncodableMap>(&reply);
  if (map == nullptr) {
    return "";
  }
  auto it = map->find(flutter::EncodableValue("mouse"));
  const std::string* value =
      it == map->end() ? nullptr : std::get_if<std::string>(&it->second);
  return value == nullptr ? "" : *value;
}

void StartListener() { CallFromDart("start", flutter::EncodableValue()); }

// One report from the mouse listener; the live button state follows it, as
// on Windows.
void MouseReport(GlobalInput& input, HANDLE device, USHORT flags) {
  for (const MouseButtonTransition& transition :
       DecodeMouseButtonFlags(flags, kReportableMouseButtonMask)) {
    g_async_down[static_cast<int>(
        MouseButtonVirtualKey(transition.button))] = transition.down;
  }
  input.HandleMessage(kPartyMouseButtonsMessage, flags,
                      reinterpret_cast<LPARAM>(device));
}

std::vector<std::pair<int, bool>> OnMouseEvents() {
  std::vector<std::pair<int, bool>> events;
  for (const auto& call : Channel::Calls()) {
    if (call.method != "onMouse") {
      continue;
    }
    const auto* map = std::get_if<flutter::EncodableMap>(&call.arguments);
    if (map == nullptr) {
      continue;
    }
    auto it = map->find(flutter::EncodableValue("button"));
    const int32_t* button =
        it == map->end() ? nullptr : std::get_if<int32_t>(&it->second);
    events.emplace_back(button == nullptr ? -1 : *button, Flag(map, "down"));
  }
  return events;
}

const flutter::EncodableMap* LastOnMouse() {
  const auto& calls = Channel::Calls();
  for (auto it = calls.rbegin(); it != calls.rend(); ++it) {
    if (it->method == "onMouse") {
      return std::get_if<flutter::EncodableMap>(&it->arguments);
    }
  }
  return nullptr;
}

void ResetPlatform() {
  Channel::Calls().clear();
  g_async_down.clear();
  g_desktop_switch_proc = nullptr;
  g_watchdog_armed = false;
}

using Transitions = std::vector<std::pair<int, bool>>;

Transitions Decode(USHORT flags, unsigned mask) {
  Transitions out;
  for (const MouseButtonTransition& t : DecodeMouseButtonFlags(flags, mask)) {
    out.emplace_back(t.button, t.down);
  }
  return out;
}

// (a) The pure decode, over every flag combination and mask.
void MouseDecodeTable() {
  Check(MouseMaskForButtons({}) == 0, "no buttons, no mask");
  Check(MouseMaskForButtons({0, 2}) == 0, "left and right add nothing");
  Check(MouseMaskForButtons({-1, 5, 99}) == 0, "unknown buttons add nothing");
  Check(MouseMaskForButtons({1}) == 0x0030, "middle is 0x0030");
  Check(MouseMaskForButtons({3}) == 0x00C0, "back is 0x00C0");
  Check(MouseMaskForButtons({4}) == 0x0300, "forward is 0x0300");
  Check(MouseMaskForButtons({0, 1, 2, 3, 4, 5}) == 0x03F0,
        "every button gives only middle, back and forward");
  Check(kReportableMouseButtonMask == 0x03F0, "the mask limit is 0x03F0");

  Check(MouseButtonVirtualKey(1) == VK_MBUTTON, "middle reads VK_MBUTTON");
  Check(MouseButtonVirtualKey(3) == VK_XBUTTON1, "back reads VK_XBUTTON1");
  Check(MouseButtonVirtualKey(4) == VK_XBUTTON2, "forward reads VK_XBUTTON2");
  Check(MouseButtonVirtualKey(0) == 0 && MouseButtonVirtualKey(2) == 0,
        "left and right have no virtual key here");
  Check(IsReportableMouseButton(1) && IsReportableMouseButton(3) &&
            IsReportableMouseButton(4) && !IsReportableMouseButton(0) &&
            !IsReportableMouseButton(2) && !IsReportableMouseButton(5),
        "only 1, 3 and 4 are reportable");

  const USHORT kLeftRightWheel =
      RI_MOUSE_LEFT_BUTTON_DOWN | RI_MOUSE_LEFT_BUTTON_UP |
      RI_MOUSE_RIGHT_BUTTON_DOWN | RI_MOUSE_RIGHT_BUTTON_UP | RI_MOUSE_WHEEL |
      RI_MOUSE_HWHEEL;
  Check(Decode(kLeftRightWheel, 0xFFFFFFFFu).empty(),
        "left, right and wheel never decode, even with a full mask");
  Check(Decode(RI_MOUSE_MIDDLE_BUTTON_DOWN | RI_MOUSE_MIDDLE_BUTTON_UP,
               0x0030) == Transitions{{1, true}, {1, false}},
        "down and up in one report give down then up");
  Check(Decode(RI_MOUSE_BUTTON_5_DOWN | RI_MOUSE_MIDDLE_BUTTON_UP |
                   RI_MOUSE_BUTTON_4_DOWN,
               0x03F0) == Transitions{{1, false}, {3, true}, {4, true}},
        "transitions come out in button order");
  Check(Decode(RI_MOUSE_BUTTON_4_DOWN, MouseMaskForButtons({1})).empty(),
        "a button outside the mask is dropped");

  // Every one of the 4096 flag words against every mask a filter can make.
  const std::vector<std::set<int>> filters = {
      {}, {0}, {1}, {2}, {3}, {4}, {0, 2}, {1, 3}, {1, 4}, {3, 4}, {0, 1, 2, 3, 4}};
  const std::map<int, std::pair<unsigned, unsigned>> flag_of = {
      {1, {0x0010, 0x0020}}, {3, {0x0040, 0x0080}}, {4, {0x0100, 0x0200}}};
  bool all_ok = true;
  for (const std::set<int>& filter : filters) {
    const unsigned mask = MouseMaskForButtons(filter);
    for (unsigned word = 0; word <= 0x0FFF; ++word) {
      const Transitions got = Decode(static_cast<USHORT>(word), mask);
      Transitions want;
      for (int button : {1, 3, 4}) {
        if (filter.count(button) == 0) {
          continue;
        }
        if ((word & flag_of.at(button).first) != 0) {
          want.emplace_back(button, true);
        }
        if ((word & flag_of.at(button).second) != 0) {
          want.emplace_back(button, false);
        }
      }
      all_ok = all_ok && got == want;
    }
  }
  Check(all_ok, "the decode matches the table for every flag word and mask");
}

// (b) Which mask the listener gets, and the setFilter reply.
void MouseFilterReplies() {
  ResetPlatform();
  MouseLog log;
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1),
                    std::make_unique<FakeMouseListener>(&log));

  Check(MouseFilter({}, {}) == "off", "no buttons before start: 'off'");
  Check(MouseFilter({}, {4}) == "idle", "buttons before start: 'idle'");
  Check(log.starts == 0, "buttons before start do not start the listener");

  StartListener();
  Check(log.starts == 0, "start() alone does not start the mouse listener");

  Check(MouseFilter({}, {0, 2}) == "off", "only left and right: 'off'");
  Check(log.starts == 0, "left and right never start the listener");

  Check(MouseFilter({}, {0, 2, 1}) == "ok", "middle after start: 'ok'");
  Check(log.starts == 1 && log.masks.back() == 0x0030,
        "the listener gets the middle-only mask");

  Check(MouseFilter({}, {1, 4}) == "ok", "a wider filter: 'ok'");
  Check(log.starts == 1 && log.masks.back() == 0x0330,
        "a running listener gets the new mask, not a second start");
}

// (c) A refused mouse listener does not touch the keyboard.
void MouseListenerRefused() {
  ResetPlatform();
  MouseLog log;
  log.start_result = false;
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1),
                    std::make_unique<FakeMouseListener>(&log));
  MouseFilter({kScanV}, {});
  StartListener();
  Check(MouseFilter({kScanV}, {3}) == "failed", "a refused start: 'failed'");
  Check(log.starts == 1, "the refused start was tried once");
  Check(MouseFilter({kScanV}, {3}) == "failed" && log.starts == 1,
        "the same buttons after a failure are not retried");
  Check(MouseFilter({kScanV, 0x1E}, {3}) == "failed" && log.starts == 1,
        "an unrelated filter change does not retry either");
  Check(MouseFilter({kScanV}, {3, 4}) == "failed" && log.starts == 2,
        "a different button set is tried again");

  Key(input, Device(1), kScanV, false, kVkV, true);
  Check(Count("onKey") == 1 && Flag(LastOnKey(), "down"),
        "keys still report after the mouse listener failed");

  MouseReport(input, Device(2), RI_MOUSE_BUTTON_4_DOWN);
  Check(Count("onMouse") == 0, "a failed listener's buttons decode to nothing");

  MouseFilter({kScanV}, {});
  Check(MouseFilter({kScanV}, {3, 4}) == "failed" && log.starts == 3,
        "after the buttons left the filter, they are tried again");
  CallFromDart("stop", flutter::EncodableValue());
  StartListener();
  Check(MouseFilter({kScanV}, {3, 4}) == "failed" && log.starts == 4,
        "after stop() and start(), they are tried again");
}

// (d) (g) (j) Press, repeat, modifiers and the watchdog.
void MouseHoldAndWatchdog() {
  ResetPlatform();
  MouseLog log;
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1),
                    std::make_unique<FakeMouseListener>(&log));
  StartListener();
  MouseFilter({}, {3});
  HANDLE mouse = Device(2);

  Key(input, Device(1), kScanCtrl, false, VK_LCONTROL, true);
  MouseReport(input, mouse, RI_MOUSE_BUTTON_4_DOWN);
  Check(OnMouseEvents() == Transitions{{3, true}}, "Mouse 4 down is reported");
  Check(Flag(LastOnMouse(), "ctrl") && !Flag(LastOnMouse(), "shift") &&
            !Flag(LastOnMouse(), "alt") && !Flag(LastOnMouse(), "meta"),
        "onMouse carries the modifiers that are down");

  MouseReport(input, mouse, RI_MOUSE_BUTTON_4_DOWN);
  Check(OnMouseEvents().size() == 1, "a repeated down is not re-reported");

  // The button-up is lost: only the live state shows the button up.
  g_async_down[VK_XBUTTON1] = false;
  WatchdogTick(input);
  Check(OnMouseEvents().size() == 1, "one up read does not release");
  WatchdogTick(input);
  Check(OnMouseEvents() == Transitions{{3, true}, {3, false}},
        "two up reads release exactly once");
  WatchdogTick(input);
  MouseReport(input, mouse, RI_MOUSE_BUTTON_4_UP);
  Check(OnMouseEvents().size() == 2, "the late button-up posts nothing");
}

// A held button alone arms the watchdog, so a lost button-up is polled
// even while no key is held; the last release disarms it.
void MouseHoldArmsWatchdog() {
  ResetPlatform();
  MouseLog log;
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1),
                    std::make_unique<FakeMouseListener>(&log));
  StartListener();
  MouseFilter({}, {3});
  HANDLE mouse = Device(2);
  Check(!g_watchdog_armed, "nothing held: the watchdog is not armed");

  MouseReport(input, mouse, RI_MOUSE_BUTTON_4_DOWN);
  Check(OnMouseEvents() == Transitions{{3, true}}, "Mouse 4 down is reported");
  Check(g_watchdog_armed, "a held button alone arms the watchdog");

  MouseReport(input, mouse, RI_MOUSE_BUTTON_4_UP);
  Check(!g_watchdog_armed, "the button-up disarms the watchdog");

  // The same for a key, with no button held.
  MouseFilter({kScanV}, {3});
  Key(input, Device(1), kScanV, false, kVkV, true);
  Check(g_watchdog_armed, "a held key arms the watchdog");
  Key(input, Device(1), kScanV, false, kVkV, false);
  Check(!g_watchdog_armed, "the key-up disarms the watchdog");
}

// (e) (i) Device removal.
void MouseDeviceRemoved() {
  ResetPlatform();
  MouseLog log;
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1),
                    std::make_unique<FakeMouseListener>(&log));
  StartListener();
  MouseFilter({kScanV}, {1, 3, 4});
  HANDLE a = Device(1);
  HANDLE b = Device(2);

  Key(input, a, kScanV, false, kVkV, true);
  MouseReport(input, a, RI_MOUSE_MIDDLE_BUTTON_DOWN);
  MouseReport(input, b, RI_MOUSE_BUTTON_4_DOWN);
  MouseReport(input, nullptr, RI_MOUSE_BUTTON_5_DOWN);  // Injected.
  Check(OnMouseEvents().size() == 3, "three buttons held");

  input.HandleMessage(kPartyMouseDeviceRemovedMessage, 0,
                      reinterpret_cast<LPARAM>(a));
  Check(OnMouseEvents() ==
            Transitions{{1, true}, {3, true}, {4, true}, {1, false}},
        "removing device A releases only A's button");
  Check(Count("onKey") == 2 && !Flag(LastOnKey(), "down"),
        "removing device A releases A's key");
  Check(Count("onReleaseAll") == 0, "a mouse removal never releases all");

  input.HandleMessage(kPartyMouseDeviceRemovedMessage, 0, 0);
  Check(OnMouseEvents().size() == 4,
        "an injected hold survives a device removal");

  MouseReport(input, b, RI_MOUSE_BUTTON_4_UP);
  MouseReport(input, nullptr, RI_MOUSE_BUTTON_5_UP);
  Check(OnMouseEvents().size() == 6, "the other holds still release normally");
}

// (f) Lock, suspend and the desktop switch release every button.
void MouseReleaseAll() {
  struct Case {
    const char* name;
    void (*fire)(GlobalInput&);
  };
  const Case cases[] = {
      {"lock",
       [](GlobalInput& input) {
         input.HandleMessage(WM_WTSSESSION_CHANGE, WTS_SESSION_LOCK, 0);
       }},
      {"suspend",
       [](GlobalInput& input) {
         input.HandleMessage(WM_POWERBROADCAST, PBT_APMSUSPEND, 0);
       }},
      {"desktop switch",
       [](GlobalInput&) {
         g_desktop_switch_proc(nullptr, EVENT_SYSTEM_DESKTOPSWITCH, nullptr, 0,
                               0, 0, 0);
       }},
  };
  for (const Case& test : cases) {
    ResetPlatform();
    MouseLog log;
    GlobalInput input(nullptr, reinterpret_cast<HWND>(1),
                      std::make_unique<FakeMouseListener>(&log));
    StartListener();
    MouseFilter({}, {1});
    MouseReport(input, Device(2), RI_MOUSE_MIDDLE_BUTTON_DOWN);
    test.fire(input);
    const std::string what = std::string(test.name) + " fires onReleaseAll";
    Check(Count("onReleaseAll") == 1, what.c_str());
    MouseReport(input, Device(2), RI_MOUSE_MIDDLE_BUTTON_UP);
    const std::string after =
        std::string("after ") + test.name + ", the button-up posts nothing";
    Check(OnMouseEvents() == Transitions{{1, true}}, after.c_str());
  }
}

// (h) (k) Stopping, and a narrower filter.
void MouseStopAndShrink() {
  ResetPlatform();
  MouseLog log;
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1),
                    std::make_unique<FakeMouseListener>(&log));
  StartListener();
  MouseFilter({}, {1, 4});
  Check(log.running, "the listener runs");

  // The filter shrinks to the middle button; a report posted before that
  // still carries Mouse 5.
  MouseFilter({}, {1});
  MouseReport(input, Device(2), RI_MOUSE_BUTTON_5_DOWN);
  Check(Count("onMouse") == 0, "a report after the mask shrank is ignored");

  Check(MouseFilter({kScanV}, {}) == "off", "a filter without buttons: 'off'");
  Check(!log.running && log.stops == 1,
        "a filter without buttons stops the listener");
  MouseReport(input, Device(2), RI_MOUSE_MIDDLE_BUTTON_DOWN);
  Check(Count("onMouse") == 0, "a stopped listener's report is ignored");

  MouseFilter({}, {1});
  Check(log.running && log.starts == 2, "buttons again restart the listener");
  CallFromDart("stop", flutter::EncodableValue());
  Check(!log.running && log.stops == 2, "stop() stops the listener");
  MouseReport(input, Device(2), RI_MOUSE_MIDDLE_BUTTON_DOWN);
  Check(Count("onMouse") == 0, "nothing is reported after stop()");
}

// (l) No listener at all.
void MouseWithoutListener() {
  ResetPlatform();
  GlobalInput input(nullptr, reinterpret_cast<HWND>(1));
  StartListener();
  Check(MouseFilter({}, {1}) == "failed",
        "without a mouse listener a button request replies 'failed'");
  Check(MouseFilter({}, {}) == "off", "and no buttons still reply 'off'");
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
HWND GetForegroundWindow() { return reinterpret_cast<HWND>(2); }
DWORD GetWindowThreadProcessId(HWND, DWORD*) { return 7; }
int ToUnicodeEx(UINT virtual_key, UINT, const BYTE* state, wchar_t* buffer,
                int, UINT flags, HKL) {
  const bool alt_gr = (state[VK_CONTROL] & 0x80) && (state[VK_MENU] & 0x80);
  // Bit 2: the keyboard state (a pending dead key) must stay untouched.
  if (virtual_key != 'Q' || !alt_gr || (flags & 4) == 0) {
    return 0;
  }
  buffer[0] = g_alt_gr_char;
  return g_alt_gr_q;
}
UINT_PTR SetTimer(HWND, UINT_PTR id, UINT, TIMERPROC) {
  if (id == 0x50A7) {
    g_watchdog_armed = true;
  }
  return id;
}
BOOL KillTimer(HWND, UINT_PTR id) {
  if (id == 0x50A7) {
    g_watchdog_armed = false;
  }
  return 1;
}
HWINEVENTHOOK SetWinEventHook(DWORD, DWORD, void*, WINEVENTPROC proc, DWORD,
                              DWORD, DWORD) {
  g_desktop_switch_proc = proc;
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
  AltGrTypesCharacter();
  MouseDecodeTable();
  MouseFilterReplies();
  MouseListenerRefused();
  MouseHoldAndWatchdog();
  MouseHoldArmsWatchdog();
  MouseDeviceRemoved();
  MouseReleaseAll();
  MouseStopAndShrink();
  MouseWithoutListener();
  if (g_failures == 0) {
    std::printf("all checks passed\n");
  }
  return g_failures == 0 ? 0 : 1;
}
