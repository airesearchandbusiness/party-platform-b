import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/chat/utils/attachments/multipart_utils.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';

/// How much work Party may do to make a picture fit. The pixel caps are
/// reasoned estimates (4 bytes a pixel, beside a running game), not
/// measurements; see docs/GAMING.md.
@immutable
final class UploadFitLimits {
  const UploadFitLimits({
    required this.maxDecodedPixels,
    this.maxInputBytes = 64 * 1024 * 1024,
    this.maxSourcePixels = 64 * 1000 * 1000,
    this.maxSide = 30000,
    this.minScale = 0.25,
    this.minLongestSide = 960,
    this.minBudgetBytes = 64 * 1024,
    this.maxAttempts = 8,
    this.perFileTimeout = const Duration(seconds: 90),
    this.probeBytes = 256 * 1024,
  });

  static const UploadFitLimits desktop = UploadFitLimits(
    maxDecodedPixels: 40 * 1000 * 1000,
  );
  static const UploadFitLimits mobile = UploadFitLimits(
    maxDecodedPixels: 16 * 1000 * 1000,
  );

  /// The largest file read into memory.
  final int maxInputBytes;

  /// The most pixels held in memory at once.
  final int maxDecodedPixels;

  /// The most pixels a baseline JPEG may have. Only that format can be
  /// decoded at a reduced size without holding the whole picture.
  final int maxSourcePixels;

  final int maxSide;

  /// The smallest share of the original side length to try.
  final double minScale;

  /// The smallest longest side to try, so text in the picture has a chance.
  final int minLongestSide;

  /// Below this a picture is not worth making.
  final int minBudgetBytes;

  final int maxAttempts;
  final Duration perFileTimeout;

  /// How much of a file is read to find out what it is.
  final int probeBytes;
}

final Provider<UploadFitLimits> uploadFitLimitsProvider =
    Provider<UploadFitLimits>(
      (Ref ref) =>
          isFluxerDesktopOs ? UploadFitLimits.desktop : UploadFitLimits.mobile,
      name: 'uploadFitLimitsProvider',
    );

/// Whether a still can be decoded within the limits, and how.
typedef StillCheck = ({int decodeScale, UploadFitBlock? block});

/// Checks the size a header claims before any pixel memory is set aside.
StillCheck checkStillAgainstLimits(
  ShrinkableStill still,
  UploadFitLimits limits,
) {
  StillCheck blocked(UploadFitBlock reason) => (decodeScale: 1, block: reason);
  final int width = still.width;
  final int height = still.height;
  if (width < 1 || height < 1) {
    return blocked(UploadFitBlock.unreadable);
  }
  if (width > limits.maxSide || height > limits.maxSide) {
    return blocked(UploadFitBlock.tooLarge);
  }
  if (!exceedsPixels(width, height, limits.maxDecodedPixels)) {
    return (decodeScale: 1, block: null);
  }
  final bool scalable =
      still.format == StillImageFormat.jpeg && !still.progressive;
  if (!scalable || exceedsPixels(width, height, limits.maxSourcePixels)) {
    return blocked(UploadFitBlock.tooLarge);
  }
  for (final int scale in const <int>[2, 4, 8]) {
    if (!exceedsPixels(
      scaledSide(width, scale),
      scaledSide(height, scale),
      limits.maxDecodedPixels,
    )) {
      return (decodeScale: scale, block: null);
    }
  }
  return blocked(UploadFitBlock.tooLarge);
}

/// Whether [width] times [height] is over [cap]. Divides, so a made-up size
/// cannot overflow.
bool exceedsPixels(int width, int height, int cap) =>
    height > 0 && width > cap ~/ height;

/// A side after decoding at one [scale]-th of the size, rounded up.
int scaledSide(int side, int scale) => (side + scale - 1) ~/ scale;

/// One file of a batch, as the plan sees it.
@immutable
final class UploadFitCandidate {
  const UploadFitCandidate({
    required this.name,
    required this.contentType,
    required this.size,
    this.probe,
  });

  /// The name and type the upstream size check counts for this file.
  final String name;
  final String contentType;
  final int size;

  /// Null when the file was not read because the plan does not need it.
  final StillImageProbe? probe;
}

/// What happens to one file of an offer.
@immutable
sealed class UploadFitEntry {
  const UploadFitEntry();
}

/// Attached as it is.
@immutable
final class UploadFitKeep extends UploadFitEntry {
  const UploadFitKeep();
}

/// Replaced by a copy of at most [budgetBytes].
@immutable
final class UploadFitShrink extends UploadFitEntry {
  const UploadFitShrink({
    required this.budgetBytes,
    required this.decodeScale,
    required this.still,
  });

  final int budgetBytes;
  final int decodeScale;
  final ShrinkableStill still;
}

/// Not attached.
@immutable
final class UploadFitLeaveOut extends UploadFitEntry {
  const UploadFitLeaveOut(this.reason);

  final UploadFitBlock reason;
}

@immutable
sealed class UploadFitPlan {
  const UploadFitPlan();
}

/// Party has nothing to offer; the standard checks decide.
@immutable
final class UploadFitPassThrough extends UploadFitPlan {
  const UploadFitPassThrough();
}

/// One entry per file, in the order the files were added.
@immutable
final class UploadFitOffer extends UploadFitPlan {
  const UploadFitOffer(this.entries);

  final List<UploadFitEntry> entries;
}

const Map<String, dynamic> _payloadPreview = <String, dynamic>{'content': ''};

List<({String name, int size, String contentType})> _descriptors(
  Iterable<UploadFitCandidate> files, {
  required bool withSizes,
}) => <({String name, int size, String contentType})>[
  for (final UploadFitCandidate f in files)
    (name: f.name, size: withSizes ? f.size : 0, contentType: f.contentType),
];

/// Whether the standard checks would refuse this batch for its size. False
/// for a batch they refuse for another reason, such as too many files.
bool uploadFitIsNeeded({
  required List<UploadFitCandidate> files,
  required int currentCount,
  required int maxAttachments,
  required int maxFileBytes,
  required bool directUploads,
}) {
  if (files.isEmpty || currentCount + files.length > maxAttachments) {
    return false;
  }
  if (files.any((UploadFitCandidate f) => f.size > maxFileBytes)) {
    return true;
  }
  return !directUploads &&
      isMultipartMessageRequestTooLarge(
        payload: _payloadPreview,
        files: _descriptors(files, withSizes: true),
        maxRequestBytes: maxFileBytes,
      );
}

/// Takes off 2%, rounded up.
int _lessTwoPercent(int bytes) => bytes - (bytes + 49) ~/ 50;

/// Decides what to offer for a batch. In request-body mode every file must
/// have been probed; with direct uploads only the ones over the limit.
UploadFitPlan planUploadFit({
  required List<UploadFitCandidate> files,
  required int currentCount,
  required int maxAttachments,
  required int maxFileBytes,
  required bool directUploads,
  required UploadFitLimits limits,
}) {
  if (!uploadFitIsNeeded(
    files: files,
    currentCount: currentCount,
    maxAttachments: maxAttachments,
    maxFileBytes: maxFileBytes,
    directUploads: directUploads,
  )) {
    return const UploadFitPassThrough();
  }
  final List<StillCheck?> checks = <StillCheck?>[
    for (final UploadFitCandidate f in files) _check(f, limits),
  ];
  bool shrinkable(int i) => checks[i] != null && checks[i]!.block == null;
  UploadFitShrink shrink(int i, int budget) => UploadFitShrink(
    budgetBytes: budget,
    decodeScale: checks[i]!.decodeScale,
    still: files[i].probe! as ShrinkableStill,
  );

  final List<UploadFitEntry> entries = List<UploadFitEntry>.filled(
    files.length,
    const UploadFitKeep(),
  );
  final List<int> sharing = <int>[];
  for (int i = 0; i < files.length; i++) {
    final bool over = files[i].size > maxFileBytes;
    if (over && !shrinkable(i)) {
      entries[i] = UploadFitLeaveOut(
        checks[i]?.block ?? UploadFitBlock.unsupportedType,
      );
    } else if (directUploads && over) {
      entries[i] = _shrinkOrLeaveOut(
        shrink(i, _lessTwoPercent(maxFileBytes)),
        limits,
      );
    } else if (!directUploads && shrinkable(i)) {
      sharing.add(i);
    }
  }

  if (!directUploads) {
    final Iterable<int> attached = Iterable<int>.generate(
      files.length,
    ).where((int i) => entries[i] is! UploadFitLeaveOut);
    int room =
        _lessTwoPercent(maxFileBytes) -
        estimateMultipartMessageRequestBytes(
          payload: _payloadPreview,
          files: _descriptors(
            attached.map((int i) => files[i]),
            withSizes: false,
          ),
        );
    for (final int i in attached) {
      if (!sharing.contains(i)) {
        room -= files[i].size;
      }
    }
    if (room <= 0) {
      return const UploadFitPassThrough();
    }
    // Smallest first: one that fits its fair share stays as it is and
    // leaves the rest of its share to the others.
    sharing.sort((int a, int b) => files[a].size.compareTo(files[b].size));
    int waiting = sharing.length;
    for (final int i in sharing) {
      final int share = room ~/ waiting;
      if (files[i].size > share) {
        break;
      }
      room -= files[i].size;
      waiting--;
    }
    for (final int i in sharing.skip(sharing.length - waiting)) {
      entries[i] = _shrinkOrLeaveOut(shrink(i, room ~/ waiting), limits);
    }
  }

  return entries.any((UploadFitEntry e) => e is UploadFitShrink)
      ? UploadFitOffer(List<UploadFitEntry>.unmodifiable(entries))
      : const UploadFitPassThrough();
}

StillCheck? _check(UploadFitCandidate file, UploadFitLimits limits) =>
    switch (file.probe) {
      null => null,
      NotShrinkable(:final UploadFitBlock reason) => (
        decodeScale: 1,
        block: reason,
      ),
      final ShrinkableStill still =>
        file.size > limits.maxInputBytes
            ? (decodeScale: 1, block: UploadFitBlock.tooLarge)
            : checkStillAgainstLimits(still, limits),
    };

UploadFitEntry _shrinkOrLeaveOut(
  UploadFitShrink entry,
  UploadFitLimits limits,
) => entry.budgetBytes < limits.minBudgetBytes
    ? const UploadFitLeaveOut(UploadFitBlock.budgetTooSmall)
    : entry;
