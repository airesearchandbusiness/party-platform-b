#include "global_mouse_thread.h"

#include <chrono>
#include <utility>
#include <vector>

#include "global_mouse_buttons.h"

namespace {

constexpr wchar_t kWindowClassName[] = L"PartyGlobalMouseButtons";
// Private to the worker window: asks the worker to clean up and exit.
constexpr UINT kQuitMessage = WM_APP + 0x50C;
constexpr auto kStartTimeout = std::chrono::seconds(1);

constexpr USHORT kUsagePageGeneric = 0x01;
constexpr USHORT kUsageMouse = 0x02;

void RemoveMouseRegistration() {
  RAWINPUTDEVICE remove = {};
  remove.usUsagePage = kUsagePageGeneric;
  remove.usUsage = kUsageMouse;
  remove.dwFlags = RIDEV_REMOVE;
  remove.hwndTarget = nullptr;
  ::RegisterRawInputDevices(&remove, 1, sizeof(remove));
}

// Raw Input registration is per process and per usage, so a later
// registration elsewhere in the process would replace ours: check what is
// actually registered, as GlobalInput::Start does for the keyboard.
bool IsRegisteredFor(HWND window) {
  UINT count = 0;
  if (::GetRegisteredRawInputDevices(nullptr, &count,
                                     sizeof(RAWINPUTDEVICE)) != 0 ||
      count == 0) {
    return false;
  }
  std::vector<RAWINPUTDEVICE> devices(count);
  const UINT read = ::GetRegisteredRawInputDevices(devices.data(), &count,
                                                   sizeof(RAWINPUTDEVICE));
  if (read == static_cast<UINT>(-1)) {
    return false;
  }
  for (UINT i = 0; i < read; ++i) {
    const RAWINPUTDEVICE& entry = devices[i];
    if (entry.usUsagePage == kUsagePageGeneric &&
        entry.usUsage == kUsageMouse && entry.hwndTarget == window &&
        (entry.dwFlags & RIDEV_INPUTSINK) != 0) {
      return true;
    }
  }
  return false;
}

}  // namespace

GlobalMouseThread::~GlobalMouseThread() { Stop(); }

bool GlobalMouseThread::Start(HWND notify, unsigned mask) {
  if (thread_.joinable()) {
    SetMask(mask);
    return true;
  }
  stop_requested_.store(false);
  SetMask(mask);
  notify_ = notify;
  std::promise<bool> ready;
  std::future<bool> result = ready.get_future();
  thread_ = std::thread(&GlobalMouseThread::Run, this, std::move(ready));
  if (result.wait_for(kStartTimeout) == std::future_status::ready &&
      result.get()) {
    return true;
  }
  // Refused or no answer in time: the worker removes its registration and
  // exits (it checks stop_requested_ once its window exists), and is joined.
  Stop();
  return false;
}

void GlobalMouseThread::SetMask(unsigned mask) {
  mask_.store(mask & kReportableMouseButtonMask);
}

void GlobalMouseThread::Stop() {
  if (!thread_.joinable()) {
    return;
  }
  stop_requested_.store(true);
  // DestroyWindow must run on the owning thread, so only ask.
  if (HWND window = window_.load()) {
    ::PostMessageW(window, kQuitMessage, 0, 0);
  }
  thread_.join();
  mask_.store(0);
}

void GlobalMouseThread::Run(std::promise<bool> ready) {
  const HINSTANCE instance = ::GetModuleHandleW(nullptr);
  WNDCLASSEXW window_class = {};
  window_class.cbSize = sizeof(window_class);
  window_class.lpfnWndProc = &GlobalMouseThread::WindowProc;
  window_class.hInstance = instance;
  window_class.lpszClassName = kWindowClassName;
  const bool class_registered =
      ::RegisterClassExW(&window_class) != 0 ||
      ::GetLastError() == ERROR_CLASS_ALREADY_EXISTS;

  HWND window = nullptr;
  if (class_registered) {
    window = ::CreateWindowExW(0, kWindowClassName, L"", 0, 0, 0, 0, 0,
                               HWND_MESSAGE, nullptr, instance, this);
  }

  bool registered = false;
  if (window != nullptr) {
    RAWINPUTDEVICE device = {};
    device.usUsagePage = kUsagePageGeneric;
    device.usUsage = kUsageMouse;
    device.dwFlags = RIDEV_INPUTSINK | RIDEV_DEVNOTIFY;
    device.hwndTarget = window;
    registered = ::RegisterRawInputDevices(&device, 1, sizeof(device)) != 0;
  }
  const bool ok = registered && IsRegisteredFor(window);

  if (ok) {
    window_.store(window);
    ready.set_value(true);
    MSG message;
    // A stop requested before window_ was visible to Stop() is seen here.
    while (!stop_requested_.load() &&
           ::GetMessageW(&message, nullptr, 0, 0) > 0) {
      ::DispatchMessageW(&message);
    }
    window_.store(nullptr);
  } else {
    ready.set_value(false);
  }

  if (registered) {
    RemoveMouseRegistration();
  }
  if (window != nullptr) {
    ::DestroyWindow(window);
  }
  if (class_registered) {
    ::UnregisterClassW(kWindowClassName, instance);
  }
}

void GlobalMouseThread::HandleRawInput(HRAWINPUT handle) {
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
      raw.header.dwType != RIM_TYPEMOUSE) {
    return;
  }
  // Motion, left, right and the wheels end here, on this thread.
  const unsigned flags =
      static_cast<unsigned>(raw.data.mouse.usButtonFlags) & mask_.load();
  if (flags == 0) {
    return;
  }
  ::PostMessageW(notify_, kPartyMouseButtonsMessage,
                 static_cast<WPARAM>(flags),
                 reinterpret_cast<LPARAM>(raw.header.hDevice));
}

LRESULT CALLBACK GlobalMouseThread::WindowProc(HWND window, UINT message,
                                               WPARAM wparam,
                                               LPARAM lparam) {
  if (message == WM_NCCREATE) {
    const auto* create = reinterpret_cast<const CREATESTRUCTW*>(lparam);
    ::SetWindowLongPtrW(window, GWLP_USERDATA,
                        reinterpret_cast<LONG_PTR>(create->lpCreateParams));
    return ::DefWindowProcW(window, message, wparam, lparam);
  }
  auto* self = reinterpret_cast<GlobalMouseThread*>(
      ::GetWindowLongPtrW(window, GWLP_USERDATA));
  if (self != nullptr) {
    switch (message) {
      case WM_INPUT:
        self->HandleRawInput(reinterpret_cast<HRAWINPUT>(lparam));
        // DefWindowProc lets the system clean up the input (RIM_INPUT).
        break;
      case WM_INPUT_DEVICE_CHANGE:
        if (wparam == GIDC_REMOVAL) {
          ::PostMessageW(self->notify_, kPartyMouseDeviceRemovedMessage, 0,
                         lparam);
        }
        return 0;
      case kQuitMessage:
        ::PostQuitMessage(0);
        return 0;
    }
  }
  return ::DefWindowProcW(window, message, wparam, lparam);
}
