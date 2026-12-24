import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_encoder.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_search.dart';
import 'package:image/image.dart' as img;

import 'support/picture_bytes.dart';
import 'support/upload_fit_fakes.dart';

UploadFitResult _fit(
  Uint8List bytes, {
  int budget = 1 << 20,
  UploadFitLimits limits = kTestLimits,
}) => fitImageSync(
  UploadFitJob(bytes: bytes, budgetBytes: budget, limits: limits),
);

UploadFitDone _done(
  Uint8List bytes, {
  int budget = 1 << 20,
  UploadFitLimits limits = kTestLimits,
}) => _fit(bytes, budget: budget, limits: limits) as UploadFitDone;

img.Image _decoded(UploadFitDone done) => switch (done.format) {
  UploadFitFormat.jpeg => img.decodeJpg(done.bytes)!,
  UploadFitFormat.png => img.decodePng(done.bytes)!,
};

void _expectNear(img.Pixel pixel, int r, int g, int b, {int by = 12}) {
  expect(pixel.r, closeTo(r, by));
  expect(pixel.g, closeTo(g, by));
  expect(pixel.b, closeTo(b, by));
}

/// An ICC profile with nothing but a header, for the colour space [space].
Uint8List _profile(String space) => Uint8List(200)
  ..setAll(16, space.codeUnits)
  ..setAll(36, 'acsp'.codeUnits)
  ..setAll(150, 'profile-marker'.codeUnits);

void main() {
  test('a noisy picture fits its budget and keeps its shape', () {
    final Uint8List source = img.encodePng(noisyPicture(300, 170));
    for (final int budget in <int>[60000, 20000, 6000]) {
      final UploadFitDone done = _done(source, budget: budget);
      expect(done.bytes.length, lessThanOrEqualTo(budget));
      expect(done.format, UploadFitFormat.jpeg);
      expect((done.sourceWidth, done.sourceHeight), (300, 170));
      final img.Image result = _decoded(done);
      expect((result.width, result.height), (done.width, done.height));
      expect(done.height, closeTo(done.width * 170 / 300, 1));
    }
  });

  test('gives up when even the smallest size is too big', () {
    final UploadFitResult result = _fit(
      img.encodePng(noisyPicture(200, 200)),
      budget: 200,
    );
    expect((result as UploadFitFailure).error, UploadFitError.cannotFit);
  });

  test('a camera rotation is applied, not lost', () {
    // Where each quarter's colour ends up for EXIF orientation 1 to 8:
    // the colours at top left and top right.
    const List<int> red = <int>[255, 0, 0];
    const List<int> green = <int>[0, 255, 0];
    const List<int> blue = <int>[0, 0, 255];
    const List<int> white = <int>[255, 255, 255];
    const Map<int, (List<int>, List<int>)> corners =
        <int, (List<int>, List<int>)>{
          1: (red, green),
          2: (green, red),
          3: (white, blue),
          4: (blue, white),
          5: (red, blue),
          6: (blue, red),
          7: (white, green),
          8: (green, white),
        };
    corners.forEach((int orientation, (List<int>, List<int>) expected) {
      final img.Image picture = quarters(64, 32);
      picture.exif.imageIfd.orientation = orientation;
      final UploadFitDone done = _done(img.encodeJpg(picture));
      final img.Image result = _decoded(done);
      final bool turned = orientation >= 5;
      final (int, int) size = turned ? (32, 64) : (64, 32);
      expect((result.width, result.height), size);
      expect((done.sourceWidth, done.sourceHeight), size);
      final (List<int> left, List<int> right) = expected;
      _expectNear(result.getPixel(2, 2), left[0], left[1], left[2]);
      _expectNear(
        result.getPixel(result.width - 3, 2),
        right[0],
        right[1],
        right[2],
      );
      expect(result.exif.imageIfd.hasOrientation, isFalse);
    });
  });

  test('camera, location and text data do not reach the copy', () {
    final img.Image photo = noisyPicture(200, 100);
    photo.exif.imageIfd['Make'] = 'SecretCamera';
    photo.exif.gpsIfd['GPSLatitudeRef'] = img.IfdValueAscii('SecretPlace');
    final Uint8List encoded = img.encodeJpg(photo);
    // A comment segment straight after the start marker.
    const String comment = 'SecretComment';
    final Uint8List jpeg = Uint8List.fromList(<int>[
      0xff, 0xd8, 0xff, 0xfe, 0, comment.length + 2, //
      ...comment.codeUnits,
      ...encoded.skip(2),
    ]);
    final img.Image shot = noisyPicture(200, 100, channels: 4, alpha: 128)
      ..textData = <String, String>{'Author': 'SecretName'};
    final Uint8List png = img.encodePng(shot);
    expect(containsText(jpeg, 'SecretPlace'), isTrue);
    expect(containsText(jpeg, comment), isTrue);
    expect(containsText(png, 'SecretName'), isTrue);

    for (final Uint8List source in <Uint8List>[jpeg, png]) {
      for (final int budget in <int>[1 << 20, 15000]) {
        final UploadFitDone done = _done(source, budget: budget);
        expect(containsText(done.bytes, 'Secret'), isFalse);
        expect(containsText(done.bytes, 'Exif'), isFalse);
      }
    }
  });

  test('an RGB colour profile stays, any other goes', () {
    final img.Image picture = noisyPicture(200, 100);
    UploadFitDone withProfile(Uint8List profile, {int budget = 1 << 20}) {
      picture.iccProfile = img.IccProfile(
        'p',
        img.IccProfileCompression.none,
        profile,
      );
      return _done(img.encodePng(picture), budget: budget);
    }

    bool kept(UploadFitDone done) => containsText(done.bytes, 'profile-marker');
    expect(kept(withProfile(_profile('RGB '))), isTrue);
    expect(kept(withProfile(_profile('RGB '), budget: 15000)), isTrue);
    expect(kept(withProfile(_profile('GRAY'))), isFalse);
    expect(kept(withProfile(Uint8List(50))), isFalse);
  });

  test('transparency is kept, at full size and smaller', () {
    final img.Image picture = noisyPicture(200, 100, channels: 4);
    for (final img.Pixel p in picture) {
      if (p.x < 100) {
        p.a = 0;
      }
    }
    final Uint8List source = img.encodePng(picture);
    for (final int budget in <int>[1 << 20, 15000]) {
      final UploadFitDone done = _done(source, budget: budget);
      expect(done.format, UploadFitFormat.png);
      expect(done.bytes.length, lessThanOrEqualTo(budget));
      final img.Image result = _decoded(done);
      expect(result.getPixel(2, 2).a, 0);
      expect(result.getPixel(result.width - 3, 2).a, 255);
    }
  });

  test('invisible pixels do not tint a soft edge', () {
    // White on see-through black, in a checkerboard so each averaged pixel
    // mixes both.
    final img.Image picture = noisyPicture(200, 200, channels: 4);
    for (final img.Pixel p in picture) {
      if (p.y < 60) {
        (p.x + p.y).isEven
            ? p.setRgba(255, 255, 255, 255)
            : p.setRgba(0, 0, 0, 0);
      }
    }
    final UploadFitDone done = _done(img.encodePng(picture), budget: 30000);
    expect(done.width, lessThan(150));
    final img.Image result = _decoded(done);
    int soft = 0;
    for (final img.Pixel p in result) {
      if (p.y < 60 * done.height ~/ 200 - 1 && p.a > 0) {
        _expectNear(p, 255, 255, 255, by: 2);
        soft += p.a < 255 ? 1 : 0;
      }
    }
    expect(soft, greaterThan(0));
  });

  test('an alpha channel nobody uses does not force a PNG', () {
    final img.Image picture = quarters(64, 32).convert(numChannels: 4);
    final UploadFitDone done = _done(img.encodePng(picture));
    expect(done.format, UploadFitFormat.jpeg);
    final img.Image result = _decoded(done);
    _expectNear(result.getPixel(2, 2), 255, 0, 0);
    _expectNear(result.getPixel(61, 2), 0, 255, 0);
    _expectNear(result.getPixel(2, 29), 0, 0, 255);
  });

  test('palette, 16-bit, grey and BMP pictures keep their colours', () {
    final img.Image base = quarters(64, 32);
    final img.Image grey = img.Image(width: 64, height: 32, numChannels: 1);
    for (final img.Pixel p in grey) {
      p.r = p.x < 32 ? 40 : 200;
    }
    final img.Image greyAlpha = img.Image(
      width: 64,
      height: 32,
      numChannels: 2,
    );
    for (final img.Pixel p in greyAlpha) {
      p.setRgba(200, 0, 0, p.x < 32 ? 0 : 255);
    }
    final Map<String, Uint8List> coloured = <String, Uint8List>{
      'palette': img.encodePng(base.convert(numChannels: 3, withPalette: true)),
      '16-bit': img.encodePng(base.convert(format: img.Format.uint16)),
      'BMP': img.encodeBmp(base),
      '32-bit BMP': img.encodeBmp(base.convert(numChannels: 4)),
    };
    for (final MapEntry<String, Uint8List>(
          key: String name,
          value: Uint8List bytes,
        )
        in coloured.entries) {
      final UploadFitDone done = _done(bytes);
      expect(done.format, UploadFitFormat.jpeg, reason: name);
      final img.Image result = _decoded(done);
      _expectNear(result.getPixel(2, 2), 255, 0, 0);
      _expectNear(result.getPixel(61, 29), 255, 255, 255);
    }

    final img.Image greyResult = _decoded(_done(img.encodePng(grey)));
    _expectNear(greyResult.getPixel(2, 2), 40, 40, 40);
    _expectNear(greyResult.getPixel(61, 2), 200, 200, 200);

    final UploadFitDone alphaDone = _done(img.encodePng(greyAlpha));
    expect(alphaDone.format, UploadFitFormat.png);
    final img.Image alphaResult = _decoded(alphaDone);
    expect(alphaResult.getPixel(2, 2).a, 0);
    expect(alphaResult.getPixel(61, 2).a, 255);
    _expectNear(alphaResult.getPixel(61, 2), 200, 200, 200);
  });

  test('a palette picture is scaled smoothly, not by dropping pixels', () {
    final img.Image picture = noisyPicture(200, 200);
    for (final img.Pixel p in picture) {
      final int v = (p.x + p.y).isEven ? 0 : 255;
      if (p.y < 60) {
        p.setRgb(v, v, v);
      } else {
        // Few enough colours for a palette, still hard to compress.
        final int n = p.r.toInt() & 0xe0;
        p.setRgb(n, p.g.toInt() & 0xc0, n);
      }
    }
    final Uint8List source = img.encodePng(
      picture.convert(numChannels: 3, withPalette: true),
    );
    expect(img.decodePng(source)!.hasPalette, isTrue);
    final UploadFitDone done = _done(
      source,
      budget: 4000,
      limits: const UploadFitLimits(
        maxDecodedPixels: 1000000,
        minLongestSide: 16,
      ),
    );
    expect(done.width, lessThanOrEqualTo(100));
    final img.Pixel p = _decoded(done).getPixel(done.width ~/ 2, 5);
    expect(p.r, inInclusiveRange(40, 215));
  });

  test('a BMP whose fourth byte is zero is not an invisible picture', () {
    final img.Image base = quarters(64, 32).convert(numChannels: 4);
    for (final img.Pixel p in base) {
      p.a = 0;
    }
    final UploadFitDone done = _done(img.encodeBmp(base));
    expect(done.format, UploadFitFormat.jpeg);
    _expectNear(_decoded(done).getPixel(2, 2), 255, 0, 0);
  });

  test('a large baseline JPEG is decoded at half size', () {
    final Uint8List source = img.encodeJpg(quarters(200, 100));
    const UploadFitLimits limits = UploadFitLimits(
      maxDecodedPixels: 100 * 50,
      maxSourcePixels: 200 * 100,
    );
    final UploadFitDone done = _done(source, limits: limits);
    expect((done.width, done.height), (100, 50));
    expect((done.sourceWidth, done.sourceHeight), (200, 100));
    _expectNear(_decoded(done).getPixel(5, 5), 255, 0, 0);

    final UploadFitResult png = _fit(
      img.encodePng(quarters(200, 100)),
      limits: limits,
    );
    expect((png as UploadFitFailure).error, UploadFitError.cannotRead);
  });

  test('damaged data is a reason, never an exception', () {
    final List<Uint8List> sources = <Uint8List>[
      Uint8List(0),
      pngHeader(4, 4),
      jpegHeader(4, 4),
      bmpHeader(4, 4),
      img.encodeGif(quarters(8, 8)),
    ];
    for (final Uint8List whole in <Uint8List>[
      img.encodeJpg(noisyPicture(40, 40)),
      img.encodePng(noisyPicture(40, 40)),
      img.encodeBmp(noisyPicture(40, 40)),
    ]) {
      sources.add(Uint8List.sublistView(whole, 0, whole.length ~/ 2));
    }
    for (final Uint8List source in sources) {
      expect(
        (_fit(source) as UploadFitFailure).error,
        UploadFitError.cannotRead,
      );
    }
  });

  test('a cut-off JPEG is refused wherever it stops', () {
    final Uint8List whole = img.encodeJpg(noisyPicture(400, 300));
    expect(_fit(whole), isA<UploadFitDone>());
    for (final double part in <double>[0.1, 0.5, 0.9]) {
      final Uint8List cut = Uint8List.sublistView(
        whole,
        0,
        (whole.length * part).round(),
      );
      // The decoder itself does not complain, which is why this is checked.
      expect(img.decodeJpg(cut), isNotNull, reason: '$part');
      expect(
        (_fit(cut) as UploadFitFailure).error,
        UploadFitError.cannotRead,
        reason: '$part',
      );
    }
  });

  test('a JPEG that claims more rows than it has is not noticed', () {
    // A known limit, written down in docs/GAMING.md. The end marker is there,
    // so only decoding every block could tell. The copy shows the same blank
    // rows as the original does in other programs.
    final Uint8List jpeg = Uint8List.fromList(
      img.encodeJpg(noisyPicture(64, 32)),
    );
    int frame = 2;
    while (jpeg[frame + 1] != 0xc0) {
      frame += 2 + (jpeg[frame + 2] << 8 | jpeg[frame + 3]);
    }
    expect(jpeg[frame + 6], 32);
    jpeg[frame + 6] = 128;
    final UploadFitDone done = _done(jpeg);
    expect((done.width, done.height), (64, 128));
  });

  test('a header that lies about the size is caught', () {
    final Uint8List jpeg = img.encodeJpg(noisyPicture(64, 32));
    final Uint8List png = img.encodePng(noisyPicture(64, 32));
    // A PNG that claims 60000 x 60000, with a correct checksum.
    final Uint8List huge = Uint8List.fromList(<int>[
      ...kPngSignature,
      ...pngIhdr(60000, 60000),
      ...png.skip(33),
    ]);
    // A PNG that claims more rows than it has.
    final Uint8List tall = Uint8List.fromList(<int>[
      ...kPngSignature,
      ...pngIhdr(64, 900),
      ...png.skip(33),
    ]);
    for (final Uint8List source in <Uint8List>[huge, tall]) {
      expect(
        (_fit(source) as UploadFitFailure).error,
        UploadFitError.cannotRead,
      );
    }
    expect(_fit(jpeg), isA<UploadFitDone>());
  });

  test('the original bytes are not changed', () {
    final Uint8List source = img.encodePng(
      noisyPicture(100, 100, channels: 4, alpha: 90),
    );
    final Uint8List copy = Uint8List.fromList(source);
    _done(source, budget: 15000);
    expect(source, copy);
  });
}
