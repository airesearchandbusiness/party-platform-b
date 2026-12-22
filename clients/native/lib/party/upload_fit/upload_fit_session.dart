import 'dart:async';

import 'package:cross_file/cross_file.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_filename_utils.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_encoder.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_search.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_worker.dart';

/// Why a file will not be attached, in the words the player gets.
enum UploadFitReason {
  animated,
  unsupportedType,
  tooLarge,
  unreadable,
  cannotFit,
  timedOut,
}

UploadFitReason uploadFitReasonForBlock(UploadFitBlock block) =>
    switch (block) {
      UploadFitBlock.animated => UploadFitReason.animated,
      UploadFitBlock.unsupportedType => UploadFitReason.unsupportedType,
      UploadFitBlock.tooLarge => UploadFitReason.tooLarge,
      UploadFitBlock.unreadable => UploadFitReason.unreadable,
      UploadFitBlock.budgetTooSmall => UploadFitReason.cannotFit,
    };

UploadFitReason _reasonForError(UploadFitError error) => switch (error) {
  // A cancelled task never reaches the player.
  UploadFitError.cannotRead ||
  UploadFitError.cancelled => UploadFitReason.unreadable,
  UploadFitError.cannotFit => UploadFitReason.cannotFit,
  UploadFitError.timedOut => UploadFitReason.timedOut,
};

@immutable
sealed class UploadFitPhase {
  const UploadFitPhase();
}

@immutable
final class UploadFitQueued extends UploadFitPhase {
  const UploadFitQueued();
}

@immutable
final class UploadFitWorking extends UploadFitPhase {
  const UploadFitWorking();
}

/// The smaller copy exists. The session holds its bytes, so that cancelling
/// frees them even while a closing dialog still shows this.
@immutable
final class UploadFitReady extends UploadFitPhase {
  const UploadFitReady({
    required this.size,
    required this.format,
    required this.width,
    required this.height,
  });

  final int size;
  final UploadFitFormat format;
  final int width;
  final int height;
}

@immutable
final class UploadFitFailed extends UploadFitPhase {
  const UploadFitFailed(this.reason);

  final UploadFitReason reason;
}

@immutable
final class UploadFitLeftOut extends UploadFitPhase {
  const UploadFitLeftOut(this.reason);

  final UploadFitReason reason;
}

/// One file that will be shrunk or left out.
@immutable
final class UploadFitItem {
  const UploadFitItem({
    required this.name,
    required this.originalSize,
    required this.phase,
    this.originalWidth,
    this.originalHeight,
  });

  final String name;
  final int originalSize;

  /// Null when the file is not a picture Party can read.
  final int? originalWidth;
  final int? originalHeight;
  final UploadFitPhase phase;

  UploadFitItem _with({
    required UploadFitPhase phase,
    int? width,
    int? height,
  }) => UploadFitItem(
    name: name,
    originalSize: originalSize,
    originalWidth: width ?? originalWidth,
    originalHeight: height ?? originalHeight,
    phase: phase,
  );
}

@immutable
final class UploadFitState {
  const UploadFitState({
    required this.items,
    required this.keptCount,
    this.cancelled = false,
  });

  /// The files that change, in the order they were added.
  final List<UploadFitItem> items;

  /// How many files are attached as they are.
  final int keptCount;
  final bool cancelled;

  bool get finished => !items.any(
    (UploadFitItem i) =>
        i.phase is UploadFitQueued || i.phase is UploadFitWorking,
  );

  int get readyCount =>
      items.where((UploadFitItem i) => i.phase is UploadFitReady).length;

  /// With no smaller copy at all, "Attach" would mean attaching only the
  /// other files, which is not what was asked. Then only closing is left.
  bool get canConfirm => !cancelled && finished && readyCount > 0;

  bool get nothingToAttach => finished && readyCount == 0;

  /// How many files confirming attaches, if the pending ones work out.
  int get attachCount =>
      keptCount +
      items
          .where(
            (UploadFitItem i) =>
                i.phase is! UploadFitFailed && i.phase is! UploadFitLeftOut,
          )
          .length;
}

/// Makes the smaller copies for one offer and hands over the result.
/// Everything it holds is in memory and gone after [cancel].
class UploadFitSession {
  UploadFitSession({
    required List<ComposerUploadFile> files,
    required List<int> sizes,
    required List<UploadFitEntry> entries,
    required this._limits,
    required this._worker,
  }) : assert(
         files.length == entries.length && files.length == sizes.length,
         'One size and one entry per file.',
       ),
       _files = files,
       _entries = entries {
    final List<UploadFitItem> items = <UploadFitItem>[];
    for (int i = 0; i < files.length; i++) {
      final UploadFitEntry entry = entries[i];
      if (entry is UploadFitKeep) {
        continue;
      }
      final ShrinkableStill? still = entry is UploadFitShrink
          ? entry.still
          : null;
      _itemIndex[i] = items.length;
      items.add(
        UploadFitItem(
          name: resolveUploadFilename(
            file: files[i].file,
            explicitName: files[i].displayFilename,
          ),
          originalSize: sizes[i],
          originalWidth: still?.width,
          originalHeight: still?.height,
          phase: entry is UploadFitLeaveOut
              ? UploadFitLeftOut(uploadFitReasonForBlock(entry.reason))
              : const UploadFitQueued(),
        ),
      );
    }
    _state = ValueNotifier<UploadFitState>(
      UploadFitState(
        items: List<UploadFitItem>.unmodifiable(items),
        keptCount: files.length - items.length,
      ),
    );
  }

  final List<ComposerUploadFile> _files;
  final List<UploadFitEntry> _entries;
  final UploadFitLimits _limits;
  final UploadFitWorker _worker;

  /// File index to position in [UploadFitState.items].
  final Map<int, int> _itemIndex = <int, int>{};
  final Map<int, UploadFitDone> _done = <int, UploadFitDone>{};
  late final ValueNotifier<UploadFitState> _state;
  UploadFitTask? _task;
  bool _started = false;
  bool _cancelled = false;

  ValueListenable<UploadFitState> get state => _state;

  /// Starts the work, one picture at a time so only one core is busy.
  void start() {
    if (_started || _cancelled) {
      return;
    }
    _started = true;
    unawaited(_run());
  }

  void cancel() {
    if (_cancelled) {
      return;
    }
    _cancelled = true;
    _task?.cancel();
    _task = null;
    _done.clear();
    _state.value = UploadFitState(
      items: _state.value.items,
      keptCount: _state.value.keptCount,
      cancelled: true,
    );
  }

  /// The files to attach, in their original order; null when there is
  /// nothing the player could have agreed to.
  List<ComposerUploadFile>? buildResult() {
    if (!_state.value.canConfirm) {
      return null;
    }
    return <ComposerUploadFile>[
      for (int i = 0; i < _files.length; i++)
        if (_entries[i] is UploadFitKeep)
          _files[i]
        else if (_done[i] case final UploadFitDone done)
          composerUploadFile(
            XFile.fromData(done.bytes, mimeType: done.format.mimeType),
            displayFilename: fittedFilename(
              _state.value.items[_itemIndex[i]!].name,
              done.format,
            ),
            galleryAssetId: _files[i].galleryAssetId,
          ),
    ];
  }

  Future<void> _run() async {
    for (int i = 0; i < _files.length; i++) {
      final UploadFitEntry entry = _entries[i];
      if (entry is! UploadFitShrink) {
        continue;
      }
      _setPhase(i, const UploadFitWorking());
      UploadFitPhase phase;
      try {
        phase = await _fit(i, entry);
      } on Object catch (_) {
        phase = const UploadFitFailed(UploadFitReason.unreadable);
      }
      _task = null;
      if (_cancelled) {
        return;
      }
      final UploadFitDone? done = _done[i];
      _setPhase(i, phase, width: done?.sourceWidth, height: done?.sourceHeight);
    }
  }

  static const UploadFitPhase _stopped = UploadFitQueued();

  Future<UploadFitPhase> _fit(int index, UploadFitShrink entry) async {
    final XFile file = _files[index].file;
    // Read only now, and checked again: it may have changed since the plan.
    final int length = await file.length();
    if (_cancelled) {
      return _stopped;
    }
    if (length > _limits.maxInputBytes) {
      return const UploadFitFailed(UploadFitReason.tooLarge);
    }
    final Uint8List bytes = await file.readAsBytes();
    if (_cancelled) {
      return _stopped;
    }
    final UploadFitReason? refused = _refusal(bytes);
    if (refused != null) {
      return UploadFitFailed(refused);
    }
    final UploadFitTask task = _worker.start(
      UploadFitJob(
        bytes: bytes,
        budgetBytes: entry.budgetBytes,
        limits: _limits,
      ),
    );
    _task = task;
    final UploadFitResult result = await task.result;
    if (_cancelled) {
      return _stopped;
    }
    switch (result) {
      case UploadFitFailure(:final UploadFitError error):
        return UploadFitFailed(_reasonForError(error));
      case UploadFitDone():
        _done[index] = result;
        return UploadFitReady(
          size: result.bytes.length,
          format: result.format,
          width: result.width,
          height: result.height,
        );
    }
  }

  UploadFitReason? _refusal(Uint8List bytes) {
    if (bytes.length > _limits.maxInputBytes) {
      return UploadFitReason.tooLarge;
    }
    final UploadFitBlock? block = switch (probeStillImage(bytes)) {
      NotShrinkable(:final UploadFitBlock reason) => reason,
      final ShrinkableStill still => checkStillAgainstLimits(
        still,
        _limits,
      ).block,
    };
    return block == null ? null : uploadFitReasonForBlock(block);
  }

  void _setPhase(int index, UploadFitPhase phase, {int? width, int? height}) {
    if (_cancelled) {
      return;
    }
    final List<UploadFitItem> items = _state.value.items.toList();
    final int position = _itemIndex[index]!;
    items[position] = items[position]._with(
      phase: phase,
      width: width,
      height: height,
    );
    _state.value = UploadFitState(
      items: List<UploadFitItem>.unmodifiable(items),
      keptCount: _state.value.keptCount,
    );
  }
}

final RegExp _extensionPattern = RegExp(r'^\.(?=.*[a-z])[a-z0-9]{1,8}$');

/// [originalName] with the extension of [format]. The upload code keeps an
/// extension it finds, so "shot.png" with JPEG data has to be renamed here.
String fittedFilename(String originalName, UploadFitFormat format) {
  final int dot = originalName.lastIndexOf('.');
  if (dot >= 0 && dot == originalName.length - 1) {
    final String stem = originalName.substring(0, dot);
    return stem.isEmpty
        ? 'image${format.extension}'
        : '$stem${format.extension}';
  }
  // A dot at the very start is a hidden file's name, and ".45" at the end of
  // "Clip 12.30.45" is a time, so neither is an extension.
  final String extension = dot > 0
      ? originalName.substring(dot).toLowerCase()
      : '';
  if (!_extensionPattern.hasMatch(extension)) {
    return originalName.isEmpty
        ? 'image${format.extension}'
        : '$originalName${format.extension}';
  }
  final bool alreadyRight =
      extension == format.extension ||
      (format == UploadFitFormat.jpeg && extension == '.jpeg');
  return alreadyRight
      ? originalName
      : '${originalName.substring(0, dot)}${format.extension}';
}
