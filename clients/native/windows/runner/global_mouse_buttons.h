#ifndef RUNNER_GLOBAL_MOUSE_BUTTONS_H_
#define RUNNER_GLOBAL_MOUSE_BUTTONS_H_

#include <windows.h>

#include <set>
#include <vector>

// Party: the pure part of reading mouse buttons system-wide. Header-only and
// free of Win32 calls (constants only), so the native test harness can check
// it table by table on any host.
//
// Buttons use DOM numbering, the same as StoredKeybindCombo.mouseButton in
// Dart. Only the middle button and the two side buttons can ever be
// reported: left, right and the wheels have no entry here, so no filter and
// no mask can let them through.

constexpr int kMouseButtonMiddle = 1;
constexpr int kMouseButtonBack = 3;     // XButton1, "Mouse 4".
constexpr int kMouseButtonForward = 4;  // XButton2, "Mouse 5".

// The Raw Input button flags of one reportable button.
struct MouseButtonFlags {
  int button;
  unsigned down;
  unsigned up;
};

// In button order, so decoded transitions come out in button order.
constexpr MouseButtonFlags kReportableMouseButtonFlags[] = {
    {kMouseButtonMiddle, RI_MOUSE_MIDDLE_BUTTON_DOWN,
     RI_MOUSE_MIDDLE_BUTTON_UP},
    {kMouseButtonBack, RI_MOUSE_BUTTON_4_DOWN, RI_MOUSE_BUTTON_4_UP},
    {kMouseButtonForward, RI_MOUSE_BUTTON_5_DOWN, RI_MOUSE_BUTTON_5_UP},
};

// Every flag a mask may hold: middle, X1 and X2 down and up (0x0010 to
// 0x0200). Left and right (0x0001 to 0x000F) and the wheels (0x0400,
// 0x0800) are outside it.
constexpr unsigned kReportableMouseButtonMask =
    RI_MOUSE_MIDDLE_BUTTON_DOWN | RI_MOUSE_MIDDLE_BUTTON_UP |
    RI_MOUSE_BUTTON_4_DOWN | RI_MOUSE_BUTTON_4_UP | RI_MOUSE_BUTTON_5_DOWN |
    RI_MOUSE_BUTTON_5_UP;

// Whether [button] is one that may be reported at all.
inline bool IsReportableMouseButton(int button) {
  for (const MouseButtonFlags& entry : kReportableMouseButtonFlags) {
    if (entry.button == button) {
      return true;
    }
  }
  return false;
}

// The Raw Input flag mask for [buttons]; unknown buttons add nothing.
inline unsigned MouseMaskForButtons(const std::set<int>& buttons) {
  unsigned mask = 0;
  for (const MouseButtonFlags& entry : kReportableMouseButtonFlags) {
    if (buttons.count(entry.button) != 0) {
      mask |= entry.down | entry.up;
    }
  }
  return mask & kReportableMouseButtonMask;
}

struct MouseButtonTransition {
  int button;
  bool down;
};

// The button transitions in one Raw Input report's usButtonFlags that
// [mask] lets through, in button order. When one report carries both the
// down and the up of a button, the down comes first.
inline std::vector<MouseButtonTransition> DecodeMouseButtonFlags(
    USHORT flags, unsigned mask) {
  const unsigned live =
      static_cast<unsigned>(flags) & mask & kReportableMouseButtonMask;
  std::vector<MouseButtonTransition> transitions;
  if (live == 0) {
    return transitions;
  }
  for (const MouseButtonFlags& entry : kReportableMouseButtonFlags) {
    if ((live & entry.down) != 0) {
      transitions.push_back(MouseButtonTransition{entry.button, true});
    }
    if ((live & entry.up) != 0) {
      transitions.push_back(MouseButtonTransition{entry.button, false});
    }
  }
  return transitions;
}

// The virtual key that reads [button]'s live state; 0 for other buttons.
inline UINT MouseButtonVirtualKey(int button) {
  switch (button) {
    case kMouseButtonMiddle:
      return VK_MBUTTON;
    case kMouseButtonBack:
      return VK_XBUTTON1;
    case kMouseButtonForward:
      return VK_XBUTTON2;
    default:
      return 0;
  }
}

#endif
