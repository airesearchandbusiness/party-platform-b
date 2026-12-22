import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Hand-made file headers and small generated pictures.

List<int> u32(int v) => <int>[
  v >> 24 & 0xff,
  v >> 16 & 0xff,
  v >> 8 & 0xff,
  v & 0xff,
];

List<int> le32(int v) => u32(v).reversed.toList();

int _crc32(List<int> bytes) {
  int crc = 0xffffffff;
  for (final int byte in bytes) {
    crc ^= byte;
    for (int bit = 0; bit < 8; bit++) {
      crc = crc.isOdd ? crc >> 1 ^ 0xedb88320 : crc >> 1;
    }
  }
  return crc ^ 0xffffffff;
}

const List<int> kPngSignature = <int>[137, 80, 78, 71, 13, 10, 26, 10];

List<int> pngChunk(String type, List<int> data, {int? claimedLength}) {
  final List<int> body = <int>[...type.codeUnits, ...data];
  return <int>[
    ...u32(claimedLength ?? data.length),
    ...body,
    ...u32(_crc32(body)),
  ];
}

List<int> pngIhdr(int width, int height) => pngChunk('IHDR', <int>[
  ...u32(width),
  ...u32(height),
  8, 6, 0, 0, 0, //
]);

Uint8List pngHeader(
  int width,
  int height, {
  List<int> before = const <int>[],
  List<int> idat = const <int>[1, 2, 3, 4],
}) => Uint8List.fromList(<int>[
  ...kPngSignature,
  ...pngIhdr(width, height),
  ...before,
  ...pngChunk('IDAT', idat),
]);

Uint8List jpegHeader(
  int width,
  int height, {
  int sof = 0xc0,
  int precision = 8,
  List<int> before = const <int>[
    0xff, 0xe0, 0x00, 0x04, 0x01, 0x02, //
  ],
}) => Uint8List.fromList(<int>[
  0xff, 0xd8, //
  ...before,
  0xff, sof, 0x00, 0x0b, precision, //
  height >> 8, height & 0xff, width >> 8, width & 0xff, //
  1, 1, 0x11, 0, //
]);

Uint8List bmpHeader(
  int width,
  int height, {
  int headerSize = 40,
  int bits = 24,
  int compression = 0,
}) => Uint8List.fromList(<int>[
  0x42, 0x4d, ...le32(1000), 0, 0, 0, 0, ...le32(54), //
  ...le32(headerSize), ...le32(width), ...le32(height), //
  1, 0, bits, 0, ...le32(compression), //
]);

/// A picture that compresses badly, the same on every run.
img.Image noisyPicture(
  int width,
  int height, {
  int channels = 3,
  int alpha = 255,
  int seed = 7,
}) {
  final img.Image image = img.Image(
    width: width,
    height: height,
    numChannels: channels,
  );
  int state = seed;
  int next() {
    state = (state * 1103515245 + 12345) & 0x7fffffff;
    return state >> 16 & 0xff;
  }

  for (final img.Pixel p in image) {
    p.setRgba(next(), next(), next(), alpha);
  }
  return image;
}

/// Four flat quarters: red, green / blue, white.
img.Image quarters(int width, int height) {
  final img.Image image = img.Image(width: width, height: height);
  for (final img.Pixel p in image) {
    final bool right = p.x >= width / 2;
    final bool low = p.y >= height / 2;
    if (low) {
      right ? p.setRgb(255, 255, 255) : p.setRgb(0, 0, 255);
    } else {
      right ? p.setRgb(0, 255, 0) : p.setRgb(255, 0, 0);
    }
  }
  return image;
}

bool containsText(Uint8List bytes, String text) =>
    String.fromCharCodes(bytes).contains(text);
