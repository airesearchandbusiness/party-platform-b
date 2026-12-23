import 'dart:math' as math;

const double kSharePresetGap = 8;
const double kSharePresetBarTopPadding = 12;
const double kSharePresetTileMinHeight = 44;
const double kSharePresetTileHorizontalPadding = 10;
const double kSharePresetTileVerticalPadding = 8;
const double kSharePresetTileIconSize = 18;
const double kSharePresetTileIconGap = 8;
const double kSharePresetTileCheckSize = 16;
const double kSharePresetTileCheckGap = 6;
const double kSharePresetLabelFontSize = 14;
const double kSharePresetLabelLineHeight = 18;
const double kSharePresetNoteGap = 8;
const double kSharePresetNoteFontSize = 12;
const double kSharePresetNoteLineHeight = 16;

/// The least height the source cards keep. Below it the bar gives way.
const double kSharePresetMinSourcesHeight = 160;

const int _kChoices = 4;

/// A label narrower than this breaks inside words.
const double _kMinLabelWidth = 72;

/// Tabs and footer of the picker, next to the paddings: text that grows with
/// the text scale, and what does not.
const double _kTabsFixedHeight = 32;
const double _kTabsTextHeight = 20;
const double _kFooterTopPadding = 14;
const double _kFooterButtonHeight = 44;
const double _kFooterTextGap = 3;
const double _kFooterTextHeight = 38;

/// How much of the preset bar the picker has room for.
enum SharePresetBarSpace { full, noNote, hidden }

/// Four choices in one row, or two rows of two when a label would have too
/// little width.
int sharePresetColumns({
  required double frameWidth,
  required double padding,
  required double textScale,
}) {
  final double tileWidth =
      (frameWidth - padding * 2 - kSharePresetGap * (_kChoices - 1)) /
      _kChoices;
  const double fixed =
      kSharePresetTileHorizontalPadding * 2 +
      kSharePresetTileIconSize +
      kSharePresetTileIconGap +
      kSharePresetTileCheckGap +
      kSharePresetTileCheckSize;
  return tileWidth >= fixed + _kMinLabelWidth * textScale ? _kChoices : 2;
}

/// Decides what fits in a picker of [frameHeight] once the sources have
/// [kSharePresetMinSourcesHeight]. It assumes two-line labels and the longest
/// note. The note goes first, then the bar: the gear menu has every choice.
SharePresetBarSpace sharePresetBarSpace({
  required double frameHeight,
  required double padding,
  required double textScale,
  required int rows,
}) {
  final double chrome =
      padding * 2 +
      _kTabsFixedHeight +
      _kTabsTextHeight * textScale +
      _kFooterTopPadding +
      math.max(
        _kFooterButtonHeight,
        _kFooterTextGap + _kFooterTextHeight * textScale,
      );
  final double tile = math.max(
    kSharePresetTileMinHeight,
    kSharePresetTileVerticalPadding * 2 +
        kSharePresetLabelLineHeight * 2 * textScale,
  );
  final double bar =
      kSharePresetBarTopPadding + tile * rows + kSharePresetGap * (rows - 1);
  // Two rows mean a narrow picker, where the note wraps once more.
  final double note =
      kSharePresetNoteGap + kSharePresetNoteLineHeight * textScale * (rows + 1);
  final double left = frameHeight - chrome - bar;
  if (left - note >= kSharePresetMinSourcesHeight) {
    return SharePresetBarSpace.full;
  }
  return left >= kSharePresetMinSourcesHeight
      ? SharePresetBarSpace.noNote
      : SharePresetBarSpace.hidden;
}
