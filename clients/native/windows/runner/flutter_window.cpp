#include "flutter_window.h"

#include <algorithm>
#include <optional>
#include <string>
#include <vector>

#include "flutter/generated_plugin_registrant.h"
#include "global_mouse_thread.h"
#include "uipi_message_filter.h"

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  taskbar_badge_ = std::make_unique<TaskbarBadge>(
      flutter_controller_->engine()->messenger(), GetHandle());
  // Party: the mouse listener is only started when the player opts in.
  global_input_ = std::make_unique<GlobalInput>(
      flutter_controller_->engine()->messenger(), GetHandle(),
      std::make_unique<GlobalMouseThread>());
  default_audio_output_ = std::make_unique<DefaultAudioOutput>(
      flutter_controller_->engine()->messenger(), GetHandle());
  // Party (w10-spoken-roster): starts no voice until something is said.
  party_speech_ = std::make_unique<PartySpeech>(
      flutter_controller_->engine()->messenger(), GetHandle());

  // When Party runs as administrator, let the link hand-off, tray and taskbar
  // messages from lower-integrity senders through (see uipi_message_filter.h).
  AllowLowerIntegrityMessages(GetHandle());

  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  const std::vector<std::string>& arguments =
      project_.dart_entrypoint_arguments();
  const bool launched_at_login =
      std::find(arguments.begin(), arguments.end(), "--autostart") !=
      arguments.end();
  flutter_controller_->engine()->SetNextFrameCallback([this,
                                                       launched_at_login]() {
    if (!launched_at_login) {
      this->Show();
    }
  });

  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::OnDestroy() {
  // Party (w10-spoken-roster): falls silent while the messenger lives.
  party_speech_ = nullptr;
  // Party: unregisters the Core Audio callback while the messenger lives.
  default_audio_output_ = nullptr;
  global_input_ = nullptr;
  taskbar_badge_ = nullptr;
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  if (taskbar_badge_) {
    taskbar_badge_->HandleMessage(message);
  }
  if (global_input_) {
    global_input_->HandleMessage(message, wparam, lparam);
  }
  if (default_audio_output_) {
    default_audio_output_->HandleMessage(message);
  }
  // Party (w10-spoken-roster): the end of an announcement.
  if (party_speech_) {
    party_speech_->HandleMessage(message);
  }
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
