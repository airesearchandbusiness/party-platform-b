import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_layout.dart';

const PartyVoicePageMode _wide = PartyVoicePageMode.wide;
const PartyVoicePageMode _narrow = PartyVoicePageMode.narrow;

void _expectSanePlan(
  PartyNarrowVoicePlan plan, {
  required Size stage,
  required int tileCount,
  required bool hasMain,
}) {
  final double width = stage.width.isFinite && stage.width > 0
      ? stage.width
      : 0;
  final List<Rect> all = <Rect>[?plan.mainRect, ...plan.itemRects];
  for (final Rect rect in all) {
    expect(rect.left.isFinite, isTrue, reason: '$rect');
    expect(rect.top.isFinite, isTrue, reason: '$rect');
    expect(rect.width.isFinite, isTrue, reason: '$rect');
    expect(rect.height.isFinite, isTrue, reason: '$rect');
    expect(rect.width, greaterThanOrEqualTo(0));
    expect(rect.height, greaterThanOrEqualTo(0));
    expect(rect.left, greaterThanOrEqualTo(0));
    expect(rect.right, lessThanOrEqualTo(width + 0.001), reason: '$rect');
  }
  for (int i = 0; i < plan.itemRects.length; i++) {
    for (int j = i + 1; j < plan.itemRects.length; j++) {
      final Rect a = plan.itemRects[i];
      final Rect b = plan.itemRects[j];
      if (a.isEmpty || b.isEmpty) {
        continue;
      }
      expect(a.overlaps(b), isFalse, reason: '$a overlaps $b');
    }
  }
  expect(plan.scrollExtent.isFinite, isTrue);
  expect(plan.itemRects.length, tileCount - (hasMain ? 1 : 0));
  expect(plan.itemTileIndexes.length, plan.itemRects.length);
  for (final Rect rect in plan.itemRects) {
    expect(rect.bottom, lessThanOrEqualTo(plan.scrollExtent + 0.001));
  }
  expect(plan.mainRect != null, hasMain);
}

void main() {
  group('resolvePartyVoicePageMode', () {
    PartyVoicePageMode mode(
      double width, {
      PartyVoicePageMode previous = _wide,
      bool enabled = true,
      TargetPlatform platform = TargetPlatform.windows,
    }) => resolvePartyVoicePageMode(
      width: width,
      enabled: enabled,
      platform: platform,
      previous: previous,
    );

    test('the boundaries, from each previous mode', () {
      final Map<double, (PartyVoicePageMode, PartyVoicePageMode)> table =
          <double, (PartyVoicePageMode, PartyVoicePageMode)>{
            // width: (from wide, from narrow)
            399: (_narrow, _narrow),
            400: (_narrow, _narrow),
            559: (_narrow, _narrow),
            560: (_narrow, _narrow),
            599: (_narrow, _narrow),
            600: (_wide, _narrow),
            620: (_wide, _narrow),
            639: (_wide, _narrow),
            640: (_wide, _wide),
            720: (_wide, _wide),
            1200: (_wide, _wide),
          };
      for (final MapEntry<double, (PartyVoicePageMode, PartyVoicePageMode)>(
            key: double width,
            value: (PartyVoicePageMode, PartyVoicePageMode) expected,
          )
          in table.entries) {
        expect(mode(width), expected.$1, reason: 'from wide at $width');
        expect(
          mode(width, previous: _narrow),
          expected.$2,
          reason: 'from narrow at $width',
        );
      }
    });

    test('the default previous mode is wide', () {
      expect(
        resolvePartyVoicePageMode(
          width: 620,
          enabled: true,
          platform: TargetPlatform.windows,
        ),
        _wide,
      );
    });

    test('always wide when the setting is off', () {
      for (final double width in <double>[300, 400, 599, 620]) {
        expect(mode(width, enabled: false), _wide);
        expect(mode(width, enabled: false, previous: _narrow), _wide);
      }
    });

    test('narrow on the desktops only', () {
      expect(mode(400, platform: TargetPlatform.linux), _narrow);
      expect(mode(400, platform: TargetPlatform.macOS), _narrow);
      for (final TargetPlatform platform in <TargetPlatform>[
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.fuchsia,
      ]) {
        expect(mode(400, platform: platform), _wide, reason: '$platform');
        expect(
          mode(400, platform: platform, previous: _narrow),
          _wide,
          reason: '$platform',
        );
      }
    });

    test('a width that is not a finite number is wide', () {
      expect(mode(double.nan), _wide);
      expect(mode(double.nan, previous: _narrow), _wide);
      expect(mode(double.infinity, previous: _narrow), _wide);
      expect(mode(double.negativeInfinity, previous: _narrow), _wide);
      expect(mode(-10), _narrow);
      expect(mode(0), _narrow);
    });
  });

  test('partyNarrowVoiceColumns', () {
    expect(partyNarrowVoiceColumns(0), 1);
    expect(partyNarrowVoiceColumns(-5), 1);
    expect(partyNarrowVoiceColumns(400), 1);
    expect(partyNarrowVoiceColumns(479), 1);
    expect(partyNarrowVoiceColumns(480), 2);
    expect(partyNarrowVoiceColumns(560), 2);
    expect(partyNarrowVoiceColumns(double.nan), 1);
    expect(partyNarrowVoiceColumns(double.infinity), 1);
  });

  group('resolvePartyNarrowVoicePlan', () {
    const List<Size> stages = <Size>[
      Size(400, 600),
      Size(400, 244),
      Size(560, 600),
      Size(560, 244),
      Size(384, 160),
      Size(400, 0),
      Size.zero,
      Size(-20, -20),
      Size(double.nan, double.nan),
      Size(double.infinity, 500),
    ];
    const List<double> scales = <double>[0, 1, 1.25, 1.5, 2, double.nan];

    List<PartyNarrowTileKind> audio(int count) =>
        List<PartyNarrowTileKind>.filled(count, PartyNarrowTileKind.audio);

    const List<PartyNarrowTileKind> mixed = <PartyNarrowTileKind>[
      PartyNarrowTileKind.audio,
      PartyNarrowTileKind.camera,
      PartyNarrowTileKind.screenShare,
      PartyNarrowTileKind.audio,
      PartyNarrowTileKind.camera,
    ];

    test('every combination is finite, inside the stage and disjoint', () {
      final List<List<PartyNarrowTileKind>> lists = <List<PartyNarrowTileKind>>[
        audio(0),
        audio(1),
        audio(5),
        audio(12),
        mixed,
      ];
      for (final Size stage in stages) {
        final int columns = partyNarrowVoiceColumns(stage.width);
        for (final double scale in scales) {
          for (final List<PartyNarrowTileKind> tiles in lists) {
            for (final int? mainIndex in <int?>[null, 0, 2, 99, -1]) {
              final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
                stage: stage,
                textScale: scale,
                columns: columns,
                tiles: tiles,
                mainIndex: mainIndex,
              );
              final bool hasMain =
                  mainIndex != null &&
                  mainIndex >= 0 &&
                  mainIndex < tiles.length;
              _expectSanePlan(
                plan,
                stage: stage,
                tileCount: tiles.length,
                hasMain: hasMain,
              );
            }
          }
        }
      }
    });

    test('no tiles: nothing to place', () {
      final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
        stage: const Size(400, 600),
        textScale: 1,
        columns: 1,
        tiles: const <PartyNarrowTileKind>[],
        mainIndex: null,
      );
      expect(plan.mainRect, isNull);
      expect(plan.itemRects, isEmpty);
      expect(plan.scrollExtent, 0);
    });

    test('audio rows leave the avatar clear of the name and grow with the '
        'text', () {
      double rowHeight(double scale) => resolvePartyNarrowVoicePlan(
        stage: const Size(400, 600),
        textScale: scale,
        columns: 1,
        tiles: audio(1),
        mainIndex: null,
      ).itemRects.single.height;
      expect(kPartyNarrowVoiceMinAudioHeight, 84);
      expect(rowHeight(0), 84);
      expect(rowHeight(1), 84);
      expect(rowHeight(1.25), 89.5);
      expect(rowHeight(1.5), 95);
      expect(rowHeight(2), 106);
      expect(rowHeight(double.nan), 84);
      expect(rowHeight(10), 56 + 6 + 22 * 3);
      for (final double scale in <double>[1, 1.25, 1.5, 2]) {
        // Above the name band stays exactly the avatar area.
        expect(
          rowHeight(scale) - partyNarrowVoiceNameplateBand(scale),
          kPartyNarrowVoiceAvatarArea,
        );
      }
    });

    test('one column below 480: rows stack in order', () {
      final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
        stage: const Size(400, 600),
        textScale: 1,
        columns: partyNarrowVoiceColumns(400),
        tiles: audio(5),
        mainIndex: null,
      );
      expect(plan.itemRects, hasLength(5));
      for (int i = 0; i < 5; i++) {
        expect(plan.itemRects[i], Rect.fromLTWH(8, 8 + i * 92.0, 384, 84));
      }
      expect(plan.scrollExtent, 8 + 5 * 84 + 4 * 8 + 8);
      expect(plan.itemTileIndexes, <int>[0, 1, 2, 3, 4]);
    });

    test('two columns from 480', () {
      final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
        stage: const Size(560, 600),
        textScale: 1,
        columns: partyNarrowVoiceColumns(560),
        tiles: audio(3),
        mainIndex: null,
      );
      expect(plan.itemRects[0], const Rect.fromLTWH(8, 8, 268, 84));
      expect(plan.itemRects[1], const Rect.fromLTWH(284, 8, 268, 84));
      expect(plan.itemRects[2], const Rect.fromLTWH(8, 100, 268, 84));
      expect(plan.scrollExtent, 192);
    });

    test('camera and screen share tiles are 16:9, at most 180 high', () {
      final PartyNarrowVoicePlan oneColumn = resolvePartyNarrowVoicePlan(
        stage: const Size(400, 600),
        textScale: 1,
        columns: 1,
        tiles: mixed,
        mainIndex: null,
      );
      expect(oneColumn.itemRects[0].height, 84);
      expect(oneColumn.itemRects[1].height, 180);
      expect(oneColumn.itemRects[2].height, 180);

      final PartyNarrowVoicePlan twoColumns = resolvePartyNarrowVoicePlan(
        stage: const Size(560, 600),
        textScale: 1,
        columns: 2,
        tiles: mixed,
        mainIndex: null,
      );
      expect(twoColumns.itemRects[1].height, closeTo(268 * 9 / 16, 0.001));
      // A row is as tall as its tallest tile: the third tile starts below
      // the camera beside the first audio tile.
      expect(twoColumns.itemRects[2].top, closeTo(8 + 268 * 9 / 16 + 8, 1e-6));
    });

    test('the main tile is full width at 16:9 and leaves the list', () {
      final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
        stage: const Size(400, 600),
        textScale: 1,
        columns: 1,
        tiles: mixed,
        mainIndex: 2,
      );
      expect(plan.mainRect, const Rect.fromLTWH(8, 8, 384, 216));
      expect(plan.itemTileIndexes, <int>[0, 1, 3, 4]);
      expect(plan.listViewportHeight(600), 600 - 224);
    });

    test('the main tile takes at most 55% of a short stage', () {
      final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
        stage: const Size(400, 244),
        textScale: 1.5,
        columns: 1,
        tiles: audio(3),
        mainIndex: 0,
      );
      expect(plan.mainRect!.width, 384);
      expect(plan.mainRect!.height, closeTo(244 * 0.55, 1e-9));
      expect(plan.listViewportHeight(244), greaterThan(0));
    });

    test('a main index out of range is no main tile', () {
      for (final int index in <int>[-1, 3, 12]) {
        final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
          stage: const Size(400, 600),
          textScale: 1,
          columns: 1,
          tiles: audio(3),
          mainIndex: index,
        );
        expect(plan.mainRect, isNull);
        expect(plan.itemRects, hasLength(3));
      }
    });
  });

  group('partyNarrowCornerPlacement', () {
    PartyNarrowCornerPlacement place(double rowWidth, int count) =>
        partyNarrowCornerPlacement(
          rowWidth: rowWidth,
          barWidth: kVoiceHudBarMaxWidth,
          cornerCount: count,
        );

    test('the table', () {
      const PartyNarrowCornerPlacement beside =
          PartyNarrowCornerPlacement.besideBar;
      const PartyNarrowCornerPlacement stacked =
          PartyNarrowCornerPlacement.besideBarStacked;
      const PartyNarrowCornerPlacement above =
          PartyNarrowCornerPlacement.aboveBar;
      expect(place(360, 0), beside);
      expect(place(400, 0), beside);
      expect(place(560, 0), beside);
      expect(place(360, 1), above);
      expect(place(400, 1), beside);
      expect(place(560, 1), beside);
      expect(place(360, 2), above);
      expect(place(400, 2), stacked);
      expect(place(560, 2), beside);
    });

    test('the threshold uses the HUD constants', () {
      const double exact =
          kVoiceHudBarMaxWidth +
          2 * kVoiceHudCornerButtonSize +
          2 * kVoiceHudCornerGap +
          2 * kVoiceHudCornerMinInset;
      expect(place(exact, 2), PartyNarrowCornerPlacement.besideBar);
      expect(
        place(exact - 0.5, 2),
        PartyNarrowCornerPlacement.besideBarStacked,
      );
      const double stackedExact =
          kVoiceHudBarMaxWidth +
          kVoiceHudCornerButtonSize +
          kVoiceHudCornerGap +
          2 * kVoiceHudCornerMinInset;
      expect(
        place(stackedExact, 2),
        PartyNarrowCornerPlacement.besideBarStacked,
      );
      expect(place(stackedExact - 0.5, 2), PartyNarrowCornerPlacement.aboveBar);
      // One button that does not fit beside the bar has nothing to stack.
      expect(place(stackedExact - 0.5, 1), PartyNarrowCornerPlacement.aboveBar);
    });
  });
}
