import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/os_quiet/fullscreen_placement.dart';

/// Monitor 1, the primary: 1920 x 1080 at the origin.
const ScreenRect _primary = ScreenRect(0, 0, 1920, 1080);

void main() {
  group('screenRectsIntersect', () {
    test('rectangles that only touch at an edge do not intersect', () {
      expect(
        screenRectsIntersect(_primary, const ScreenRect(1920, 0, 3840, 1080)),
        isFalse,
      );
      expect(
        screenRectsIntersect(_primary, const ScreenRect(0, 1080, 1920, 2160)),
        isFalse,
      );
    });

    test('one shared pixel intersects, either way round', () {
      const ScreenRect other = ScreenRect(1919, 1079, 2000, 1200);
      expect(screenRectsIntersect(_primary, other), isTrue);
      expect(screenRectsIntersect(other, _primary), isTrue);
    });
  });

  group('screenRectContains', () {
    test('a rectangle contains itself and what is inside, not the reverse', () {
      const ScreenRect inner = ScreenRect(10, 10, 100, 100);
      expect(screenRectContains(_primary, _primary), isTrue);
      expect(screenRectContains(_primary, inner), isTrue);
      expect(screenRectContains(inner, _primary), isFalse);
    });

    test('each side may spill over by the slack and no more', () {
      const List<ScreenRect> spilling = <ScreenRect>[
        ScreenRect(-3, 0, 100, 100),
        ScreenRect(0, -3, 100, 100),
        ScreenRect(0, 0, 1923, 100),
        ScreenRect(0, 0, 100, 1083),
      ];
      for (final ScreenRect inner in spilling) {
        expect(screenRectContains(_primary, inner), isFalse);
        expect(screenRectContains(_primary, inner, slack: 2), isFalse);
        expect(screenRectContains(_primary, inner, slack: 3), isTrue);
      }
    });
  });

  group('resolveFullScreenPlacement', () {
    final List<(String, ScreenRect?, ScreenRect?, bool, FullScreenPlacement)>
    cases = <(String, ScreenRect?, ScreenRect?, bool, FullScreenPlacement)>[
      (
        'Party on a monitor to the right',
        _primary,
        const ScreenRect(2000, 100, 3000, 900),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'Party on a monitor to the left, at negative coordinates',
        _primary,
        const ScreenRect(-1800, 50, -200, 1000),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'the game on a monitor left of the primary, Party on the primary',
        const ScreenRect(-2560, -360, 0, 1080),
        const ScreenRect(100, 100, 900, 900),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'Party on a monitor stacked above',
        _primary,
        const ScreenRect(200, -1000, 1700, -100),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'Party on a monitor stacked below',
        _primary,
        const ScreenRect(200, 1180, 1700, 2000),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'Party touching the game monitor edge (left == monitor right)',
        _primary,
        const ScreenRect(1920, 0, 2600, 800),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        // The DWM frame of a maximised Party equals monitor 2's work area;
        // GetWindowRect would have spilled a few pixels into monitor 1.
        'Party maximised on monitor 2, frame equal to its work area',
        _primary,
        const ScreenRect(1920, 0, 4480, 1400),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'Party overlapping the game monitor by one pixel',
        _primary,
        const ScreenRect(1919, 0, 2600, 800),
        false,
        FullScreenPlacement.overlapsParty,
      ),
      (
        'Party straddling two monitors',
        _primary,
        const ScreenRect(1500, 200, 2500, 900),
        false,
        FullScreenPlacement.overlapsParty,
      ),
      (
        'Party fully inside the game monitor',
        _primary,
        const ScreenRect(100, 100, 900, 900),
        false,
        FullScreenPlacement.coversParty,
      ),
      (
        'Party frame equal to the game monitor',
        _primary,
        _primary,
        false,
        FullScreenPlacement.coversParty,
      ),
      (
        'Party spilling 8 pixels over on every side',
        _primary,
        const ScreenRect(-8, -8, 1928, 1088),
        false,
        FullScreenPlacement.coversParty,
      ),
      (
        'Party spilling 9 pixels over on one side',
        _primary,
        const ScreenRect(100, 100, 1929, 900),
        false,
        FullScreenPlacement.overlapsParty,
      ),
      (
        'Party inside a game monitor at negative coordinates',
        const ScreenRect(-2560, -360, 0, 1080),
        const ScreenRect(-2000, -200, -900, 700),
        false,
        FullScreenPlacement.coversParty,
      ),
      (
        'a frame within the slack but wholly beside the monitor',
        _primary,
        const ScreenRect(1920, 0, 1926, 800),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'mixed monitor sizes: a 4K game monitor, Party on a small one',
        const ScreenRect(0, 0, 3840, 2160),
        const ScreenRect(3840, 1000, 5120, 2024),
        false,
        FullScreenPlacement.besideParty,
      ),
      (
        'mixed monitor sizes: a small game monitor, Party reaching under it',
        const ScreenRect(3840, 1000, 5120, 2024),
        const ScreenRect(3000, 1500, 4000, 2100),
        false,
        FullScreenPlacement.overlapsParty,
      ),
      (
        'Party minimised',
        _primary,
        const ScreenRect(2000, 100, 3000, 900),
        true,
        FullScreenPlacement.unknown,
      ),
      (
        'Party minimised, frame at the -32000 position',
        _primary,
        const ScreenRect(-32000, -32000, -31840, -31972),
        true,
        FullScreenPlacement.unknown,
      ),
      (
        'a frame at the -32000 position without the minimised flag',
        _primary,
        const ScreenRect(-32000, -32000, -31840, -31972),
        false,
        FullScreenPlacement.unknown,
      ),
      (
        'an empty Party frame',
        _primary,
        const ScreenRect(2000, 100, 2000, 900),
        false,
        FullScreenPlacement.unknown,
      ),
      (
        'an empty game monitor',
        const ScreenRect(0, 0, 0, 0),
        const ScreenRect(2000, 100, 3000, 900),
        false,
        FullScreenPlacement.unknown,
      ),
      (
        'no game monitor',
        null,
        const ScreenRect(2000, 100, 3000, 900),
        false,
        FullScreenPlacement.unknown,
      ),
      ('no Party frame', _primary, null, false, FullScreenPlacement.unknown),
    ];

    for (final (
          String name,
          ScreenRect? monitor,
          ScreenRect? frame,
          bool minimised,
          FullScreenPlacement expected,
        )
        in cases) {
      test(name, () {
        expect(
          resolveFullScreenPlacement(
            gameMonitor: monitor,
            partyFrame: frame,
            partyMinimised: minimised,
          ),
          expected,
        );
      });
    }
  });

  group('foregroundReadingFor', () {
    test('an ordinary window in front never pays for the placement', () {
      int calls = 0;
      final ForegroundReading reading = foregroundReadingFor(
        fullScreen: false,
        placement: () {
          calls++;
          return FullScreenPlacement.besideParty;
        },
      );
      expect(calls, 0);
      expect(reading, kNoForegroundReading);
    });

    test('a full-screen window in front works out the placement once', () {
      int calls = 0;
      final ForegroundReading reading = foregroundReadingFor(
        fullScreen: true,
        placement: () {
          calls++;
          return FullScreenPlacement.besideParty;
        },
      );
      expect(calls, 1);
      expect(reading.fullScreen, isTrue);
      expect(reading.placement, FullScreenPlacement.besideParty);
    });

    test('without a placement reader the placement is unknown', () {
      final ForegroundReading reading = foregroundReadingFor(
        fullScreen: true,
        placement: null,
      );
      expect(reading.fullScreen, isTrue);
      expect(reading.placement, FullScreenPlacement.unknown);
    });
  });
}
