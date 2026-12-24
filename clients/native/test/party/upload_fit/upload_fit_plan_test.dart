import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validator.dart';
import 'package:fluxer_app/features/chat/utils/attachments/multipart_utils.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';

const int _mb = 1024 * 1024;
const UploadFitLimits _limits = UploadFitLimits.desktop;

const ShrinkableStill _still = ShrinkableStill(
  format: StillImageFormat.png,
  width: 3840,
  height: 2160,
);

UploadFitCandidate _picture(int size, {StillImageProbe probe = _still}) =>
    UploadFitCandidate(
      name: '',
      contentType: 'image/png',
      size: size,
      probe: probe,
    );

UploadFitCandidate _video(int size) =>
    _picture(size, probe: const NotShrinkable(UploadFitBlock.unsupportedType));

UploadFitPlan _plan(
  List<UploadFitCandidate> files, {
  int max = 25 * _mb,
  bool direct = true,
  int currentCount = 0,
}) => planUploadFit(
  files: files,
  currentCount: currentCount,
  maxAttachments: 10,
  maxFileBytes: max,
  directUploads: direct,
  limits: _limits,
);

List<UploadFitEntry> _entries(UploadFitPlan plan) =>
    (plan as UploadFitOffer).entries;

ShrinkableStill _sized(
  int width,
  int height, {
  StillImageFormat format = StillImageFormat.jpeg,
  bool progressive = false,
}) => ShrinkableStill(
  format: format,
  width: width,
  height: height,
  progressive: progressive,
);

/// Asks the real check about the batch with every budget used up.
Future<FileUploadValidationResult> _validate(
  List<UploadFitCandidate> files,
  List<UploadFitEntry> entries, {
  required int max,
  required bool direct,
}) =>
    FileUploadValidator(
      maxAttachments: 10,
      maxFileBytes: max,
      maxMultipartRequestBytes: max,
    ).validateAddFiles(
      currentCount: 0,
      newFiles: <XFile>[
        for (int i = 0; i < files.length; i++)
          if (entries[i] is! UploadFitLeaveOut)
            XFile.fromData(
              Uint8List(0),
              mimeType: 'image/jpeg',
              length: switch (entries[i]) {
                UploadFitShrink(:final int budgetBytes) => budgetBytes,
                _ => files[i].size,
              },
            ),
      ],
      multipartPayloadPreview: direct
          ? null
          : const <String, dynamic>{'content': ''},
    );

void main() {
  group('limits', () {
    StillCheck check(ShrinkableStill still) =>
        checkStillAgainstLimits(still, _limits);

    test('sides', () {
      expect(check(_sized(0, 10)).block, UploadFitBlock.unreadable);
      expect(check(_sized(10, 0)).block, UploadFitBlock.unreadable);
      expect(check(_sized(30000, 10)).block, isNull);
      expect(check(_sized(30001, 10)).block, UploadFitBlock.tooLarge);
      expect(check(_sized(10, 30001)).block, UploadFitBlock.tooLarge);
      expect(
        check(_sized(0x7fffffffffffffff, 0x7fffffffffffffff)).block,
        UploadFitBlock.tooLarge,
      );
    });

    test('pixels, exactly at the cap and one row over', () {
      for (final StillImageFormat format in StillImageFormat.values) {
        expect(check(_sized(8000, 5000, format: format)), (
          decodeScale: 1,
          block: null,
        ));
      }
      expect(check(_sized(8000, 5001)), (decodeScale: 2, block: null));
      expect(
        check(_sized(8000, 5001, progressive: true)).block,
        UploadFitBlock.tooLarge,
      );
      expect(
        check(_sized(8000, 5001, format: StillImageFormat.png)).block,
        UploadFitBlock.tooLarge,
      );
      expect(
        check(_sized(8000, 5001, format: StillImageFormat.bmp)).block,
        UploadFitBlock.tooLarge,
      );
      expect(check(_sized(8000, 8000)).block, isNull);
      expect(check(_sized(8000, 8001)).block, UploadFitBlock.tooLarge);
    });

    test('the decode scale is the smallest that fits', () {
      const UploadFitLimits tight = UploadFitLimits(maxDecodedPixels: 1000000);
      int scale(int side) =>
          checkStillAgainstLimits(_sized(side, side), tight).decodeScale;
      expect(scale(1000), 1);
      expect(scale(2000), 2);
      expect(scale(2001), 4, reason: 'halves round up');
      expect(scale(8000), 8);
      expect(
        checkStillAgainstLimits(
          _sized(8000, 8000),
          const UploadFitLimits(maxDecodedPixels: 1000),
        ).block,
        UploadFitBlock.tooLarge,
      );
    });
  });

  test('nothing to do passes through', () {
    expect(_plan(<UploadFitCandidate>[]), isA<UploadFitPassThrough>());
    expect(
      _plan(<UploadFitCandidate>[_picture(25 * _mb)]),
      isA<UploadFitPassThrough>(),
      reason: 'exactly at the limit',
    );
    expect(
      _plan(<UploadFitCandidate>[_picture(26 * _mb)], currentCount: 10),
      isA<UploadFitPassThrough>(),
      reason: 'too many attachments is another error',
    );
    expect(
      _plan(<UploadFitCandidate>[_picture(20 * _mb), _picture(20 * _mb)]),
      isA<UploadFitPassThrough>(),
      reason: 'direct uploads have no total',
    );
  });

  test('one byte over is offered, with 2% to spare', () {
    final List<UploadFitEntry> entries = _entries(
      _plan(<UploadFitCandidate>[_picture(25 * _mb + 1)]),
    );
    expect(
      (entries.single as UploadFitShrink).budgetBytes,
      25 * _mb - (25 * _mb / 50).ceil(),
    );
  });

  test('a file that cannot shrink is left out only beside one that can', () {
    expect(
      _plan(<UploadFitCandidate>[_video(26 * _mb)]),
      isA<UploadFitPassThrough>(),
    );
    expect(
      _plan(<UploadFitCandidate>[_video(26 * _mb), _picture(1)]),
      isA<UploadFitPassThrough>(),
    );
    final List<UploadFitEntry> entries = _entries(
      _plan(<UploadFitCandidate>[
        _picture(100),
        _video(26 * _mb),
        _picture(30 * _mb),
        _video(5),
      ]),
    );
    expect(entries[0], isA<UploadFitKeep>());
    expect(
      (entries[1] as UploadFitLeaveOut).reason,
      UploadFitBlock.unsupportedType,
    );
    expect(entries[2], isA<UploadFitShrink>());
    expect(entries[3], isA<UploadFitKeep>());
  });

  test('too many pixels or bytes is a reason of its own', () {
    final List<UploadFitEntry> entries = _entries(
      _plan(<UploadFitCandidate>[
        _picture(30 * _mb),
        _picture(
          30 * _mb,
          probe: _sized(9000, 9000, format: StillImageFormat.png),
        ),
        _picture(65 * _mb),
        _picture(30 * _mb, probe: _sized(9000, 7000)),
      ]),
    );
    expect(entries[0], isA<UploadFitShrink>());
    expect((entries[1] as UploadFitLeaveOut).reason, UploadFitBlock.tooLarge);
    expect((entries[2] as UploadFitLeaveOut).reason, UploadFitBlock.tooLarge);
    expect((entries[3] as UploadFitShrink).decodeScale, 2);
  });

  test('a limit too low for any picture passes through', () {
    expect(
      _plan(<UploadFitCandidate>[_picture(100000)], max: 60 * 1024),
      isA<UploadFitPassThrough>(),
    );
  });

  group('one request for everything', () {
    UploadFitPlan plan(List<UploadFitCandidate> files, {int max = 10 * _mb}) =>
        _plan(files, max: max, direct: false);

    test('starts exactly where the standard check refuses', () {
      final int overhead = estimateMultipartMessageRequestBytes(
        payload: const <String, dynamic>{'content': ''},
        files: <({String name, int size, String contentType})>[
          (name: '', size: 0, contentType: 'image/png'),
        ],
      );
      final int most = 10 * _mb - overhead;
      expect(
        plan(<UploadFitCandidate>[_picture(most)]),
        isA<UploadFitPassThrough>(),
      );
      expect(
        plan(<UploadFitCandidate>[_picture(most + 1)]),
        isA<UploadFitOffer>(),
      );
    });

    test('pictures under their share stay and give their room away', () {
      final List<UploadFitEntry> entries = _entries(
        plan(<UploadFitCandidate>[
          _picture(8 * _mb),
          _picture(1 * _mb),
          _picture(7 * _mb),
        ]),
      );
      expect(entries[1], isA<UploadFitKeep>());
      final int a = (entries[0] as UploadFitShrink).budgetBytes;
      final int b = (entries[2] as UploadFitShrink).budgetBytes;
      expect(a, b);
      expect(a, greaterThan(4 * _mb));
      expect(a, lessThan(4.5 * _mb));
    });

    test('files that cannot shrink are paid for first', () {
      final List<UploadFitEntry> entries = _entries(
        plan(<UploadFitCandidate>[_video(6 * _mb), _picture(8 * _mb)]),
      );
      expect(entries[0], isA<UploadFitKeep>());
      expect(
        (entries[1] as UploadFitShrink).budgetBytes,
        inInclusiveRange(3.7 * _mb, 4 * _mb),
      );
      expect(
        plan(<UploadFitCandidate>[_video(9.9 * _mb ~/ 1), _picture(8 * _mb)]),
        isA<UploadFitPassThrough>(),
        reason: 'no room left',
      );
    });

    test('a room too small for a picture leaves it out', () {
      // Leaves about 40 KB, under the smallest useful budget.
      final int video = 10 * _mb - (10 * _mb / 50).ceil() - 65 * 1024;
      expect(
        plan(<UploadFitCandidate>[_video(video), _picture(8 * _mb)]),
        isA<UploadFitPassThrough>(),
      );
    });
  });

  test('every planned batch passes the real check', () async {
    final List<List<UploadFitCandidate>> batches = <List<UploadFitCandidate>>[
      <UploadFitCandidate>[_picture(31 * _mb)],
      <UploadFitCandidate>[_picture(31 * _mb), _picture(9 * _mb)],
      <UploadFitCandidate>[_picture(31 * _mb), _video(20 * _mb), _video(90)],
      <UploadFitCandidate>[for (int i = 1; i <= 10; i++) _picture(i * 6 * _mb)],
      <UploadFitCandidate>[_video(40 * _mb), _picture(26 * _mb), _picture(1)],
    ];
    for (final bool direct in <bool>[true, false]) {
      for (final int max in <int>[25 * _mb, 21 * _mb]) {
        for (final List<UploadFitCandidate> files in batches) {
          final List<UploadFitEntry> entries = _entries(
            _plan(files, max: max, direct: direct),
          );
          expect(entries, hasLength(files.length));
          final FileUploadValidationResult result = await _validate(
            files,
            entries,
            max: max,
            direct: direct,
          );
          expect(result.error, isNull, reason: 'direct $direct, max $max');
        }
      }
    }
  });
}
