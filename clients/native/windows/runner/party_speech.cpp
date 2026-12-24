#include "party_speech.h"

#include <flutter/standard_method_codec.h>

#include <algorithm>
#include <optional>
#include <string>
#include <variant>

#include "utils.h"

namespace {

// Far more than one announcement; anything longer is refused.
constexpr size_t kMaxTextUnits = 512;

constexpr int64_t kMinRate = -10;
constexpr int64_t kMaxRate = 10;
constexpr int64_t kMaxVolume = 100;

// The text contains names other people chose, so it must never be read as
// SAPI's XML markup.
constexpr DWORD kSpeakFlags = static_cast<DWORD>(SPF_ASYNC) |
                              static_cast<DWORD>(SPF_IS_NOT_XML) |
                              static_cast<DWORD>(SPF_PURGEBEFORESPEAK);
constexpr DWORD kPurgeFlags = static_cast<DWORD>(SPF_ASYNC) |
                              static_cast<DWORD>(SPF_PURGEBEFORESPEAK);

const flutter::EncodableValue* FindArgument(const flutter::EncodableMap& map,
                                            const char* key) {
  const auto it = map.find(flutter::EncodableValue(key));
  return it == map.end() ? nullptr : &it->second;
}

// Dart sends a small int as int32 and a large one as int64.
std::optional<int64_t> ReadInt(const flutter::EncodableMap& map,
                               const char* key) {
  const flutter::EncodableValue* value = FindArgument(map, key);
  if (value == nullptr) {
    return std::nullopt;
  }
  if (const auto* narrow = std::get_if<int32_t>(value)) {
    return static_cast<int64_t>(*narrow);
  }
  if (const auto* wide = std::get_if<int64_t>(value)) {
    return *wide;
  }
  return std::nullopt;
}

}  // namespace

PartySpeech::PartySpeech(flutter::BinaryMessenger* messenger, HWND window)
    : window_(window) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "party/speech", &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<flutter::EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
                 result) {
        if (call.method_name() == "speak") {
          result->Success(flutter::EncodableValue(Speak(call.arguments())));
          return;
        }
        if (call.method_name() == "stop") {
          Stop();
          result->Success();
          return;
        }
        result->NotImplemented();
      });
}

PartySpeech::~PartySpeech() {
  ReleaseVoice();
  channel_->SetMethodCallHandler(nullptr);
  channel_ = nullptr;
}

void PartySpeech::HandleMessage(UINT message) {
  if (message != kPartySpeechMessage || !voice_) {
    return;
  }
  const bool ended = DrainEvents(stream_);
  if (!ended || !speaking_) {
    return;
  }
  speaking_ = false;
  channel_->InvokeMethod(
      "onSpeechEnded",
      std::make_unique<flutter::EncodableValue>(flutter::EncodableMap{
          {flutter::EncodableValue("id"), flutter::EncodableValue(id_)}}));
}

bool PartySpeech::Speak(const flutter::EncodableValue* arguments) {
  const auto* map = arguments == nullptr
                        ? nullptr
                        : std::get_if<flutter::EncodableMap>(arguments);
  if (map == nullptr) {
    return false;
  }
  const std::optional<int64_t> id = ReadInt(*map, "id");
  const std::optional<int64_t> rate = ReadInt(*map, "rate");
  const std::optional<int64_t> volume = ReadInt(*map, "volume");
  const flutter::EncodableValue* text_value = FindArgument(*map, "text");
  const auto* text = text_value == nullptr
                         ? nullptr
                         : std::get_if<std::string>(text_value);
  if (!id || !rate || !volume || text == nullptr) {
    return false;
  }
  const std::wstring wide = Utf8ToWide(*text);
  if (wide.empty() || wide.size() > kMaxTextUnits) {
    return false;
  }
  if (!EnsureVoice()) {
    return false;
  }

  // An end reported for the previous text must not be taken for this one's.
  speaking_ = false;
  DrainEvents(0);

  ULONG stream = 0;
  if (FAILED(voice_->SetRate(
          static_cast<long>(std::clamp(*rate, kMinRate, kMaxRate)))) ||
      FAILED(voice_->SetVolume(static_cast<USHORT>(
          std::clamp(*volume, int64_t{0}, kMaxVolume)))) ||
      FAILED(voice_->Speak(wide.c_str(), kSpeakFlags, &stream))) {
    // A new voice next time: this one may hold a device that is gone.
    ReleaseVoice();
    return false;
  }
  stream_ = stream;
  id_ = *id;
  speaking_ = true;
  return true;
}

void PartySpeech::Stop() {
  speaking_ = false;
  if (voice_) {
    voice_->Speak(nullptr, kPurgeFlags, nullptr);
  }
}

bool PartySpeech::EnsureVoice() {
  if (voice_) {
    return true;
  }
  Microsoft::WRL::ComPtr<ISpVoice> voice;
  if (FAILED(::CoCreateInstance(__uuidof(SpVoice), nullptr, CLSCTX_ALL,
                                IID_PPV_ARGS(&voice))) ||
      !voice) {
    return false;
  }
  const ULONGLONG interest = SPFEI(SPEI_END_INPUT_STREAM);
  if (FAILED(voice->SetNotifyWindowMessage(window_, kPartySpeechMessage, 0,
                                           0)) ||
      FAILED(voice->SetInterest(interest, interest))) {
    voice->SetNotifySink(nullptr);
    return false;
  }
  voice_ = voice;
  return true;
}

void PartySpeech::ReleaseVoice() {
  speaking_ = false;
  if (!voice_) {
    return;
  }
  voice_->Speak(nullptr, kPurgeFlags, nullptr);
  voice_->SetNotifySink(nullptr);
  voice_.Reset();
}

bool PartySpeech::DrainEvents(ULONG stream) {
  bool ended = false;
  SPEVENT event = {};
  ULONG fetched = 0;
  // Only the end of a stream is asked for, and it carries nothing to free.
  while (SUCCEEDED(voice_->GetEvents(1, &event, &fetched)) && fetched == 1) {
    if (event.eEventId == SPEI_END_INPUT_STREAM &&
        event.ulStreamNum == stream) {
      ended = true;
    }
  }
  return ended;
}
