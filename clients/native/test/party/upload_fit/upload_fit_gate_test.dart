import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override, ProviderBase;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_gate.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_session.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_settings.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_worker.dart';

import '../../helpers/open_test_database.dart';
import 'support/upload_fit_fakes.dart';

const int _limit = 1000;

class _Account extends CurrentUserId {
  @override
  String? build() => 'user-1';

  // A setter would hide that this is a test action.
  // ignore: use_setters_to_change_properties
  void switchTo(String? id) => state = id;
}

/// One open offer, answered by the test.
class _Shown {
  _Shown(this.session);

  final UploadFitSession session;
  final Completer<UploadFitDecision> answer = Completer<UploadFitDecision>();
}

class _Fixture {
  _Fixture({this.autoStart = true}) {
    container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        currentUserIdProvider.overrideWith(_Account.new),
        uploadFitLimitsProvider.overrideWithValue(kTestLimits),
        uploadFitWorkerProvider.overrideWithValue(worker),
        uploadFitPresenterProvider.overrideWithValue((
          UploadFitSession session, {
          required int maxFileBytes,
        }) {
          expect(maxFileBytes, _limit);
          if (presentError case final Object error) {
            presentError = null;
            // The test picks the error.
            // ignore: only_throw_errors
            throw error;
          }
          final _Shown offer = _Shown(session);
          shown.add(offer);
          if (autoStart) {
            session.start();
          }
          return offer.answer.future;
        }),
      ],
    );
    addTearDown(container.dispose);
  }

  final bool autoStart;
  late final ProviderContainer container;
  final FakeUploadFitWorker worker = FakeUploadFitWorker();
  final List<_Shown> shown = <_Shown>[];
  Object? presentError;

  void switchAccount(String? id) =>
      (container.read(currentUserIdProvider.notifier) as _Account).switchTo(id);

  Future<List<ComposerUploadFile>?> review(
    List<ComposerUploadFile> files, {
    bool direct = true,
    int currentCount = 0,
  }) => container
      .read(uploadFitGateProvider)
      .review(
        files: files,
        currentCount: currentCount,
        maxFileBytes: _limit,
        directUploads: direct,
      );
}

List<ComposerUploadFile> _files(List<ProbeFile> files) =>
    composerUploadFiles(files);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('files that fit go straight through, unread', () async {
    final _Fixture f = _Fixture();
    final ProbeFile atLimit = pngFile('a.png', _limit);
    final List<ComposerUploadFile> files = _files(<ProbeFile>[atLimit]);
    expect(await f.review(files), same(files));
    expect(atLimit.prefixReads + atLimit.fullReads, 0);
    expect(f.worker.tasks, isEmpty);
    expect(f.shown, isEmpty);
    bool created(ProviderBase<Object?> provider) =>
        // The suggested replacement is not public in this Riverpod version.
        // ignore: deprecated_member_use
        f.container.exists(provider);
    expect(created(partySettingProvider(kPartyUploadFitOffer)), isFalse);
    expect(created(uploadFitWorkerProvider), isFalse);
    expect(created(currentUserIdProvider), isFalse);
  });

  test('switched off, the standard error is left to happen', () async {
    final _Fixture f = _Fixture();
    f.container
        .read(partySettingProvider(kPartyUploadFitOffer).notifier)
        .set(false);
    final ProbeFile big = pngFile('a.png', _limit + 1);
    final List<ComposerUploadFile> files = _files(<ProbeFile>[big]);
    expect(await f.review(files), same(files));
    expect(big.prefixReads, 0);
    expect(f.shown, isEmpty);
  });

  test('a lone video, and too many files, keep the standard error', () async {
    final _Fixture f = _Fixture();
    final List<ComposerUploadFile> video = _files(<ProbeFile>[
      videoFile('a.mp4', _limit + 1),
    ]);
    expect(await f.review(video), same(video));
    final List<ComposerUploadFile> full = _files(<ProbeFile>[
      pngFile('a.png', _limit + 1),
    ]);
    expect(await f.review(full, currentCount: 10), same(full));
    expect(f.shown, isEmpty);
  });

  test('reads only the start of the files the plan needs', () async {
    final _Fixture f = _Fixture(autoStart: false);
    final ProbeFile small = pngFile('small.png', 300);
    final ProbeFile big = pngFile('big.png', _limit + 1);
    final ProbeFile huge = pngFile('huge.png', 100)
      ..claimedLength = kTestLimits.maxInputBytes + 1;
    final Future<List<ComposerUploadFile>?> pending = f.review(
      _files(<ProbeFile>[small, big, huge]),
    );
    await pumpEventQueue();
    expect(small.prefixReads, 0);
    expect(big.prefixReads, 1);
    expect(big.lastPrefixEnd, _limit + 1, reason: 'never past the end');
    expect(huge.prefixReads, 0);
    final UploadFitState state = f.shown.single.session.state.value;
    expect(state.keptCount, 1);
    expect(
      (state.items.last.phase as UploadFitLeftOut).reason,
      UploadFitReason.tooLarge,
    );
    f.shown.single.answer.complete(UploadFitDecision.cancelled);
    expect(await pending, isNull);
  });

  test('agreeing gives the smaller copies', () async {
    final _Fixture f = _Fixture();
    final ProbeFile small = pngFile('small.png', 300);
    final Future<List<ComposerUploadFile>?> pending = f.review(
      _files(<ProbeFile>[small, pngFile('big.png', _limit + 1)]),
    );
    await pumpEventQueue();
    f.worker.tasks.single.completer.complete(doneResult());
    await pumpEventQueue();
    f.shown.single.answer.complete(UploadFitDecision.confirmed);
    final List<ComposerUploadFile> result = (await pending)!;
    expect(result.first.file, same(small));
    expect(result.last.displayFilename, 'big.jpg');
    expect(await result.last.file.length(), 50);
    expect((await result.last.file.readAsBytes()).length, 50);
  });

  test('cancelling stops the work and gives nothing', () async {
    final _Fixture f = _Fixture();
    final Future<List<ComposerUploadFile>?> pending = f.review(
      _files(<ProbeFile>[pngFile('big.png', _limit + 1)]),
    );
    await pumpEventQueue();
    f.shown.single.answer.complete(UploadFitDecision.cancelled);
    expect(await pending, isNull);
    expect(f.worker.tasks.single.cancels, 1);
  });

  test('with nowhere to ask, the standard error is left to happen', () async {
    final _Fixture f = _Fixture();
    final List<ComposerUploadFile> files = _files(<ProbeFile>[
      pngFile('big.png', _limit + 1),
    ]);
    final Future<List<ComposerUploadFile>?> pending = f.review(files);
    await pumpEventQueue();
    f.shown.single.answer.complete(UploadFitDecision.unavailable);
    expect(await pending, same(files));
  });

  test('the real presenter reports a missing window', () async {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    final UploadFitDecision decision =
        await container.read(uploadFitPresenterProvider)(
          testSession(
            files: <ProbeFile>[pngFile('a.png', 200)],
            entries: const <UploadFitEntry>[kTestShrink],
            worker: FakeUploadFitWorker(),
          ),
          maxFileBytes: _limit,
        );
    expect(decision, UploadFitDecision.unavailable);
  });

  test('a file that cannot be read behaves as before', () async {
    final _Fixture f = _Fixture();
    final List<ComposerUploadFile> folder = _files(<ProbeFile>[
      ProbeFile(Uint8List(0))
        ..lengthError = const FileSystemException('is a folder'),
    ]);
    expect(await f.review(folder), same(folder));
    final List<ComposerUploadFile> gone = _files(<ProbeFile>[
      pngFile('a.png', _limit + 1)
        ..readError = const FileSystemException('gone'),
    ]);
    expect(await f.review(gone), same(gone));
    expect(f.shown, isEmpty);
  });

  group('another account', () {
    test('while a file is read', () async {
      final _Fixture f = _Fixture();
      final ProbeFile slow = pngFile('a.png', _limit + 1)
        ..prefixGate = Completer<void>();
      final Future<List<ComposerUploadFile>?> pending = f.review(
        _files(<ProbeFile>[slow]),
      );
      await pumpEventQueue();
      expect(slow.prefixReads, 1);
      f.switchAccount('user-2');
      expect(await pending, isNull);
      slow.prefixGate!.complete();
      await pumpEventQueue();
      expect(f.shown, isEmpty);
    });

    for (final bool ready in <bool>[false, true]) {
      test(ready ? 'when the copy is ready' : 'while working', () async {
        final _Fixture f = _Fixture();
        final Future<List<ComposerUploadFile>?> pending = f.review(
          _files(<ProbeFile>[pngFile('a.png', _limit + 1)]),
        );
        await pumpEventQueue();
        if (ready) {
          f.worker.tasks.single.completer.complete(doneResult());
          await pumpEventQueue();
          expect(f.shown.single.session.state.value.canConfirm, isTrue);
        }
        f.switchAccount(null);
        expect(await pending, isNull);
        expect(f.shown.single.session.state.value.cancelled, isTrue);
        expect(f.shown.single.session.buildResult(), isNull);
        expect(f.worker.tasks.single.cancels, ready ? 0 : 1);

        // The next account gets an offer of its own.
        final Future<List<ComposerUploadFile>?> next = f.review(
          _files(<ProbeFile>[pngFile('b.png', _limit + 1)]),
        );
        await pumpEventQueue();
        expect(f.shown, hasLength(2));
        f.shown.last.answer.complete(UploadFitDecision.cancelled);
        await next;
      });
    }

    test('while waiting in line', () async {
      final _Fixture f = _Fixture();
      final Future<List<ComposerUploadFile>?> first = f.review(
        _files(<ProbeFile>[pngFile('a.png', _limit + 1)]),
      );
      final Future<List<ComposerUploadFile>?> second = f.review(
        _files(<ProbeFile>[pngFile('b.png', _limit + 1)]),
      );
      await pumpEventQueue();
      f.switchAccount('user-2');
      expect(await first, isNull);
      expect(await second, isNull);
      expect(f.shown, hasLength(1));
    });

    test('dropping the gate cancels as well', () async {
      final _Fixture f = _Fixture();
      final Future<List<ComposerUploadFile>?> pending = f.review(
        _files(<ProbeFile>[pngFile('a.png', _limit + 1)]),
      );
      await pumpEventQueue();
      f.container.invalidate(uploadFitGateProvider);
      f.container.read(uploadFitGateProvider);
      expect(await pending, isNull);
      expect(f.shown.single.session.state.value.cancelled, isTrue);
    });
  });

  test('offers are shown one after another', () async {
    final _Fixture f = _Fixture();
    final Future<List<ComposerUploadFile>?> first = f.review(
      _files(<ProbeFile>[pngFile('a.png', _limit + 1)]),
    );
    final ProbeFile waiting = pngFile('b.png', _limit + 1);
    final Future<List<ComposerUploadFile>?> second = f.review(
      _files(<ProbeFile>[waiting]),
    );
    await pumpEventQueue();
    expect(f.shown, hasLength(1));
    expect(waiting.prefixReads, 0);
    f.shown.first.answer.complete(UploadFitDecision.cancelled);
    expect(await first, isNull);
    await pumpEventQueue();
    expect(f.shown, hasLength(2));
    f.shown.last.answer.complete(UploadFitDecision.cancelled);
    expect(await second, isNull);
  });

  test('an unexpected error goes on as before and frees the line', () async {
    final _Fixture f = _Fixture()..presentError = StateError('broken');
    final List<ComposerUploadFile> files = _files(<ProbeFile>[
      pngFile('a.png', _limit + 1),
    ]);
    final Future<List<ComposerUploadFile>?> first = f.review(files);
    final Future<List<ComposerUploadFile>?> second = f.review(files);
    expect(await first, same(files));
    await pumpEventQueue();
    expect(f.shown, hasLength(1));
    f.shown.single.answer.complete(UploadFitDecision.cancelled);
    expect(await second, isNull);
  });
}
