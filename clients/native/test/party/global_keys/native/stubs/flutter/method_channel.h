// Test stub: records every call into Dart and keeps the handler, so the
// harness can call into native code as Dart would.
#ifndef PARTY_TEST_STUB_FLUTTER_METHOD_CHANNEL_H_
#define PARTY_TEST_STUB_FLUTTER_METHOD_CHANNEL_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/standard_method_codec.h>

#include <functional>
#include <memory>
#include <string>
#include <utility>
#include <vector>

namespace flutter {

template <typename T>
class MethodCall {
 public:
  MethodCall(std::string method, std::unique_ptr<T> arguments)
      : method_(std::move(method)), arguments_(std::move(arguments)) {}
  const std::string& method_name() const { return method_; }
  const T* arguments() const { return arguments_.get(); }

 private:
  std::string method_;
  std::unique_ptr<T> arguments_;
};

template <typename T>
class MethodResult {
 public:
  virtual ~MethodResult() = default;
  void Success() { SuccessInternal(nullptr); }
  void Success(const T& result) { SuccessInternal(&result); }
  void NotImplemented() {}

 protected:
  virtual void SuccessInternal(const T* result) = 0;
};

struct RecordedCall {
  std::string method;
  EncodableValue arguments;
};

template <typename T>
class MethodChannel {
 public:
  using Handler = std::function<void(const MethodCall<T>&,
                                     std::unique_ptr<MethodResult<T>>)>;

  MethodChannel(BinaryMessenger*, const std::string&,
                const StandardMethodCodec*) {}

  void SetMethodCallHandler(Handler handler) { LastHandler() = handler; }

  void InvokeMethod(const std::string& method, std::unique_ptr<T> arguments) {
    Calls().push_back(
        RecordedCall{method, arguments ? *arguments : EncodableValue()});
  }

  static Handler& LastHandler() {
    static Handler handler;
    return handler;
  }

  static std::vector<RecordedCall>& Calls() {
    static std::vector<RecordedCall> calls;
    return calls;
  }
};

}  // namespace flutter

#endif
