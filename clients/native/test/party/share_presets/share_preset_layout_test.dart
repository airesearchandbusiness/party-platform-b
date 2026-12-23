import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/share_presets/share_preset_layout.dart';

void main() {
  test('one row where the labels have room, else two by two', () {
    int columns(double width, double textScale) => sharePresetColumns(
      frameWidth: width,
      padding: 12,
      textScale: textScale,
    );
    expect(columns(1133, 1), 4);
    expect(columns(1133, 1.5), 4);
    expect(columns(650, 1), 4);
    expect(columns(650, 1.5), 2);
    expect(columns(384, 1), 2);
    expect(columns(384, 1.5), 2);
  });

  // (frame height, text scale, rows) -> what fits.
  final Map<(double, double, int), SharePresetBarSpace> table =
      <(double, double, int), SharePresetBarSpace>{
        (720, 1, 2): SharePresetBarSpace.full,
        (520, 1, 2): SharePresetBarSpace.full,
        (460, 1, 2): SharePresetBarSpace.noNote,
        (410, 1, 2): SharePresetBarSpace.hidden,
        (460, 1.5, 2): SharePresetBarSpace.hidden,
        (490, 1.5, 2): SharePresetBarSpace.noNote,
        (720, 1.5, 2): SharePresetBarSpace.full,
        (713, 1, 1): SharePresetBarSpace.full,
        (380, 1, 1): SharePresetBarSpace.noNote,
        (340, 1, 1): SharePresetBarSpace.hidden,
      };
  for (final MapEntry<(double, double, int), SharePresetBarSpace> entry
      in table.entries) {
    test('${entry.key} is ${entry.value.name}', () {
      final (double height, double textScale, int rows) = entry.key;
      expect(
        sharePresetBarSpace(
          frameHeight: height,
          padding: 12,
          textScale: textScale,
          rows: rows,
        ),
        entry.value,
      );
    });
  }

  test('a shorter picker never shows more', () {
    int last = SharePresetBarSpace.full.index;
    for (double height = 800; height > 0; height -= 5) {
      final int now = sharePresetBarSpace(
        frameHeight: height,
        padding: 12,
        textScale: 1,
        rows: 2,
      ).index;
      expect(now, greaterThanOrEqualTo(last), reason: '$height');
      last = now;
    }
    expect(last, SharePresetBarSpace.hidden.index);
  });
}
