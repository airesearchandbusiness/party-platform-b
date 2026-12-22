import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_encoder.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_search.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_session.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_worker.dart';

import 'picture_bytes.dart';

class FakeUploadFitTask implements UploadFitTask {
  FakeUploadFitTask(this.job);

  final UploadFitJob job;
  final Completer<UploadFitResult> completer = Completer<UploadFitResult>();
  int cancels = 0;

  @override
  Future<UploadFitResult> get result => completer.future;

  @override
  void cancel() => cancels++;
}

/// Hands out tasks the test finishes by hand, or answers at once.
class FakeUploadFitWorker implements UploadFitWorker {
  FakeUploadFitWorker({this.answer});

  final UploadFitResult Function(UploadFitJob job)? answer;
  final List<FakeUploadFitTask> tasks = <FakeUploadFitTask>[];

  @override
  UploadFitTask start(UploadFitJob job) {
    final FakeUploadFitTask task = FakeUploadFitTask(job);
    tasks.add(task);
    if (answer case final UploadFitResult Function(UploadFitJob) reply) {
      task.completer.complete(reply(job));
    }
    return task;
  }
}

UploadFitDone doneResult({
  int size = 50,
  int width = 40,
  int height = 20,
  int sourceWidth = 400,
  int sourceHeight = 200,
  UploadFitFormat format = UploadFitFormat.jpeg,
}) => UploadFitDone(
  bytes: Uint8List(size),
  format: format,
  width: width,
  height: height,
  sourceWidth: sourceWidth,
  sourceHeight: sourceHeight,
);

/// A file in memory whose reads can be counted, delayed or made to fail.
class ProbeFile extends XFile {
  ProbeFile(this.data, {super.mimeType, this.claimedLength, String name = 'a'})
    : _name = name,
      super(name);

  Uint8List data;
  int? claimedLength;
  final String _name;
  Object? lengthError;
  Object? readError;
  Completer<void>? prefixGate;
  int prefixReads = 0;
  int fullReads = 0;
  int? lastPrefixEnd;

  @override
  String get name => _name;

  @override
  Future<int> length() async {
    if (lengthError case final Object error) {
      // The real file throws a FileSystemException here; tests pick one.
      // ignore: only_throw_errors
      throw error;
    }
    return claimedLength ?? data.length;
  }

  @override
  Stream<Uint8List> openRead([int? start, int? end]) async* {
    prefixReads++;
    lastPrefixEnd = end;
    await prefixGate?.future;
    if (readError case final Object error) {
      // As above.
      // ignore: only_throw_errors
      throw error;
    }
    final int stop = end == null || end > data.length ? data.length : end;
    yield Uint8List.sublistView(data, start ?? 0, stop);
  }

  @override
  Future<Uint8List> readAsBytes() async {
    fullReads++;
    if (readError case final Object error) {
      // As above.
      // ignore: only_throw_errors
      throw error;
    }
    return data;
  }
}

/// A PNG header padded to at least [size] bytes; enough for everything but
/// decoding.
Uint8List paddedPng(int size, {int width = 400, int height = 200}) {
  final Uint8List header = pngHeader(width, height);
  return Uint8List(math.max(size, header.length))
    ..setRange(0, header.length, header);
}

ProbeFile pngFile(String name, int size) =>
    ProbeFile(paddedPng(size), name: name, mimeType: 'image/png');

ProbeFile videoFile(String name, int size) =>
    ProbeFile(Uint8List(size), name: name, mimeType: 'video/mp4');

const ShrinkableStill kTestStill = ShrinkableStill(
  format: StillImageFormat.png,
  width: 400,
  height: 200,
);

const UploadFitShrink kTestShrink = UploadFitShrink(
  budgetBytes: 100,
  decodeScale: 1,
  still: kTestStill,
);

/// Small enough for test pictures and test budgets.
const UploadFitLimits kTestLimits = UploadFitLimits(
  maxDecodedPixels: 1000 * 1000,
  minLongestSide: 16,
  minBudgetBytes: 10,
  maxInputBytes: 1024 * 1024,
);

UploadFitSession testSession({
  required List<XFile> files,
  required List<UploadFitEntry> entries,
  required UploadFitWorker worker,
  List<int>? sizes,
}) => UploadFitSession(
  files: <ComposerUploadFile>[
    for (final XFile f in files) composerUploadFile(f, displayFilename: f.name),
  ],
  sizes: sizes ?? List<int>.filled(files.length, 200),
  entries: entries,
  limits: kTestLimits,
  worker: worker,
);
