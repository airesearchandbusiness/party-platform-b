#include "taskbar_badge.h"

#include <flutter/standard_method_codec.h>

#include <algorithm>
#include <limits>
#include <variant>

#include "resource.h"
#include "utils.h"

namespace {

constexpr int kMaxBadgeIcon = 10;
constexpr int kMaxVoiceOverlay = 4;
constexpr int kUnreadDotBadge = -1;
constexpr int kUnreadDotIcon = 11;
constexpr int kOverlayBaseSize = 16;

const flutter::EncodableValue* FindArgument(const flutter::EncodableMap& map,
                                            const char* key) {
  auto it = map.find(flutter::EncodableValue(key));
  return it == map.end() ? nullptr : &it->second;
}

}  // namespace

TaskbarBadge::TaskbarBadge(flutter::BinaryMessenger* messenger, HWND window)
    : window_(window),
      taskbar_button_created_message_(
          ::RegisterWindowMessageW(L"TaskbarButtonCreated")) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "fluxer_app/desktop_badge",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<flutter::EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
                 result) {
        const std::string& method = call.method_name();
        if (method != "setCount" && method != "setVoiceOverlay") {
          result->NotImplemented();
          return;
        }
        const auto* args =
            std::get_if<flutter::EncodableMap>(call.arguments());
        if (args == nullptr) {
          result->Error("bad_args", "Expected a map");
          return;
        }
        if (method == "setVoiceOverlay") {
          HandleSetVoiceOverlay(*args);
          result->Success();
          return;
        }
        int count = 0;
        if (const auto* value = FindArgument(*args, "count")) {
          if (const auto* count32 = std::get_if<int32_t>(value)) {
            count = *count32;
          } else if (const auto* count64 = std::get_if<int64_t>(value)) {
            count = static_cast<int>(std::clamp<int64_t>(
                *count64, kUnreadDotBadge, std::numeric_limits<int>::max()));
          }
        }
        std::wstring description;
        if (const auto* value = FindArgument(*args, "description")) {
          if (const auto* text = std::get_if<std::string>(value)) {
            description = Utf8ToWide(*text);
          }
        }
        bool dark = false;
        if (const auto* value = FindArgument(*args, "dark")) {
          if (const auto* flag = std::get_if<bool>(value)) {
            dark = *flag;
          }
        }
        SetCount(count, description, dark);
        result->Success();
      });
}

void TaskbarBadge::HandleSetVoiceOverlay(const flutter::EncodableMap& args) {
  int kind = 0;
  if (const auto* value = FindArgument(args, "kind")) {
    if (const auto* kind32 = std::get_if<int32_t>(value)) {
      kind = *kind32;
    } else if (const auto* kind64 = std::get_if<int64_t>(value)) {
      kind = static_cast<int>(
          std::clamp<int64_t>(*kind64, 0, kMaxVoiceOverlay));
    }
  }
  std::wstring description;
  if (const auto* value = FindArgument(args, "description")) {
    if (const auto* text = std::get_if<std::string>(value)) {
      description = Utf8ToWide(*text);
    }
  }
  SetVoiceOverlay(kind, description);
}

TaskbarBadge::~TaskbarBadge() {
  channel_->SetMethodCallHandler(nullptr);
}

void TaskbarBadge::HandleMessage(UINT message) {
  if (message == taskbar_button_created_message_) {
    taskbar_.Reset();
    Apply();
  } else if (message == WM_DPICHANGED && (count_ != 0 || voice_kind_ != 0)) {
    Apply();
  }
}

void TaskbarBadge::SetCount(int count, const std::wstring& description,
                            bool dark) {
  count = std::max(count, kUnreadDotBadge);
  if (count == count_ && description == description_ && dark == dark_) {
    return;
  }
  count_ = count;
  description_ = description;
  dark_ = dark;
  Apply();
}

// Party: a voice overlay (muted, deafened, reconnecting, disconnected; see
// desktopVoiceOverlayWireKind in desktop_voice_indicator.dart) wins over
// the unread badge. The count is kept, so the badge comes back when the
// voice overlay clears.
void TaskbarBadge::SetVoiceOverlay(int kind, const std::wstring& description) {
  if (kind < 0 || kind > kMaxVoiceOverlay) {
    kind = 0;
  }
  if (kind == voice_kind_ && description == voice_description_) {
    return;
  }
  voice_kind_ = kind;
  voice_description_ = description;
  Apply();
}

void TaskbarBadge::Apply() {
  if (!taskbar_) {
    Microsoft::WRL::ComPtr<ITaskbarList3> taskbar;
    if (FAILED(::CoCreateInstance(CLSID_TaskbarList, nullptr,
                                  CLSCTX_INPROC_SERVER,
                                  IID_PPV_ARGS(&taskbar))) ||
        FAILED(taskbar->HrInit())) {
      return;
    }
    taskbar_ = taskbar;
  }
  HICON icon = nullptr;
  const std::wstring* description = &description_;
  if (voice_kind_ != 0) {
    UINT dpi = ::GetDpiForWindow(window_);
    int size = ::MulDiv(kOverlayBaseSize, dpi == 0 ? 96 : dpi, 96);
    icon = static_cast<HICON>(::LoadImageW(
        ::GetModuleHandleW(nullptr),
        MAKEINTRESOURCEW(IDI_VOICE_MUTED + voice_kind_ - 1), IMAGE_ICON, size,
        size, LR_DEFAULTCOLOR));
    description = &voice_description_;
  } else if (count_ != 0) {
    int index = count_ == kUnreadDotBadge ? kUnreadDotIcon
                                          : std::min(count_, kMaxBadgeIcon);
    int first = dark_ ? IDI_BADGE_DARK_1 : IDI_BADGE_1;
    UINT dpi = ::GetDpiForWindow(window_);
    int size = ::MulDiv(kOverlayBaseSize, dpi == 0 ? 96 : dpi, 96);
    icon = static_cast<HICON>(::LoadImageW(
        ::GetModuleHandleW(nullptr),
        MAKEINTRESOURCEW(first + index - 1), IMAGE_ICON, size, size,
        LR_DEFAULTCOLOR));
  }
  taskbar_->SetOverlayIcon(window_, icon,
                           icon == nullptr ? nullptr : description->c_str());
  if (icon != nullptr) {
    ::DestroyIcon(icon);
  }
}
