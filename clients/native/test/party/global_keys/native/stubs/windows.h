// Test stub: only the Win32 surface windows/runner/global_input.cpp and the
// header-only global_mouse_buttons.h use, so their logic can be compiled and
// run on any host. Behaviour comes from global_input_harness.cpp, which
// defines the functions declared here.
#ifndef PARTY_TEST_STUB_WINDOWS_H_
#define PARTY_TEST_STUB_WINDOWS_H_

#include <cstdint>

#define CALLBACK
#define FALSE 0

using BOOL = int;
using BYTE = unsigned char;
using SHORT = short;
using USHORT = unsigned short;
using UINT = unsigned int;
using LONG = long;
using ULONG = unsigned long;
using DWORD = unsigned long;
using UINT_PTR = std::uintptr_t;
using WPARAM = std::uintptr_t;
using LPARAM = std::intptr_t;
using HANDLE = void*;
using HWND = struct HWND__*;
using HKL = struct HKL__*;
using HRAWINPUT = struct HRAWINPUT__*;
using HWINEVENTHOOK = struct HWINEVENTHOOK__*;
using TIMERPROC = void*;
using WINEVENTPROC = void(CALLBACK*)(HWINEVENTHOOK, DWORD, HWND, LONG, LONG,
                                     DWORD, DWORD);

constexpr UINT WM_TIMER = 0x0113;
constexpr UINT WM_INPUT_DEVICE_CHANGE = 0x00FE;
constexpr UINT WM_INPUT = 0x00FF;
constexpr UINT WM_POWERBROADCAST = 0x0218;
constexpr UINT WM_WTSSESSION_CHANGE = 0x02B1;
constexpr UINT WM_APP = 0x8000;
constexpr WPARAM GIDC_ARRIVAL = 1;
constexpr WPARAM GIDC_REMOVAL = 2;
constexpr WPARAM PBT_APMSUSPEND = 0x0004;

constexpr DWORD RIDEV_REMOVE = 0x00000001;
constexpr DWORD RIDEV_INPUTSINK = 0x00000100;
constexpr DWORD RIDEV_DEVNOTIFY = 0x00002000;
constexpr UINT RID_INPUT = 0x10000003;
constexpr DWORD RIM_TYPEKEYBOARD = 1;
constexpr USHORT RI_KEY_BREAK = 1;
constexpr USHORT RI_KEY_E0 = 2;
constexpr USHORT RI_KEY_E1 = 4;
constexpr USHORT KEYBOARD_OVERRUN_MAKE_CODE = 0xFF;

constexpr USHORT RI_MOUSE_LEFT_BUTTON_DOWN = 0x0001;
constexpr USHORT RI_MOUSE_LEFT_BUTTON_UP = 0x0002;
constexpr USHORT RI_MOUSE_RIGHT_BUTTON_DOWN = 0x0004;
constexpr USHORT RI_MOUSE_RIGHT_BUTTON_UP = 0x0008;
constexpr USHORT RI_MOUSE_MIDDLE_BUTTON_DOWN = 0x0010;
constexpr USHORT RI_MOUSE_MIDDLE_BUTTON_UP = 0x0020;
constexpr USHORT RI_MOUSE_BUTTON_4_DOWN = 0x0040;
constexpr USHORT RI_MOUSE_BUTTON_4_UP = 0x0080;
constexpr USHORT RI_MOUSE_BUTTON_5_DOWN = 0x0100;
constexpr USHORT RI_MOUSE_BUTTON_5_UP = 0x0200;
constexpr USHORT RI_MOUSE_WHEEL = 0x0400;
constexpr USHORT RI_MOUSE_HWHEEL = 0x0800;

constexpr UINT MAPVK_VSC_TO_VK_EX = 3;
constexpr UINT MAPVK_VK_TO_VSC_EX = 4;

constexpr DWORD EVENT_SYSTEM_DESKTOPSWITCH = 0x0020;
constexpr DWORD WINEVENT_OUTOFCONTEXT = 0x0000;

constexpr int VK_MBUTTON = 0x04;
constexpr int VK_XBUTTON1 = 0x05;
constexpr int VK_XBUTTON2 = 0x06;
constexpr int VK_CLEAR = 0x0C;
constexpr int VK_SHIFT = 0x10;
constexpr int VK_CONTROL = 0x11;
constexpr int VK_MENU = 0x12;
constexpr int VK_PAUSE = 0x13;
constexpr int VK_PRIOR = 0x21;
constexpr int VK_NEXT = 0x22;
constexpr int VK_END = 0x23;
constexpr int VK_HOME = 0x24;
constexpr int VK_LEFT = 0x25;
constexpr int VK_UP = 0x26;
constexpr int VK_RIGHT = 0x27;
constexpr int VK_DOWN = 0x28;
constexpr int VK_INSERT = 0x2D;
constexpr int VK_DELETE = 0x2E;
constexpr int VK_LWIN = 0x5B;
constexpr int VK_RWIN = 0x5C;
constexpr int VK_NUMPAD0 = 0x60;
constexpr int VK_NUMPAD1 = 0x61;
constexpr int VK_NUMPAD2 = 0x62;
constexpr int VK_NUMPAD3 = 0x63;
constexpr int VK_NUMPAD4 = 0x64;
constexpr int VK_NUMPAD5 = 0x65;
constexpr int VK_NUMPAD6 = 0x66;
constexpr int VK_NUMPAD7 = 0x67;
constexpr int VK_NUMPAD8 = 0x68;
constexpr int VK_NUMPAD9 = 0x69;
constexpr int VK_DECIMAL = 0x6E;
constexpr int VK_NUMLOCK = 0x90;
constexpr int VK_LSHIFT = 0xA0;
constexpr int VK_RSHIFT = 0xA1;
constexpr int VK_LCONTROL = 0xA2;
constexpr int VK_RCONTROL = 0xA3;
constexpr int VK_LMENU = 0xA4;
constexpr int VK_RMENU = 0xA5;

struct RAWINPUTDEVICE {
  USHORT usUsagePage;
  USHORT usUsage;
  DWORD dwFlags;
  HWND hwndTarget;
};

struct RAWINPUTHEADER {
  DWORD dwType;
  DWORD dwSize;
  HANDLE hDevice;
  WPARAM wParam;
};

struct RAWKEYBOARD {
  USHORT MakeCode;
  USHORT Flags;
  USHORT Reserved;
  USHORT VKey;
  UINT Message;
  ULONG ExtraInformation;
};

struct RAWINPUT {
  RAWINPUTHEADER header;
  union {
    RAWKEYBOARD keyboard;
  } data;
};

SHORT GetAsyncKeyState(int virtual_key);
BOOL RegisterRawInputDevices(const RAWINPUTDEVICE* devices, UINT count,
                             UINT size);
UINT GetRegisteredRawInputDevices(RAWINPUTDEVICE* devices, UINT* count,
                                  UINT size);
UINT GetRawInputData(HRAWINPUT handle, UINT command, void* data, UINT* size,
                     UINT header_size);
UINT MapVirtualKeyW(UINT code, UINT map_type);
UINT MapVirtualKeyExW(UINT code, UINT map_type, HKL layout);
HKL GetKeyboardLayout(DWORD thread);
HWND GetForegroundWindow();
DWORD GetWindowThreadProcessId(HWND window, DWORD* process);
int ToUnicodeEx(UINT virtual_key, UINT scan_code, const BYTE* state,
                wchar_t* buffer, int size, UINT flags, HKL layout);
UINT_PTR SetTimer(HWND window, UINT_PTR id, UINT elapse, TIMERPROC proc);
BOOL KillTimer(HWND window, UINT_PTR id);
HWINEVENTHOOK SetWinEventHook(DWORD event_min, DWORD event_max, void* module,
                              WINEVENTPROC proc, DWORD process, DWORD thread,
                              DWORD flags);
BOOL UnhookWinEvent(HWINEVENTHOOK hook);

#endif
