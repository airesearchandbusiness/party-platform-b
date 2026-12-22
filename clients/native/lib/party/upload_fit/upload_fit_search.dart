import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';

/// The formats a smaller copy is written in.
enum UploadFitFormat {
  jpeg(mimeType: 'image/jpeg', extension: '.jpg'),
  png(mimeType: 'image/png', extension: '.png');

  const UploadFitFormat({required this.mimeType, required this.extension});

  final String mimeType;
  final String extension;
}

/// One way to write the picture.
@immutable
final class UploadFitAttempt {
  const UploadFitAttempt({
    required this.format,
    required this.scale,
    required this.width,
    required this.height,
    this.quality,
  });

  final UploadFitFormat format;

  /// Side length compared with the decoded picture; 1 is full size.
  final double scale;
  final int width;
  final int height;

  /// JPEG quality; null for PNG, which loses nothing.
  final int? quality;

  @override
  String toString() =>
      'UploadFitAttempt(${format.name}, $width x $height, q: $quality)';
}

/// An attempt and the size it came out at.
typedef UploadFitTry = ({UploadFitAttempt attempt, int bytes});

const List<int> _fullSizeQualities = <int>[92, 84, 76];
const int _scaledQuality = 80;

/// The next attempt after [history], or null when there is nothing better
/// to try. Quality drops first and size after, because a player shares a
/// screenshot for what can be read in it. A transparent picture stays PNG.
UploadFitAttempt? nextUploadFitAttempt({
  required bool transparent,
  required int width,
  required int height,
  required int budgetBytes,
  required List<UploadFitTry> history,
  required UploadFitLimits limits,
}) {
  if (width < 1 ||
      height < 1 ||
      budgetBytes < 1 ||
      history.length >= limits.maxAttempts ||
      (history.isNotEmpty && history.last.bytes <= budgetBytes)) {
    return null;
  }
  final int fullSizeAttempts = transparent ? 1 : _fullSizeQualities.length;
  if (history.length < fullSizeAttempts) {
    return UploadFitAttempt(
      format: transparent ? UploadFitFormat.png : UploadFitFormat.jpeg,
      scale: 1,
      width: width,
      height: height,
      quality: transparent ? null : _fullSizeQualities[history.length],
    );
  }
  final UploadFitTry last = history.last;
  final double previous = last.attempt.scale;
  final double floor = math.max(
    limits.minScale,
    math.min(1, limits.minLongestSide / math.max(width, height)),
  );
  if (previous <= floor) {
    return null;
  }
  // Bytes grow roughly with the area, so the side follows the square root.
  final double wanted = math.min(
    previous * 0.9,
    previous * math.sqrt(budgetBytes / last.bytes) * 0.97,
  );
  final double scale = math.max(floor, wanted);
  return UploadFitAttempt(
    format: transparent ? UploadFitFormat.png : UploadFitFormat.jpeg,
    scale: scale,
    width: math.max(1, (width * scale).round()),
    height: math.max(1, (height * scale).round()),
    quality: transparent ? null : _scaledQuality,
  );
}
