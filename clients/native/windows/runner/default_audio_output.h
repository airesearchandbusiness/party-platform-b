#ifndef RUNNER_DEFAULT_AUDIO_OUTPUT_H_
#define RUNNER_DEFAULT_AUDIO_OUTPUT_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>
// After windows.h, which it needs.
#include <mmdeviceapi.h>
#include <wrl/client.h>

#include <memory>

// Posted to the main window when Windows changes its default playback device
// (Party). The runner's other private WM_APP ids are WM_APP + 0x51
// (party_speech.h), WM_APP + 0x50A and 0x50B (global_input.h) and
// WM_APP + 0x50C (global_mouse_thread.cpp), and the passkeys plugin uses
// WM_APP + 0x431; keep new ones distinct from all of them.
constexpr UINT kDefaultAudioOutputChangedMessage = WM_APP + 0x50;

class DefaultAudioOutputNotificationClient;

// The Windows default playback device for Party's "Default" output.
//
// Channel 'party/default_audio_output':
//   getDefaultOutputId() -> String endpoint id (eRender, eConsole) | null
// Calls into Dart:
//   onDefaultOutputChanged()  (no payload)
//
// Core Audio calls the notification client on its own thread; the client
// only posts kDefaultAudioOutputChangedMessage to the window, and Dart is
// called from HandleMessage on the platform thread. Any failure only turns
// the feature off: getDefaultOutputId answers null and no event is sent.
class DefaultAudioOutput {
 public:
  DefaultAudioOutput(flutter::BinaryMessenger* messenger, HWND window);
  ~DefaultAudioOutput();

  DefaultAudioOutput(const DefaultAudioOutput&) = delete;
  DefaultAudioOutput& operator=(const DefaultAudioOutput&) = delete;

  // Called for every top-level window message; never consumes it.
  void HandleMessage(UINT message);

 private:
  flutter::EncodableValue ReadDefaultOutputId();

  HWND window_;
  Microsoft::WRL::ComPtr<IMMDeviceEnumerator> enumerator_;
  // Owned through COM reference counting; registered while non-null.
  DefaultAudioOutputNotificationClient* client_ = nullptr;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif
