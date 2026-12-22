import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:image/image.dart' as img;

import 'support/picture_bytes.dart';

const StillImageProbe _unreadable = NotShrinkable(UploadFitBlock.unreadable);
const StillImageProbe _unsupported = NotShrinkable(
  UploadFitBlock.unsupportedType,
);
const StillImageProbe _animated = NotShrinkable(UploadFitBlock.animated);

ShrinkableStill _still(
  StillImageFormat format,
  int width,
  int height, {
  bool progressive = false,
}) => ShrinkableStill(
  format: format,
  width: width,
  height: height,
  progressive: progressive,
);

Uint8List _bytes(List<int> values) => Uint8List.fromList(values);

void main() {
  test('reads the size of each supported format', () {
    expect(
      probeStillImage(pngHeader(3840, 2160)),
      _still(StillImageFormat.png, 3840, 2160),
    );
    for (final int sof in <int>[0xc0, 0xc1]) {
      expect(
        probeStillImage(jpegHeader(1920, 1080, sof: sof)),
        _still(StillImageFormat.jpeg, 1920, 1080),
      );
    }
    expect(
      probeStillImage(jpegHeader(1920, 1080, sof: 0xc2)),
      _still(StillImageFormat.jpeg, 1920, 1080, progressive: true),
    );
    expect(
      probeStillImage(bmpHeader(800, 600)),
      _still(StillImageFormat.bmp, 800, 600),
    );
    expect(
      probeStillImage(bmpHeader(800, -600)),
      _still(StillImageFormat.bmp, 800, 600),
      reason: 'top row first',
    );
    expect(
      probeStillImage(pngHeader(65535, 65535)),
      _still(StillImageFormat.png, 65535, 65535),
    );
    expect(
      probeStillImage(jpegHeader(65535, 65535)),
      _still(StillImageFormat.jpeg, 65535, 65535),
    );
  });

  test('agrees with real encoders', () {
    final img.Image picture = noisyPicture(33, 21);
    expect(
      probeStillImage(img.encodePng(picture)),
      _still(StillImageFormat.png, 33, 21),
    );
    expect(
      probeStillImage(img.encodeJpg(picture)),
      _still(StillImageFormat.jpeg, 33, 21),
    );
    expect(
      probeStillImage(img.encodeBmp(picture)),
      _still(StillImageFormat.bmp, 33, 21),
    );
  });

  test('a header cut off at any byte is not a picture', () {
    // The PNG is complete once the type of its first IDAT is there, the
    // JPEG once its two sides are, the BMP once its compression is.
    final Map<Uint8List, int> complete = <Uint8List, int>{
      pngHeader(4, 4): 33 + 8,
      jpegHeader(4, 4): 2 + 6 + 2 + 8,
      bmpHeader(4, 4): 34,
    };
    for (final MapEntry<Uint8List, int>(key: Uint8List bytes, value: int needed)
        in complete.entries) {
      for (int n = 0; n <= bytes.length; n++) {
        final StillImageProbe probe = probeStillImage(
          Uint8List.sublistView(bytes, 0, n),
        );
        expect(
          probe,
          n < needed ? isA<NotShrinkable>() : isA<ShrinkableStill>(),
          reason: 'first bytes ${bytes.take(2)}, cut at $n',
        );
      }
    }
  });

  test('animation is told apart from data that looks like it', () {
    expect(
      probeStillImage(
        pngHeader(4, 4, before: pngChunk('acTL', List<int>.filled(8, 0))),
      ),
      _animated,
    );
    expect(
      probeStillImage(pngHeader(4, 4, idat: 'xxacTLxx'.codeUnits)),
      _still(StillImageFormat.png, 4, 4),
    );
    expect(
      probeStillImage(
        pngHeader(4, 4, before: pngChunk('tEXt', 'acTL'.codeUnits)),
      ),
      _still(StillImageFormat.png, 4, 4),
    );
    expect(probeStillImage(_bytes('GIF89a      '.codeUnits)), _animated);
  });

  test('HDR PNGs are left alone, wide-gamut SDR ones are not', () {
    for (final int transfer in <int>[16, 18]) {
      expect(
        probeStillImage(
          pngHeader(4, 4, before: pngChunk('cICP', <int>[9, transfer, 0, 1])),
        ),
        _unsupported,
      );
    }
    expect(
      probeStillImage(
        pngHeader(4, 4, before: pngChunk('cICP', <int>[12, 13, 0, 1])),
      ),
      _still(StillImageFormat.png, 4, 4),
    );
  });

  test('odd PNG chunk lengths end the walk', () {
    expect(
      probeStillImage(pngHeader(4, 4, before: pngChunk('tIME', const <int>[]))),
      _still(StillImageFormat.png, 4, 4),
      reason: 'zero length',
    );
    expect(
      probeStillImage(
        pngHeader(
          4,
          4,
          before: pngChunk('tEXt', <int>[1], claimedLength: 0xffffffff),
        ),
      ),
      _unreadable,
    );
    expect(probeStillImage(pngHeader(0, 4)), _unreadable);
    expect(probeStillImage(pngHeader(4, 0)), _unreadable);
  });

  test('odd JPEG segments end the walk', () {
    expect(
      probeStillImage(jpegHeader(4, 4, before: <int>[0xff, 0xe1, 0, 0])),
      _unreadable,
      reason: 'zero length',
    );
    expect(
      probeStillImage(jpegHeader(4, 4, before: <int>[0xff, 0xe1, 0xff, 0xff])),
      _unreadable,
      reason: 'longer than the prefix',
    );
    expect(
      probeStillImage(jpegHeader(4, 4, before: <int>[0xff, 0xda, 0, 2])),
      _unreadable,
      reason: 'pixel data before a size',
    );
    expect(
      probeStillImage(
        jpegHeader(4, 4, before: <int>[0xff, 0xff, 0xff, 0xc4, 0, 2]),
      ),
      _still(StillImageFormat.jpeg, 4, 4),
      reason: 'fill bytes, and a table that shares the 0xCx range',
    );
    expect(probeStillImage(jpegHeader(4, 0)), _unreadable);
    for (final int sof in <int>[0xc3, 0xc5, 0xc9, 0xca, 0xcf]) {
      expect(probeStillImage(jpegHeader(4, 4, sof: sof)), _unsupported);
    }
    expect(probeStillImage(jpegHeader(4, 4, precision: 12)), _unsupported);
  });

  test('BMP kinds the decoder cannot read are named as such', () {
    expect(probeStillImage(bmpHeader(4, 4, headerSize: 12)), _unsupported);
    expect(probeStillImage(bmpHeader(4, 4, headerSize: 9999)), _unsupported);
    expect(probeStillImage(bmpHeader(4, 4, compression: 1)), _unsupported);
    expect(probeStillImage(bmpHeader(4, 4, bits: 2)), _unsupported);
    expect(probeStillImage(bmpHeader(0, 4)), _unreadable);
    expect(probeStillImage(bmpHeader(-4, 4)), _unreadable);
    expect(
      probeStillImage(bmpHeader(4, 4, bits: 32, compression: 3)),
      _still(StillImageFormat.bmp, 4, 4),
    );
  });

  test('everything else is unsupported', () {
    final Map<String, List<int>> others = <String, List<int>>{
      'WebP': 'RIFF    WEBPVP8 '.codeUnits,
      'HEIC': <int>[0, 0, 0, 24, ...'ftypheic'.codeUnits],
      'AVIF': <int>[0, 0, 0, 24, ...'ftypavif'.codeUnits],
      'MP4': <int>[0, 0, 0, 24, ...'ftypisom'.codeUnits],
      'TIFF': <int>[0x49, 0x49, 42, 0, 8, 0, 0, 0],
      'JPEG XR': <int>[0x49, 0x49, 0xbc, 1, 8, 0, 0, 0],
      'SVG': '<svg xmlns="x">'.codeUnits,
      'empty': <int>[],
    };
    for (final MapEntry<String, List<int>>(
          key: String name,
          value: List<int> bytes,
        )
        in others.entries) {
      expect(probeStillImage(_bytes(bytes)), _unsupported, reason: name);
    }
  });

  test('random bytes never throw', () {
    final math.Random random = math.Random(42);
    final List<Uint8List> starts = <Uint8List>[
      _bytes(kPngSignature),
      _bytes(<int>[...kPngSignature, ...pngIhdr(4, 4)]),
      _bytes(<int>[0xff, 0xd8, 0xff]),
      _bytes(<int>[0x42, 0x4d]),
      Uint8List(0),
    ];
    for (int i = 0; i < 5000; i++) {
      final Uint8List start = starts[i % starts.length];
      final Uint8List tail = Uint8List(random.nextInt(200));
      for (int j = 0; j < tail.length; j++) {
        // Many 0xFF, so JPEG markers turn up.
        tail[j] = random.nextInt(4) == 0 ? 0xff : random.nextInt(256);
      }
      probeStillImage(_bytes(<int>[...start, ...tail]));
    }
  });

  group('jpegReachesEnd', () {
    const List<int> scan = <int>[0xff, 0xda, 0, 3, 9, 1, 0xff, 0, 2];
    const List<int> end = <int>[0xff, 0xd9];
    bool reaches(List<int> body) =>
        jpegReachesEnd(Uint8List.fromList(<int>[0xff, 0xd8, ...body]));

    test('needs an end marker after the pixel data', () {
      expect(reaches(<int>[...scan, ...end]), isTrue);
      expect(reaches(<int>[...scan, ...end, 1, 2, 3]), isTrue);
      expect(reaches(<int>[...scan, 0xff, 0xd3, 7, 0xff, ...end]), isTrue);
      expect(reaches(scan), isFalse);
      expect(reaches(<int>[...scan, 0xff]), isFalse);
      expect(reaches(end), isFalse);
    });

    test('an end marker inside a segment does not count', () {
      const List<int> thumbnail = <int>[0xff, 0xe1, 0, 4, ...end];
      expect(reaches(<int>[...thumbnail, ...scan]), isFalse);
      expect(reaches(<int>[...scan, ...thumbnail]), isFalse);
      expect(reaches(<int>[...thumbnail, ...scan, ...end]), isTrue);
    });

    test('never throws or hangs on random bytes', () {
      final math.Random random = math.Random(11);
      for (int i = 0; i < 2000; i++) {
        reaches(<int>[
          for (int n = random.nextInt(40); n > 0; n--)
            if (random.nextInt(3) == 0) 0xff else random.nextInt(256),
        ]);
      }
    });
  });
}
