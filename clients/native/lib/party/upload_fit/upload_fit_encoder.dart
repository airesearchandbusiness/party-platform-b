import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_search.dart';
import 'package:image/image.dart' as img;

/// One picture to make fit. [bytes] is only read, never changed.
@immutable
final class UploadFitJob {
  const UploadFitJob({
    required this.bytes,
    required this.budgetBytes,
    required this.limits,
  });

  final Uint8List bytes;
  final int budgetBytes;
  final UploadFitLimits limits;
}

/// Why no smaller copy came out.
enum UploadFitError { cannotRead, cannotFit, timedOut, cancelled }

@immutable
sealed class UploadFitResult {
  const UploadFitResult();
}

@immutable
final class UploadFitDone extends UploadFitResult {
  const UploadFitDone({
    required this.bytes,
    required this.format,
    required this.width,
    required this.height,
    required this.sourceWidth,
    required this.sourceHeight,
  });

  final Uint8List bytes;
  final UploadFitFormat format;
  final int width;
  final int height;

  /// The size of the original the way it is shown, so with a camera's
  /// rotation applied.
  final int sourceWidth;
  final int sourceHeight;
}

@immutable
final class UploadFitFailure extends UploadFitResult {
  const UploadFitFailure(this.error);

  final UploadFitError error;
}

const int _maxIccBytes = 1024 * 1024;

/// Makes one picture fit its budget. Slow and synchronous: run it in the
/// worker isolate. Errors come back as a reason, never as a raw message.
UploadFitResult fitImageSync(UploadFitJob job) {
  final _Decoded? decoded;
  try {
    decoded = _decode(job.bytes, job.limits);
  } on Object catch (_) {
    return const UploadFitFailure(UploadFitError.cannotRead);
  }
  if (decoded == null) {
    return const UploadFitFailure(UploadFitError.cannotRead);
  }
  try {
    return _search(decoded, job);
  } on Object catch (_) {
    return const UploadFitFailure(UploadFitError.cannotFit);
  }
}

typedef _Decoded = ({
  img.Image image,
  bool transparent,
  int sourceWidth,
  int sourceHeight,
});

_Decoded? _decode(Uint8List bytes, UploadFitLimits limits) {
  final StillImageProbe probe = probeStillImage(bytes);
  if (probe is! ShrinkableStill) {
    return null;
  }
  final StillCheck check = checkStillAgainstLimits(probe, limits);
  if (check.block != null) {
    return null;
  }
  // The decoder fills missing JPEG data with flat colour and reports no
  // error, so a half-written file would look like a finished picture.
  if (probe.format == StillImageFormat.jpeg && !jpegReachesEnd(bytes)) {
    return null;
  }
  final int scale = check.decodeScale;
  final img.Decoder decoder = switch (probe.format) {
    // The decoder compares the declared size, before the scale, with
    // maxPixels.
    StillImageFormat.jpeg => img.JpegDecoder(
      scale: scale,
      maxPixels: scale == 1 ? limits.maxDecodedPixels : limits.maxSourcePixels,
    ),
    StillImageFormat.png => img.PngDecoder(maxPixels: limits.maxDecodedPixels),
    StillImageFormat.bmp => img.BmpDecoder(maxPixels: limits.maxDecodedPixels),
  };
  final img.Image? raw = decoder.decode(bytes, frame: 0);
  if (raw == null) {
    return null;
  }
  final int width = scaledSide(probe.width, scale);
  final int height = scaledSide(probe.height, scale);
  final bool upright = raw.width == width && raw.height == height;
  // The JPEG decoder has already applied a camera's rotation.
  final bool turned =
      probe.format == StillImageFormat.jpeg &&
      raw.width == height &&
      raw.height == width;
  if (!upright && !turned) {
    return null;
  }
  _dropMetadata(raw);
  final img.Image image = _toPlainPixels(
    raw,
    // The fourth byte of a BMP is unused far more often than it is alpha,
    // and then it is 0, which would make the whole picture invisible.
    ignoreAlpha: probe.format == StillImageFormat.bmp,
  );
  return (
    image: image,
    transparent: _hasTransparency(image),
    sourceWidth: upright ? probe.width : probe.height,
    sourceHeight: upright ? probe.height : probe.width,
  );
}

/// Removes camera, location and text data. Keeps a small RGB colour profile,
/// because without it a wide-gamut screenshot changes colour.
void _dropMetadata(img.Image image) {
  image
    ..exif = img.ExifData()
    ..textData = null
    ..iccProfile = _rgbProfile(image.iccProfile);
}

img.IccProfile? _rgbProfile(img.IccProfile? profile) {
  if (profile == null || profile.data.length > _maxIccBytes) {
    return null;
  }
  try {
    final Uint8List data = profile.decompressed();
    if (data.length < 128 || data.length > _maxIccBytes) {
      return null;
    }
    final bool isRgb = String.fromCharCodes(data, 16, 20) == 'RGB ';
    final bool isProfile = String.fromCharCodes(data, 36, 40) == 'acsp';
    return isRgb && isProfile
        ? img.IccProfile('ICC profile', img.IccProfileCompression.none, data)
        : null;
  } on Object catch (_) {
    return null;
  }
}

/// 8 bits a channel, no palette, red-green-blue with or without alpha: the
/// only shape that resizes smoothly and encodes quickly.
img.Image _toPlainPixels(img.Image image, {required bool ignoreAlpha}) {
  final int channels = image.hasAlpha && !ignoreAlpha ? 4 : 3;
  if (image.format == img.Format.uint8 &&
      !image.hasPalette &&
      image.numChannels == channels) {
    return image;
  }
  return image.convert(format: img.Format.uint8, numChannels: channels);
}

bool _hasTransparency(img.Image image) {
  if (image.numChannels != 4) {
    return false;
  }
  final Uint8List pixels = image.toUint8List();
  for (int i = 3; i < pixels.length; i += 4) {
    if (pixels[i] != 255) {
      return true;
    }
  }
  return false;
}

UploadFitResult _search(_Decoded decoded, UploadFitJob job) {
  final img.Image original = decoded.image;
  final List<UploadFitTry> history = <UploadFitTry>[];
  bool premultiplied = false;
  while (true) {
    final UploadFitAttempt? attempt = nextUploadFitAttempt(
      transparent: decoded.transparent,
      width: original.width,
      height: original.height,
      budgetBytes: job.budgetBytes,
      history: history,
      limits: job.limits,
    );
    if (attempt == null) {
      return const UploadFitFailure(UploadFitError.cannotFit);
    }
    img.Image picture = original;
    if (attempt.scale < 1) {
      // Averaging plain colours would mix the hidden colour of invisible
      // pixels into soft edges as a dark or light rim. No full-size attempt
      // follows a scaled one, so the original can be changed in place.
      if (decoded.transparent && !premultiplied) {
        _premultiply(original.toUint8List());
        premultiplied = true;
      }
      picture = img.copyResize(
        original,
        width: attempt.width,
        height: attempt.height,
        interpolation: img.Interpolation.average,
      );
      if (decoded.transparent) {
        _unpremultiply(picture.toUint8List());
      }
    }
    final Uint8List encoded = switch (attempt.format) {
      // The default chroma is 4:4:4, which keeps small coloured HUD text
      // sharp.
      UploadFitFormat.jpeg => img.JpegEncoder(
        quality: attempt.quality!,
      ).encode(picture),
      UploadFitFormat.png => img.PngEncoder().encode(
        picture,
        singleFrame: true,
      ),
    };
    if (encoded.length <= job.budgetBytes) {
      return UploadFitDone(
        bytes: encoded,
        format: attempt.format,
        width: attempt.width,
        height: attempt.height,
        sourceWidth: decoded.sourceWidth,
        sourceHeight: decoded.sourceHeight,
      );
    }
    history.add((attempt: attempt, bytes: encoded.length));
  }
}

void _premultiply(Uint8List rgba) {
  for (int i = 0; i + 3 < rgba.length; i += 4) {
    final int a = rgba[i + 3];
    if (a == 255) {
      continue;
    }
    for (int c = i; c < i + 3; c++) {
      rgba[c] = (rgba[c] * a + 127) ~/ 255;
    }
  }
}

void _unpremultiply(Uint8List rgba) {
  for (int i = 0; i + 3 < rgba.length; i += 4) {
    final int a = rgba[i + 3];
    if (a == 255 || a == 0) {
      continue;
    }
    for (int c = i; c < i + 3; c++) {
      final int value = (rgba[c] * 255 + (a >> 1)) ~/ a;
      rgba[c] = value > 255 ? 255 : value;
    }
  }
}
