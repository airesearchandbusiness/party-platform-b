// Test stub.
#ifndef PARTY_TEST_STUB_FLUTTER_STANDARD_METHOD_CODEC_H_
#define PARTY_TEST_STUB_FLUTTER_STANDARD_METHOD_CODEC_H_

namespace flutter {
class StandardMethodCodec {
 public:
  static const StandardMethodCodec& GetInstance() {
    static StandardMethodCodec codec;
    return codec;
  }
};
}  // namespace flutter

#endif
