import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_encoder.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';

/// One running job.
abstract interface class UploadFitTask {
  /// Completes exactly once, also after [cancel], and never with an error.
  Future<UploadFitResult> get result;

  /// Stops the work. Safe to call more than once.
  void cancel();
}

/// Makes pictures fit, away from the UI thread.
// An interface, not a function, so the fake can keep the jobs it was given.
// ignore: one_member_abstracts
abstract interface class UploadFitWorker {
  UploadFitTask start(UploadFitJob job);
}

final Provider<UploadFitWorker> uploadFitWorkerProvider =
    Provider<UploadFitWorker>(
      (Ref ref) => const IsolateUploadFitWorker(),
      name: 'uploadFitWorkerProvider',
    );

/// What the isolate is started with.
@immutable
final class UploadFitIsolateMessage {
  const UploadFitIsolateMessage({
    required this.reply,
    required this.bytes,
    required this.budgetBytes,
    required this.limits,
  });

  final SendPort reply;
  final TransferableTypedData bytes;
  final int budgetBytes;
  final UploadFitLimits limits;
}

/// The isolate's entry point: one job, one reply, then it is gone.
void uploadFitIsolateMain(UploadFitIsolateMessage message) {
  final Uint8List bytes = message.bytes.materialize().asUint8List();
  final UploadFitResult result = fitImageSync(
    UploadFitJob(
      bytes: bytes,
      budgetBytes: message.budgetBytes,
      limits: message.limits,
    ),
  );
  Isolate.exit(message.reply, result);
}

/// Runs each job in its own isolate. `compute` and `Isolate.run` cannot be
/// stopped, and a cancelled job must not keep a core busy behind a game.
final class IsolateUploadFitWorker implements UploadFitWorker {
  const IsolateUploadFitWorker({
    @visibleForTesting this.entryPoint = uploadFitIsolateMain,
    @visibleForTesting this.onSpawned,
  });

  final void Function(UploadFitIsolateMessage message) entryPoint;
  final void Function(Isolate isolate)? onSpawned;

  @override
  UploadFitTask start(UploadFitJob job) =>
      _IsolateTask(entryPoint, onSpawned)..start(job);
}

final class _IsolateTask implements UploadFitTask {
  _IsolateTask(this._entryPoint, this._onSpawned);

  final void Function(UploadFitIsolateMessage message) _entryPoint;
  final void Function(Isolate isolate)? _onSpawned;
  final Completer<UploadFitResult> _result = Completer<UploadFitResult>();
  final RawReceivePort _port = RawReceivePort();
  Isolate? _isolate;
  Timer? _timeout;

  @override
  Future<UploadFitResult> get result => _result.future;

  void start(UploadFitJob job) {
    // Reply, uncaught error and exit all arrive here. The first one counts:
    // anything but a result means the isolate died without an answer.
    _port.handler = (Object? message) => _finish(
      message is UploadFitResult
          ? message
          : const UploadFitFailure(UploadFitError.cannotRead),
    );
    _timeout = Timer(
      job.limits.perFileTimeout,
      () => _finish(const UploadFitFailure(UploadFitError.timedOut)),
    );
    unawaited(_spawn(job));
  }

  Future<void> _spawn(UploadFitJob job) async {
    try {
      final Isolate isolate = await Isolate.spawn(
        _entryPoint,
        UploadFitIsolateMessage(
          reply: _port.sendPort,
          bytes: TransferableTypedData.fromList(<Uint8List>[job.bytes]),
          budgetBytes: job.budgetBytes,
          limits: job.limits,
        ),
        onError: _port.sendPort,
        onExit: _port.sendPort,
        debugName: 'party-upload-fit',
      );
      _onSpawned?.call(isolate);
      if (_result.isCompleted) {
        // Cancelled or timed out while it was starting.
        isolate.kill(priority: Isolate.immediate);
      } else {
        _isolate = isolate;
      }
    } on Object catch (_) {
      _finish(const UploadFitFailure(UploadFitError.cannotRead));
    }
  }

  @override
  void cancel() => _finish(const UploadFitFailure(UploadFitError.cancelled));

  /// The only way out: closes everything and completes once.
  void _finish(UploadFitResult result) {
    if (_result.isCompleted) {
      return;
    }
    _timeout?.cancel();
    _port.close();
    _isolate?.kill(priority: Isolate.immediate);
    _isolate = null;
    _result.complete(result);
  }
}
