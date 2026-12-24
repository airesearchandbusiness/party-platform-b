#ifndef RUNNER_FLUTTER_WINDOW_H_
#define RUNNER_FLUTTER_WINDOW_H_

#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>

#include <memory>

#include "default_audio_output.h"
#include "global_input.h"
#include "party_speech.h"
#include "taskbar_badge.h"
#include "win32_window.h"

class FlutterWindow : public Win32Window {
 public:
  explicit FlutterWindow(const flutter::DartProject& project);
  virtual ~FlutterWindow();

 protected:
  bool OnCreate() override;
  void OnDestroy() override;
  LRESULT MessageHandler(HWND window, UINT const message, WPARAM const wparam,
                         LPARAM const lparam) noexcept override;

 private:
  flutter::DartProject project_;

  std::unique_ptr<flutter::FlutterViewController> flutter_controller_;
  std::unique_ptr<TaskbarBadge> taskbar_badge_;
  std::unique_ptr<GlobalInput> global_input_;
  // Party (w4-default-output): the Windows default playback device.
  std::unique_ptr<DefaultAudioOutput> default_audio_output_;
  // Party (w10-spoken-roster): the voice that says who joined or left.
  std::unique_ptr<PartySpeech> party_speech_;
};

#endif
