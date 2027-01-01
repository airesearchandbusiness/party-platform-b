import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_placement.dart';

/// A monitor whose work area is [physical], as the plugin reports it: in the
/// monitor's own logical pixels.
DesktopDisplay _display(Rect physical, double scale) => DesktopDisplay(
  workArea: Rect.fromLTRB(
    (physical.left / scale).roundToDouble(),
    (physical.top / scale).roundToDouble(),
    (physical.right / scale).roundToDouble(),
    (physical.bottom / scale).roundToDouble(),
  ),
  scale: scale,
);

const Size _defaultSize = Size(1280, 800);

WindowsWindowPlacement? _place({
  required List<DesktopDisplay> displays,
  Rect? physical,
  double ratio = 1,
  bool withRatio = true,
}) => windowsWindowPlacement(
  savedBounds: physical == null
      ? null
      : Rect.fromLTWH(
          physical.left / ratio,
          physical.top / ratio,
          physical.width / ratio,
          physical.height / ratio,
        ),
  savedRatio: withRatio ? ratio : null,
  defaultSize: _defaultSize,
  displays: displays,
  primary: displays.firstOrNull,
);

void main() {
  final DesktopDisplay primary4k = _display(
    const Rect.fromLTRB(0, 0, 3840, 2100),
    1.5,
  );
  final DesktopDisplay right1080 = _display(
    const Rect.fromLTRB(3840, 0, 5760, 1040),
    1,
  );

  group('windowsWindowPlacement', () {
    test('a window on a 100% monitor right of a 150% primary comes back to '
        'the same pixels', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[primary4k, right1080],
        physical: const Rect.fromLTWH(3900, 100, 1280, 800),
      )!;

      expect(placed.physicalBounds, const Rect.fromLTWH(3900, 100, 1280, 800));
      expect(placed.scale, 1);
    });

    test('a window on a 150% monitor right of a 100% primary comes back to '
        'the same pixels', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[
          _display(const Rect.fromLTRB(0, 0, 1920, 1040), 1),
          _display(const Rect.fromLTRB(1920, 0, 5760, 2100), 1.5),
        ],
        physical: const Rect.fromLTWH(2000, 90, 1500, 1200),
        ratio: 1.5,
      )!;

      expect(placed.physicalBounds, const Rect.fromLTWH(2000, 90, 1500, 1200));
      expect(placed.scale, 1.5);
    });

    test('negative coordinates on a monitor left of and above the primary '
        'survive', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[
          primary4k,
          _display(const Rect.fromLTRB(-2400, -1350, 0, -50), 1.25),
        ],
        physical: const Rect.fromLTWH(-2000, -1300, 1250, 1000),
        ratio: 1.25,
      )!;

      expect(
        placed.physicalBounds,
        const Rect.fromLTWH(-2000, -1300, 1250, 1000),
      );
      expect(placed.scale, 1.25);
    });

    test('a window whose monitor is gone is centred on the primary monitor, '
        'at the remembered size', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[
          primary4k,
          _display(const Rect.fromLTRB(-1920, 0, 0, 1040), 1),
        ],
        physical: const Rect.fromLTWH(3900, 100, 1000, 800),
      )!;

      expect(placed.physicalBounds, const Rect.fromLTWH(1170, 450, 1500, 1200));
      expect(placed.scale, 1.5);
    });

    test('a gone monitor with one scale left leaves centring to the '
        'plugin', () {
      expect(
        _place(
          displays: <DesktopDisplay>[primary4k],
          physical: const Rect.fromLTWH(3900, 100, 1000, 800),
        ),
        isNull,
      );
    });

    test('a saved state without a ratio is used when all monitors share a '
        'scale', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[
          _display(const Rect.fromLTRB(0, 0, 2560, 1380), 1.25),
          _display(const Rect.fromLTRB(2560, 0, 5120, 1380), 1.25),
        ],
        physical: const Rect.fromLTWH(3000, 100, 1500, 1000),
        ratio: 1.25,
        withRatio: false,
      )!;

      expect(placed.physicalBounds, const Rect.fromLTWH(3000, 100, 1500, 1000));
    });

    test('a saved state without a ratio is centred when the scales '
        'differ', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[primary4k, right1080],
        physical: const Rect.fromLTWH(3900, 100, 1200, 800),
        withRatio: false,
      )!;

      expect(placed.physicalBounds, const Rect.fromLTWH(1020, 450, 1800, 1200));
    });

    test('an unusable ratio counts as none', () {
      for (final double ratio in <double>[0, -1, double.nan, double.infinity]) {
        expect(
          windowsWindowPlacement(
            savedBounds: const Rect.fromLTWH(3900, 100, 1200, 800),
            savedRatio: ratio,
            defaultSize: _defaultSize,
            displays: <DesktopDisplay>[primary4k, right1080],
            primary: primary4k,
          )?.physicalBounds.left,
          1020,
          reason: '$ratio',
        );
      }
    });

    test('a first launch opens centred on the primary monitor when the '
        'scales differ', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[primary4k, right1080],
      )!;

      expect(placed.physicalBounds, const Rect.fromLTWH(960, 450, 1920, 1200));
    });

    test('a window partly past the edge is pulled back onto its monitor', () {
      final WindowsWindowPlacement placed = _place(
        displays: <DesktopDisplay>[primary4k, right1080],
        physical: const Rect.fromLTWH(5400, 900, 1280, 800),
      )!;

      expect(placed.physicalBounds, const Rect.fromLTWH(4480, 240, 1280, 800));
    });

    test('no displays leaves centring to the plugin', () {
      expect(
        _place(
          displays: const <DesktopDisplay>[],
          physical: const Rect.fromLTWH(100, 100, 1280, 800),
        ),
        isNull,
      );
    });

    test('saving and restoring repeatedly never shrinks or moves the '
        'window', () {
      for (final double scale in <double>[1, 1.1, 1.25, 1.5, 1.75, 2.25]) {
        final List<DesktopDisplay> displays = <DesktopDisplay>[
          _display(const Rect.fromLTRB(0, 0, 3840, 2100), scale),
          _display(const Rect.fromLTRB(3840, 0, 5760, 1040), 1),
        ];
        WindowsWindowPlacement placed = _place(
          displays: displays,
          physical: const Rect.fromLTWH(301, 203, 1283, 1007),
          ratio: scale,
        )!;
        final Rect first = placed.physicalBounds;
        for (int i = 0; i < 10; i++) {
          placed = windowsWindowPlacement(
            savedBounds: placed.logicalBounds,
            savedRatio: placed.scale,
            defaultSize: _defaultSize,
            displays: displays,
            primary: displays.first,
          )!;
        }
        expect(placed.physicalBounds, first, reason: '$scale');
      }
    });
  });
}
