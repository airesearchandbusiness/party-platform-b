#ifndef RUNNER_PARTY_SPEECH_H_
#define RUNNER_PARTY_SPEECH_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>
// After windows.h, which they need. Not sphelper.h: it uses deprecated APIs,
// which this build treats as errors.
#include <sapi.h>
#include <wrl/client.h>

#include <cstdint>
#include <memory>

// Party (w10-spoken-roster): posted to the main window by the speech API when
// it has events to read. The runner's other private WM_APP ids are
// WM_APP + 0x50 (default_audio_output.h), WM_APP + 0x50A and 0x50B
// (global_input.h) and WM_APP + 0x50C (global_mouse_thread.cpp), and the
// passkeys plugin uses WM_APP + 0x431; keep new ones distinct from all of
// them.
constexpr UINT kPartySpeechMessage = WM_APP + 0x51;

// The Windows voice (SAPI) that says who joined or left the player's call.
//
// Channel 'party/speech':
//   speak {id: int, text: String, rate: int (-10..10), volume: int (0..100)}
//       -> bool started; cuts off what was being said
//   stop -> null
// Calls into Dart:
//   onSpeechEnded {id: int}  (said to the end; never after a stop or a newer
//                             speak)
//
// Everything runs on the platform thread, which main.cpp makes a
// single-threaded apartment. The voice is created on the first speak, uses
// the voice and the output device chosen in Windows, and speaks on a thread
// of its own. Any failure only answers false.
class PartySpeech {
 public:
  PartySpeech(flutter::BinaryMessenger* messenger, HWND window);
  ~PartySpeech();

  PartySpeech(const PartySpeech&) = delete;
  PartySpeech& operator=(const PartySpeech&) = delete;

  // Called for every top-level window message; never consumes it.
  void HandleMessage(UINT message);

 private:
  bool Speak(const flutter::EncodableValue* arguments);
  void Stop();
  bool EnsureVoice();
  void ReleaseVoice();
  // Reads all waiting events; whether one says that `stream` has ended.
  bool DrainEvents(ULONG stream);

  HWND window_;
  Microsoft::WRL::ComPtr<ISpVoice> voice_;
  // What is being said: SAPI's number for it, and Dart's. Valid while
  // speaking_.
  bool speaking_ = false;
  ULONG stream_ = 0;
  int64_t id_ = 0;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif
