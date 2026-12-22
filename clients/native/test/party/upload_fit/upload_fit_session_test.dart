import 'dart:io';
import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_encoder.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_search.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_session.dart';

import 'support/upload_fit_fakes.dart';

const UploadFitFailure _cannotFit = UploadFitFailure(UploadFitError.cannotFit);

List<Type> _phases(UploadFitSession session) => <Type>[
  for (final UploadFitItem i in session.state.value.items) i.phase.runtimeType,
];

UploadFitReason _failure(UploadFitSession session, [int index = 0]) =>
    (session.state.value.items[index].phase as UploadFitFailed).reason;

void main() {
  test('works on one picture at a time and keeps the order', () async {
    final FakeUploadFitWorker worker = FakeUploadFitWorker();
    final List<ProbeFile> files = <ProbeFile>[
      pngFile('one.png', 200),
      videoFile('clip.mp4', 5),
      videoFile('long.mp4', 300),
      pngFile('two.png', 200),
    ];
    final List<ComposerUploadFile> added = <ComposerUploadFile>[
      composerUploadFile(files[0], galleryAssetId: 'asset-1'),
      composerUploadFile(files[1]),
      composerUploadFile(files[2]),
      composerUploadFile(files[3], displayFilename: 'My shot.PNG'),
    ];
    final UploadFitSession session = UploadFitSession(
      files: added,
      sizes: const <int>[200, 5, 300, 200],
      entries: const <UploadFitEntry>[
        kTestShrink,
        UploadFitKeep(),
        UploadFitLeaveOut(UploadFitBlock.unsupportedType),
        kTestShrink,
      ],
      limits: kTestLimits,
      worker: worker,
    );
    expect(_phases(session), <Type>[
      UploadFitQueued,
      UploadFitLeftOut,
      UploadFitQueued,
    ]);
    expect(session.state.value.keptCount, 1);
    expect(session.state.value.attachCount, 3);
    expect(files[0].fullReads, 0, reason: 'not before the start');

    session
      ..start()
      ..start();
    await pumpEventQueue();
    expect(worker.tasks, hasLength(1));
    expect(worker.tasks.single.job.budgetBytes, 100);
    expect(files[3].fullReads, 0, reason: 'read just before its turn');
    expect(session.state.value.canConfirm, isFalse);
    expect(session.buildResult(), isNull);

    worker.tasks[0].completer.complete(
      doneResult(sourceWidth: 200, sourceHeight: 400),
    );
    await pumpEventQueue();
    expect(worker.tasks, hasLength(2));
    final UploadFitItem first = session.state.value.items.first;
    expect((first.originalWidth, first.originalHeight), (200, 400));

    worker.tasks[1].completer.complete(doneResult(format: UploadFitFormat.png));
    await pumpEventQueue();
    expect(session.state.value.canConfirm, isTrue);

    final List<ComposerUploadFile> result = session.buildResult()!;
    expect(result.map((ComposerUploadFile f) => f.displayFilename), <String?>[
      'one.jpg',
      null,
      'My shot.PNG',
    ]);
    expect(result[1].file, same(files[1]));
    expect(result[0].galleryAssetId, 'asset-1');
    expect(result[0].file.mimeType, 'image/jpeg');
    expect(await result[0].file.length(), 50);
    expect(result[2].file.mimeType, 'image/png');
  });

  test('a picture that fails is left behind, the rest goes on', () async {
    final FakeUploadFitWorker worker = FakeUploadFitWorker();
    final UploadFitSession session = testSession(
      files: <XFile>[pngFile('a.png', 200), pngFile('b.png', 200)],
      entries: const <UploadFitEntry>[kTestShrink, kTestShrink],
      worker: worker,
    )..start();
    await pumpEventQueue();
    worker.tasks[0].completer.complete(_cannotFit);
    await pumpEventQueue();
    worker.tasks[1].completer.complete(doneResult());
    await pumpEventQueue();
    expect(_failure(session), UploadFitReason.cannotFit);
    expect(session.state.value.attachCount, 1);
    expect(session.buildResult(), hasLength(1));
  });

  test('when every picture fails there is nothing to agree to', () async {
    final UploadFitSession session = testSession(
      files: <XFile>[pngFile('a.png', 200), videoFile('small.mp4', 5)],
      entries: const <UploadFitEntry>[kTestShrink, UploadFitKeep()],
      worker: FakeUploadFitWorker(
        answer: (_) => const UploadFitFailure(UploadFitError.timedOut),
      ),
    )..start();
    await pumpEventQueue();
    expect(_failure(session), UploadFitReason.timedOut);
    expect(session.state.value.nothingToAttach, isTrue);
    expect(session.state.value.canConfirm, isFalse);
    expect(session.buildResult(), isNull);
  });

  test('a file that changed since the plan is judged again', () async {
    final FakeUploadFitWorker worker = FakeUploadFitWorker();
    final ProbeFile nowAnimated = ProbeFile(
      Uint8List.fromList('GIF89a not a png'.codeUnits),
    );
    final ProbeFile nowHuge = pngFile('b.png', 200)
      ..claimedLength = kTestLimits.maxInputBytes + 1;
    final ProbeFile grewWhileRead = pngFile(
      'c.png',
      kTestLimits.maxInputBytes + 1,
    )..claimedLength = 200;
    final ProbeFile gone = pngFile('d.png', 200)
      ..readError = const FileSystemException('gone');
    final ProbeFile wide = ProbeFile(paddedPng(200, width: 5000, height: 5000));
    final List<XFile> files = <XFile>[
      nowAnimated,
      nowHuge,
      grewWhileRead,
      gone,
      wide,
    ];
    final UploadFitSession session = testSession(
      files: files,
      entries: List<UploadFitEntry>.filled(files.length, kTestShrink),
      worker: worker,
    )..start();
    await pumpEventQueue();
    expect(worker.tasks, isEmpty);
    expect(nowHuge.fullReads, 0);
    expect(
      <UploadFitReason>[
        for (int i = 0; i < files.length; i++) _failure(session, i),
      ],
      <UploadFitReason>[
        UploadFitReason.animated,
        UploadFitReason.tooLarge,
        UploadFitReason.tooLarge,
        UploadFitReason.unreadable,
        UploadFitReason.tooLarge,
      ],
    );
  });

  group('cancel', () {
    test('before the start, nothing ever runs', () async {
      final FakeUploadFitWorker worker = FakeUploadFitWorker();
      final ProbeFile file = pngFile('a.png', 200);
      final UploadFitSession session =
          testSession(
              files: <XFile>[file],
              entries: const <UploadFitEntry>[kTestShrink],
              worker: worker,
            )
            ..cancel()
            ..start();
      await pumpEventQueue();
      expect(file.fullReads, 0);
      expect(worker.tasks, isEmpty);
      expect(session.state.value.cancelled, isTrue);
    });

    test('while a file is read, no work starts', () async {
      final FakeUploadFitWorker worker = FakeUploadFitWorker();
      testSession(
          files: <XFile>[pngFile('a.png', 200)],
          entries: const <UploadFitEntry>[kTestShrink],
          worker: worker,
        )
        ..start()
        ..cancel();
      await pumpEventQueue();
      expect(worker.tasks, isEmpty);
    });

    test('while working, the task stops and a late answer is lost', () async {
      final FakeUploadFitWorker worker = FakeUploadFitWorker();
      final UploadFitSession session = testSession(
        files: <XFile>[pngFile('a.png', 200), pngFile('b.png', 200)],
        entries: const <UploadFitEntry>[kTestShrink, kTestShrink],
        worker: worker,
      )..start();
      await pumpEventQueue();
      int changes = 0;
      session.state.addListener(() => changes++);
      session
        ..cancel()
        ..cancel();
      expect(worker.tasks.single.cancels, 1);
      expect(changes, 1);
      worker.tasks.single.completer.complete(doneResult());
      await pumpEventQueue();
      expect(changes, 1);
      expect(worker.tasks, hasLength(1));
      expect(session.buildResult(), isNull);
    });

    test('when ready, the result is gone', () async {
      final UploadFitSession session = testSession(
        files: <XFile>[pngFile('a.png', 200)],
        entries: const <UploadFitEntry>[kTestShrink],
        worker: FakeUploadFitWorker(answer: (_) => doneResult()),
      )..start();
      await pumpEventQueue();
      expect(session.state.value.canConfirm, isTrue);
      session.cancel();
      expect(session.state.value.canConfirm, isFalse);
      expect(session.buildResult(), isNull);
    });
  });

  test('names get the extension of the new format', () {
    const UploadFitFormat jpeg = UploadFitFormat.jpeg;
    const UploadFitFormat png = UploadFitFormat.png;
    for (final (String name, UploadFitFormat format, String expected)
        in <(String, UploadFitFormat, String)>[
          ('shot.png', jpeg, 'shot.jpg'),
          ('shot.PNG', jpeg, 'shot.jpg'),
          ('photo.jpeg', jpeg, 'photo.jpeg'),
          ('photo.JPG', jpeg, 'photo.JPG'),
          ('photo.jpg', png, 'photo.png'),
          ('desktop.bmp', jpeg, 'desktop.jpg'),
          ('attachment.bin', jpeg, 'attachment.jpg'),
          ('raid.final.png', jpeg, 'raid.final.jpg'),
          ('shot', jpeg, 'shot.jpg'),
          ('shot.', jpeg, 'shot.jpg'),
          ('.screenshot', jpeg, '.screenshot.jpg'),
          ('Clip 12.30.45', jpeg, 'Clip 12.30.45.jpg'),
          ('v1. Final boss', jpeg, 'v1. Final boss.jpg'),
          ('', jpeg, 'image.jpg'),
          ('.', jpeg, 'image.jpg'),
        ]) {
      expect(fittedFilename(name, format), expected, reason: name);
    }
  });
}
