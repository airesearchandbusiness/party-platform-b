#include "default_audio_output.h"

#include <flutter/standard_method_codec.h>

#include <atomic>
#include <string>

#include "utils.h"

// Reports changes of the default playback device for the console role (what
// Windows shows as the default device in its sound settings). Communication
// role changes and every other notification are ignored.
class DefaultAudioOutputNotificationClient : public IMMNotificationClient {
 public:
  explicit DefaultAudioOutputNotificationClient(HWND window)
      : window_(window) {}

  // Stops posting: called before the client is unregistered, so a callback
  // already running cannot reach a window that is going away.
  void Detach() { window_.store(nullptr); }

  ULONG STDMETHODCALLTYPE AddRef() override { return ++ref_count_; }

  ULONG STDMETHODCALLTYPE Release() override {
    const ULONG count = --ref_count_;
    if (count == 0) {
      delete this;
    }
    return count;
  }

  HRESULT STDMETHODCALLTYPE QueryInterface(REFIID riid,
                                           void** object) override {
    if (object == nullptr) {
      return E_POINTER;
    }
    if (riid == __uuidof(IUnknown) ||
        riid == __uuidof(IMMNotificationClient)) {
      *object = static_cast<IMMNotificationClient*>(this);
      AddRef();
      return S_OK;
    }
    *object = nullptr;
    return E_NOINTERFACE;
  }

  HRESULT STDMETHODCALLTYPE OnDefaultDeviceChanged(EDataFlow flow, ERole role,
                                                   LPCWSTR) override {
    if (flow != eRender || role != eConsole) {
      return S_OK;
    }
    const HWND window = window_.load();
    if (window != nullptr) {
      ::PostMessageW(window, kDefaultAudioOutputChangedMessage, 0, 0);
    }
    return S_OK;
  }

  HRESULT STDMETHODCALLTYPE OnDeviceAdded(LPCWSTR) override { return S_OK; }

  HRESULT STDMETHODCALLTYPE OnDeviceRemoved(LPCWSTR) override { return S_OK; }

  HRESULT STDMETHODCALLTYPE OnDeviceStateChanged(LPCWSTR, DWORD) override {
    return S_OK;
  }

  HRESULT STDMETHODCALLTYPE OnPropertyValueChanged(LPCWSTR,
                                                   const PROPERTYKEY) override {
    return S_OK;
  }

 private:
  ~DefaultAudioOutputNotificationClient() = default;

  std::atomic<ULONG> ref_count_{1};
  std::atomic<HWND> window_;
};

DefaultAudioOutput::DefaultAudioOutput(flutter::BinaryMessenger* messenger,
                                       HWND window)
    : window_(window) {
  // COM is initialised (apartment-threaded) in main.cpp before the window.
  if (SUCCEEDED(::CoCreateInstance(__uuidof(MMDeviceEnumerator), nullptr,
                                   CLSCTX_INPROC_SERVER,
                                   IID_PPV_ARGS(&enumerator_)))) {
    auto* client = new DefaultAudioOutputNotificationClient(window_);
    if (SUCCEEDED(enumerator_->RegisterEndpointNotificationCallback(client))) {
      client_ = client;
    } else {
      client->Release();
    }
  } else {
    enumerator_.Reset();
  }

  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "party/default_audio_output",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<flutter::EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
                 result) {
        if (call.method_name() == "getDefaultOutputId") {
          result->Success(ReadDefaultOutputId());
          return;
        }
        result->NotImplemented();
      });
}

DefaultAudioOutput::~DefaultAudioOutput() {
  if (client_ != nullptr) {
    client_->Detach();
    if (enumerator_) {
      enumerator_->UnregisterEndpointNotificationCallback(client_);
    }
    client_->Release();
    client_ = nullptr;
  }
  enumerator_.Reset();
  channel_->SetMethodCallHandler(nullptr);
  channel_ = nullptr;
}

void DefaultAudioOutput::HandleMessage(UINT message) {
  if (message != kDefaultAudioOutputChangedMessage || !channel_) {
    return;
  }
  channel_->InvokeMethod("onDefaultOutputChanged", nullptr);
}

flutter::EncodableValue DefaultAudioOutput::ReadDefaultOutputId() {
  if (!enumerator_) {
    return flutter::EncodableValue();
  }
  // E_NOTFOUND when no playback device is present; any failure gives null.
  Microsoft::WRL::ComPtr<IMMDevice> device;
  if (FAILED(enumerator_->GetDefaultAudioEndpoint(eRender, eConsole,
                                                  &device)) ||
      !device) {
    return flutter::EncodableValue();
  }
  LPWSTR id = nullptr;
  if (FAILED(device->GetId(&id)) || id == nullptr) {
    return flutter::EncodableValue();
  }
  std::string utf8 = Utf8FromUtf16(id);
  ::CoTaskMemFree(id);
  if (utf8.empty()) {
    return flutter::EncodableValue();
  }
  return flutter::EncodableValue(utf8);
}
