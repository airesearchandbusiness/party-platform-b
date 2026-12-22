import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_constants.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validator.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_dialog.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_session.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_settings.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_worker.dart';

/// Looks at files on their way into the message box, before the standard
/// size checks.
// An interface, so the composer's tests can stand in for the real gate.
// ignore: one_member_abstracts
abstract interface class UploadFitGate {
  /// The files to go on with: [files] itself when Party has nothing to
  /// offer, or a new list the player agreed to. Null when the player
  /// cancelled or the account changed; then nothing may be attached.
  Future<List<ComposerUploadFile>?> review({
    required List<ComposerUploadFile> files,
    required int currentCount,
    required int maxFileBytes,
    required bool directUploads,
  });
}

/// What came of showing an offer.
enum UploadFitDecision {
  confirmed,
  cancelled,

  /// There was nowhere to show it.
  unavailable,
}

typedef UploadFitPresenter =
    Future<UploadFitDecision> Function(
      UploadFitSession session, {
      required int maxFileBytes,
    });

final Provider<UploadFitPresenter> uploadFitPresenterProvider =
    Provider<UploadFitPresenter>(
      (Ref ref) => _presentInDialog,
      name: 'uploadFitPresenterProvider',
    );

Future<UploadFitDecision> _presentInDialog(
  UploadFitSession session, {
  required int maxFileBytes,
}) async {
  final context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return UploadFitDecision.unavailable;
  }
  final bool? confirmed = await showUploadFitDialog(
    context,
    session: session,
    maxFileBytes: maxFileBytes,
  );
  return confirmed ?? false
      ? UploadFitDecision.confirmed
      : UploadFitDecision.cancelled;
}

final Provider<UploadFitGate> uploadFitGateProvider = Provider<UploadFitGate>((
  Ref ref,
) {
  final PartyUploadFitGate gate = PartyUploadFitGate(ref);
  ref.onDispose(gate.dispose);
  return gate;
}, name: 'uploadFitGateProvider');

/// One offer from the moment it is needed until it is answered.
class _Offer {
  final Completer<void> _cancelled = Completer<void>();
  UploadFitSession? session;

  bool get isCancelled => _cancelled.isCompleted;
  Future<void> get whenCancelled => _cancelled.future;

  void cancel() {
    if (!_cancelled.isCompleted) {
      _cancelled.complete();
    }
    session?.cancel();
  }

  /// Waits for [work], but not past a cancel.
  Future<T?> orCancelled<T>(Future<T> work) =>
      Future.any<T?>(<Future<T?>>[work, whenCancelled.then((_) => null)]);
}

/// The real gate. It fails open: whatever goes wrong before the player has
/// chosen, the original files go on and the standard checks decide, as if
/// this feature did not exist.
@visibleForTesting
class PartyUploadFitGate implements UploadFitGate {
  PartyUploadFitGate(this._ref);

  final Ref _ref;
  final Set<_Offer> _offers = <_Offer>{};

  /// Completes when the last offer in line is done.
  Future<void> _tail = Future<void>.value();
  bool _disposed = false;

  void dispose() {
    _disposed = true;
    for (final _Offer offer in _offers.toList()) {
      offer.cancel();
    }
  }

  @override
  Future<List<ComposerUploadFile>?> review({
    required List<ComposerUploadFile> files,
    required int currentCount,
    required int maxFileBytes,
    required bool directUploads,
  }) async {
    final List<UploadFitCandidate> candidates = <UploadFitCandidate>[];
    try {
      for (final ComposerUploadFile f in files) {
        candidates.add(
          _candidate(f.file, size: await f.file.length(), probe: null),
        );
      }
    } on Object catch (error) {
      _logFailure('size', error);
      return files;
    }
    if (_disposed) {
      return null;
    }
    // The common path ends here, having only asked for file lengths.
    if (!uploadFitIsNeeded(
      files: candidates,
      currentCount: currentCount,
      maxAttachments: kMaxAttachmentsPerMessage,
      maxFileBytes: maxFileBytes,
      directUploads: directUploads,
    )) {
      return files;
    }
    if (!_ref.read(partySettingProvider(kPartyUploadFitOffer))) {
      return files;
    }

    final String? account = _ref.read(currentUserIdProvider);
    final _Offer offer = _Offer();
    _offers.add(offer);
    // Through the container: a provider that is only read, as this one is,
    // has its own subscriptions paused.
    final ProviderSubscription<String?> accountChanges = _ref.container
        .listen<String?>(currentUserIdProvider, (_, String? next) {
          if (next != account) {
            offer.cancel();
          }
        });
    final Future<void> previous = _tail;
    final Completer<void> turn = Completer<void>();
    _tail = turn.future;
    bool stale() =>
        _disposed ||
        offer.isCancelled ||
        _ref.read(currentUserIdProvider) != account;

    String stage = 'queue';
    try {
      await offer.orCancelled<void>(previous);
      if (stale()) {
        return null;
      }
      stage = 'probe';
      final UploadFitLimits limits = _ref.read(uploadFitLimitsProvider);
      final List<UploadFitCandidate>? probed = await offer.orCancelled(
        _probe(
          offer,
          files,
          candidates,
          limits,
          maxFileBytes: maxFileBytes,
          directUploads: directUploads,
        ),
      );
      if (probed == null || stale()) {
        return null;
      }
      stage = 'plan';
      final UploadFitPlan plan = planUploadFit(
        files: probed,
        currentCount: currentCount,
        maxAttachments: kMaxAttachmentsPerMessage,
        maxFileBytes: maxFileBytes,
        directUploads: directUploads,
        limits: limits,
      );
      if (plan is! UploadFitOffer) {
        return files;
      }
      stage = 'offer';
      final UploadFitSession session = UploadFitSession(
        files: files,
        sizes: <int>[for (final UploadFitCandidate c in probed) c.size],
        entries: plan.entries,
        limits: limits,
        worker: _ref.read(uploadFitWorkerProvider),
      );
      offer.session = session;
      final UploadFitDecision? decision = await offer.orCancelled(
        _ref.read(uploadFitPresenterProvider)(
          session,
          maxFileBytes: maxFileBytes,
        ),
      );
      if (stale()) {
        return null;
      }
      return switch (decision) {
        UploadFitDecision.confirmed => session.buildResult(),
        UploadFitDecision.unavailable => files,
        UploadFitDecision.cancelled || null => null,
      };
    } on Object catch (error) {
      _logFailure(stage, error);
      return stale() ? null : files;
    } finally {
      accountChanges.close();
      offer.cancel();
      _offers.remove(offer);
      // An offer cancelled in line leaves at once, but the ones behind it
      // still wait for the one in front.
      unawaited(previous.whenComplete(turn.complete));
    }
  }

  UploadFitCandidate _candidate(
    XFile file, {
    required int size,
    required StillImageProbe? probe,
  }) => UploadFitCandidate(
    name: file.name,
    contentType: FileUploadValidator.resolveContentTypeForUpload(
      filename: file.name,
      mimeType: file.mimeType,
    ),
    size: size,
    probe: probe,
  );

  Future<List<UploadFitCandidate>> _probe(
    _Offer offer,
    List<ComposerUploadFile> files,
    List<UploadFitCandidate> candidates,
    UploadFitLimits limits, {
    required int maxFileBytes,
    required bool directUploads,
  }) async {
    final List<UploadFitCandidate> result = <UploadFitCandidate>[];
    for (int i = 0; i < files.length; i++) {
      final int size = candidates[i].size;
      // With one request for everything, any picture may have to give way.
      final bool wanted = !directUploads || size > maxFileBytes;
      if (!wanted || offer.isCancelled) {
        result.add(candidates[i]);
        continue;
      }
      final StillImageProbe probe = size > limits.maxInputBytes
          ? const NotShrinkable(UploadFitBlock.tooLarge)
          : probeStillImage(
              await _readPrefix(
                files[i].file,
                math.min(limits.probeBytes, size),
              ),
            );
      result.add(_candidate(files[i].file, size: size, probe: probe));
    }
    return result;
  }

  Future<Uint8List> _readPrefix(XFile file, int length) async {
    if (length <= 0) {
      return Uint8List(0);
    }
    final BytesBuilder builder = BytesBuilder(copy: false);
    await file.openRead(0, length).forEach(builder.add);
    return builder.takeBytes();
  }

  void _logFailure(String stage, Object error) {
    // The stage and the type only: the message of a file error has a path.
    talker.warning('[Party] Upload fit failed: $stage, ${error.runtimeType}');
  }
}
