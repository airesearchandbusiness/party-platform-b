import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_encoder.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_worker.dart';
import 'package:image/image.dart' as img;

import 'support/picture_bytes.dart';
import 'support/upload_fit_fakes.dart';

void _workForever(UploadFitIsolateMessage message) {
  int n = 0;
  while (true) {
    n = (n + 1) & 0xffff;
  }
}

void _leaveWithoutAnswer(UploadFitIsolateMessage message) => Isolate.exit();

void _crash(UploadFitIsolateMessage message) => throw StateError('no');

void _answerTwice(UploadFitIsolateMessage message) {
  message.reply
    ..send(const UploadFitFailure(UploadFitError.cannotFit))
    ..send(const UploadFitFailure(UploadFitError.cannotRead));
}

UploadFitJob _job({
  Uint8List? bytes,
  Duration timeout = const Duration(seconds: 30),
}) => UploadFitJob(
  bytes: bytes ?? Uint8List(10),
  budgetBytes: 6000,
  limits: UploadFitLimits(
    maxDecodedPixels: kTestLimits.maxDecodedPixels,
    minLongestSide: 16,
    perFileTimeout: timeout,
  ),
);

UploadFitError _error(UploadFitResult result) =>
    (result as UploadFitFailure).error;

void main() {
  test('a real picture makes the round trip', () async {
    final Uint8List source = img.encodePng(noisyPicture(200, 100));
    final UploadFitResult result = await const IsolateUploadFitWorker()
        .start(_job(bytes: source))
        .result;
    final UploadFitDone done = result as UploadFitDone;
    expect(done.bytes.length, lessThanOrEqualTo(6000));
    expect(img.decodeJpg(done.bytes)!.width, done.width);
  });

  test('cancelled before the isolate has started, it still ends', () async {
    final Completer<void> gone = Completer<void>();
    final RawReceivePort exit = RawReceivePort((_) => gone.complete());
    addTearDown(exit.close);
    final UploadFitTask task =
        IsolateUploadFitWorker(
            entryPoint: _workForever,
            onSpawned: (Isolate isolate) =>
                isolate.addOnExitListener(exit.sendPort),
          ).start(_job())
          ..cancel()
          ..cancel();
    expect(_error(await task.result), UploadFitError.cancelled);
    await gone.future.timeout(const Duration(seconds: 20));
  });

  test('cancelled at work, the isolate is stopped', () async {
    final Completer<void> gone = Completer<void>();
    final Completer<void> spawned = Completer<void>();
    final RawReceivePort exit = RawReceivePort((_) => gone.complete());
    addTearDown(exit.close);
    final UploadFitTask task = IsolateUploadFitWorker(
      entryPoint: _workForever,
      onSpawned: (Isolate isolate) {
        isolate.addOnExitListener(exit.sendPort);
        spawned.complete();
      },
    ).start(_job());
    await spawned.future;
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(gone.isCompleted, isFalse);
    task.cancel();
    expect(_error(await task.result), UploadFitError.cancelled);
    await gone.future.timeout(const Duration(seconds: 20));
  });

  test('work that takes too long is stopped', () async {
    final Completer<void> gone = Completer<void>();
    final RawReceivePort exit = RawReceivePort((_) => gone.complete());
    addTearDown(exit.close);
    final UploadFitTask task = IsolateUploadFitWorker(
      entryPoint: _workForever,
      onSpawned: (Isolate isolate) => isolate.addOnExitListener(exit.sendPort),
    ).start(_job(timeout: const Duration(milliseconds: 100)));
    expect(_error(await task.result), UploadFitError.timedOut);
    await gone.future.timeout(const Duration(seconds: 20));
  });

  test('an isolate that dies without an answer cannot be waited on', () async {
    for (final void Function(UploadFitIsolateMessage) entryPoint
        in <void Function(UploadFitIsolateMessage)>[
          _leaveWithoutAnswer,
          _crash,
        ]) {
      final UploadFitTask task = IsolateUploadFitWorker(
        entryPoint: entryPoint,
      ).start(_job());
      expect(_error(await task.result), UploadFitError.cannotRead);
    }
  });

  test('a spawn that fails is a failed picture', () async {
    // A closure over a port cannot be sent to another isolate.
    final ReceivePort port = ReceivePort();
    addTearDown(port.close);
    final UploadFitTask task = IsolateUploadFitWorker(
      entryPoint: (_) => port.close(),
    ).start(_job());
    expect(_error(await task.result), UploadFitError.cannotRead);
  });

  test('only the first answer counts', () async {
    final UploadFitTask task = const IsolateUploadFitWorker(
      entryPoint: _answerTwice,
    ).start(_job());
    expect(_error(await task.result), UploadFitError.cannotFit);
    task.cancel();
    expect(_error(await task.result), UploadFitError.cannotFit);
  });
}
