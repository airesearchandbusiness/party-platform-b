import 'package:flutter/foundation.dart';

/// Why a file cannot be made smaller here.
enum UploadFitBlock {
  /// More than one frame. Shrinking would lose the animation.
  animated,

  /// Not a picture Party can rewrite: video, WebP, HEIC, an HDR picture.
  unsupportedType,

  /// Too many bytes or pixels to decode safely beside a game.
  tooLarge,

  /// The header is damaged, or not where it should be.
  unreadable,

  /// The room left for it is too small for a useful picture.
  budgetTooSmall,
}

/// The picture formats Party can shrink.
enum StillImageFormat { png, jpeg, bmp }

/// What the first bytes of a file say about it.
@immutable
sealed class StillImageProbe {
  const StillImageProbe();
}

/// A still picture in a format Party can decode. The sides come from the
/// header, so they are a claim, not a fact, until the picture is decoded.
@immutable
final class ShrinkableStill extends StillImageProbe {
  const ShrinkableStill({
    required this.format,
    required this.width,
    required this.height,
    this.progressive = false,
  });

  final StillImageFormat format;
  final int width;
  final int height;

  /// A progressive JPEG, which has to be held in memory whole to decode.
  final bool progressive;

  @override
  bool operator ==(Object other) =>
      other is ShrinkableStill &&
      other.format == format &&
      other.width == width &&
      other.height == height &&
      other.progressive == progressive;

  @override
  int get hashCode => Object.hash(format, width, height, progressive);

  @override
  String toString() =>
      'ShrinkableStill(${format.name}, $width x $height, '
      'progressive: $progressive)';
}

/// A file Party leaves alone.
@immutable
final class NotShrinkable extends StillImageProbe {
  const NotShrinkable(this.reason);

  final UploadFitBlock reason;

  @override
  bool operator ==(Object other) =>
      other is NotShrinkable && other.reason == reason;

  @override
  int get hashCode => reason.hashCode;

  @override
  String toString() => 'NotShrinkable(${reason.name})';
}

const NotShrinkable _unreadable = NotShrinkable(UploadFitBlock.unreadable);
const NotShrinkable _unsupported = NotShrinkable(
  UploadFitBlock.unsupportedType,
);

/// Reads the header at the start of a file. Goes by the bytes, never by the
/// name or the MIME type, and never throws: the bytes come from outside.
StillImageProbe probeStillImage(Uint8List prefix) {
  if (_startsWith(prefix, const <int>[
    0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, //
  ])) {
    return _probePng(prefix);
  }
  // JPEG XR starts with "II" and never reaches this branch.
  if (_startsWith(prefix, const <int>[0xff, 0xd8, 0xff])) {
    return _probeJpeg(prefix);
  }
  if (_startsWith(prefix, const <int>[0x42, 0x4d])) {
    return _probeBmp(prefix);
  }
  if (_startsWith(prefix, const <int>[0x47, 0x49, 0x46, 0x38])) {
    return const NotShrinkable(UploadFitBlock.animated);
  }
  return _unsupported;
}

bool _startsWith(Uint8List data, List<int> magic) {
  if (data.length < magic.length) {
    return false;
  }
  for (int i = 0; i < magic.length; i++) {
    if (data[i] != magic[i]) {
      return false;
    }
  }
  return true;
}

int _chunkType(String name) =>
    name.codeUnitAt(0) << 24 |
    name.codeUnitAt(1) << 16 |
    name.codeUnitAt(2) << 8 |
    name.codeUnitAt(3);

final int _ihdr = _chunkType('IHDR');
final int _idat = _chunkType('IDAT');
final int _actl = _chunkType('acTL');
final int _cicp = _chunkType('cICP');

StillImageProbe _probePng(Uint8List data) {
  final ByteData view = ByteData.sublistView(data);
  // 8 signature bytes, then length, type, 13 bytes of IHDR and a checksum.
  if (data.length < 33 || view.getUint32(8) != 13) {
    return _unreadable;
  }
  if (view.getUint32(12) != _ihdr) {
    return _unreadable;
  }
  final int width = view.getUint32(16);
  final int height = view.getUint32(20);
  if (width == 0 || height == 0) {
    return _unreadable;
  }
  int offset = 33;
  while (offset + 8 <= data.length) {
    final int length = view.getUint32(offset);
    final int type = view.getUint32(offset + 4);
    if (type == _idat) {
      return ShrinkableStill(
        format: StillImageFormat.png,
        width: width,
        height: height,
      );
    }
    if (type == _actl) {
      return const NotShrinkable(UploadFitBlock.animated);
    }
    if (type == _cicp && length == 4 && offset + 12 <= data.length) {
      final int transfer = data[offset + 9];
      // 16 is PQ and 18 is HLG. An 8-bit copy would look washed out.
      if (transfer == 16 || transfer == 18) {
        return _unsupported;
      }
    }
    // Always at least 12 forward, whatever the length says.
    offset += 12 + length;
  }
  return _unreadable;
}

StillImageProbe _probeJpeg(Uint8List data) {
  int offset = 2;
  while (offset < data.length) {
    if (data[offset] != 0xff) {
      return _unreadable;
    }
    // Any number of 0xFF may pad the space before a marker.
    while (offset < data.length && data[offset] == 0xff) {
      offset++;
    }
    if (offset >= data.length) {
      return _unreadable;
    }
    final int marker = data[offset++];
    if (marker == 0x01 || (marker >= 0xd0 && marker <= 0xd7)) {
      continue;
    }
    // Stuffed zero, a second start, the end, or pixel data before a size.
    if (marker == 0x00 ||
        marker == 0xd8 ||
        marker == 0xd9 ||
        marker == 0xda ||
        offset + 2 > data.length) {
      return _unreadable;
    }
    final int length = data[offset] << 8 | data[offset + 1];
    if (length < 2) {
      return _unreadable;
    }
    final bool isFrameHeader =
        marker >= 0xc0 && marker <= 0xcf && marker != 0xc4 && marker != 0xcc;
    if (isFrameHeader) {
      if (marker > 0xc2) {
        return _unsupported;
      }
      if (length < 8 || offset + 8 > data.length) {
        return _unreadable;
      }
      if (data[offset + 2] != 8) {
        return _unsupported;
      }
      final int height = data[offset + 3] << 8 | data[offset + 4];
      final int width = data[offset + 5] << 8 | data[offset + 6];
      if (width == 0 || height == 0) {
        return _unreadable;
      }
      return ShrinkableStill(
        format: StillImageFormat.jpeg,
        width: width,
        height: height,
        progressive: marker == 0xc2,
      );
    }
    offset += length;
  }
  return _unreadable;
}

/// Whether a whole JPEG file has its end marker after its pixel data. A file
/// that was cut off has none. Bytes that only look like the marker inside a
/// segment, such as an embedded thumbnail's, do not count.
bool jpegReachesEnd(Uint8List data) {
  bool sawPixels = false;
  int offset = 2;
  while (offset + 1 < data.length) {
    if (data[offset] != 0xff) {
      offset++;
      continue;
    }
    final int marker = data[offset + 1];
    if (marker == 0xff) {
      offset++;
      continue;
    }
    offset += 2;
    if (marker == 0xd9) {
      return sawPixels;
    }
    // A 0xFF data byte, or a marker without a body.
    if (marker <= 0x01 || (marker >= 0xd0 && marker <= 0xd8)) {
      continue;
    }
    if (offset + 2 > data.length) {
      return false;
    }
    sawPixels = sawPixels || marker == 0xda;
    // At least the two length bytes forward, whatever the length says.
    final int length = data[offset] << 8 | data[offset + 1];
    offset += length < 2 ? 2 : length;
  }
  return false;
}

StillImageProbe _probeBmp(Uint8List data) {
  if (data.length < 18) {
    return _unreadable;
  }
  final ByteData view = ByteData.sublistView(data);
  final int headerSize = view.getUint32(14, Endian.little);
  if (headerSize < 40 || headerSize > 124) {
    // The 12-byte OS/2 header is a real but dead format. Any other size
    // means the two letters "BM" were a coincidence.
    return _unsupported;
  }
  if (data.length < 34) {
    return _unreadable;
  }
  final int width = view.getInt32(18, Endian.little);
  // A negative height means the rows are stored top row first.
  final int height = view.getInt32(22, Endian.little).abs();
  if (width <= 0 || height == 0) {
    return _unreadable;
  }
  final int bitsPerPixel = view.getUint16(28, Endian.little);
  final int compression = view.getUint32(30, Endian.little);
  const Set<int> supportedDepths = <int>{1, 4, 8, 16, 24, 32};
  // 0 is plain rows and 3 is plain rows with colour masks.
  if (!supportedDepths.contains(bitsPerPixel) ||
      (compression != 0 && compression != 3)) {
    return _unsupported;
  }
  return ShrinkableStill(
    format: StillImageFormat.bmp,
    width: width,
    height: height,
  );
}
