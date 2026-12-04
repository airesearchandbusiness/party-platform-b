// Test stub of the Flutter Windows embedder's EncodableValue.
#ifndef PARTY_TEST_STUB_FLUTTER_ENCODABLE_VALUE_H_
#define PARTY_TEST_STUB_FLUTTER_ENCODABLE_VALUE_H_

#include <cstdint>
#include <map>
#include <string>
#include <type_traits>
#include <utility>
#include <variant>
#include <vector>

namespace flutter {

class EncodableValue;
using EncodableList = std::vector<EncodableValue>;
using EncodableMap = std::map<EncodableValue, EncodableValue>;

class EncodableValue
    : public std::variant<std::monostate, bool, int32_t, int64_t, double,
                          std::string, EncodableList, EncodableMap> {
 public:
  using Base = std::variant<std::monostate, bool, int32_t, int64_t, double,
                            std::string, EncodableList, EncodableMap>;
  EncodableValue() = default;
  explicit EncodableValue(const char* s) : Base(std::string(s)) {}
  template <typename T,
            typename = std::enable_if_t<
                !std::is_same_v<std::decay_t<T>, EncodableValue> &&
                !std::is_array_v<std::remove_reference_t<T>>>>
  explicit EncodableValue(T&& t) : Base(std::forward<T>(t)) {}
  bool operator<(const EncodableValue& other) const {
    return static_cast<const Base&>(*this) < static_cast<const Base&>(other);
  }
};

}  // namespace flutter

#endif
