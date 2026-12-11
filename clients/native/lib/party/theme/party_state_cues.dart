import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';

// Shape cues: how a message that mentions you, the open channel and unread
// channels are told apart without relying on colour alone (WCAG 1.4.1 Use of
// Color). The decisions are plain functions so they can be tested as tables;
// message_item.dart and guild_sidebar_channel_tile.dart apply them, and the
// "Show unread, open and mentioned with shapes" switch (kPartyShapeCues)
// turns them off, which restores upstream exactly.

/// Width of the start bar of a message that mentions you while shape cues
/// are on: twice the 2 px jump-to-message bar, so the two differ by shape
/// and not only by colour.
const double kPartyMentionBarWidth = 4;

/// Width of the jump-to-message bar and, with shape cues off, of the mention
/// bar (upstream, message_item.dart).
const double kPartyUpstreamBarWidth = 2;

/// Start padding of a chat row without a bar (kMessageRowPaddingHorizontal in
/// message_row_layout.dart).
const double kPartyChatRowStartPadding = 16;

/// Start padding of an inbox preview row without a bar (message_item.dart).
const double kPartyInboxRowStartPadding = 8;

/// Upstream's start padding of a chat row with a bar.
const double _kUpstreamChatBarPadding = 14;

/// Upstream's start padding of an inbox preview row with a bar.
const double _kUpstreamInboxBarPadding = 7;

/// Which start bar a message row draws.
enum PartyMessageMarkKind { none, mention, jump }

/// The start bar of a message row and the start padding of its content.
@immutable
final class PartyMessageMark {
  const PartyMessageMark({
    required this.kind,
    required this.barWidth,
    required this.startPadding,
  });

  final PartyMessageMarkKind kind;

  /// Width of the start bar; 0 when [kind] is [PartyMessageMarkKind.none].
  final double barWidth;

  /// Start padding of the row's content. A still row paints the bar through
  /// a DecoratedBox, which takes no layout space, so this alone places the
  /// text. While the row's chrome animates (see `borderInsetsContent` on
  /// [partyMessageMark]) the bar is added to it.
  final double startPadding;

  @override
  bool operator ==(Object other) =>
      other is PartyMessageMark &&
      other.kind == kind &&
      other.barWidth == barWidth &&
      other.startPadding == startPadding;

  @override
  int get hashCode => Object.hash(kind, barWidth, startPadding);

  @override
  String toString() =>
      'PartyMessageMark($kind, bar: $barWidth, start: $startPadding)';
}

/// The start bar and padding of a message row.
///
/// [mentioned] and [jumpHighlighted] are the row's resolved highlights; the
/// jump highlight wins when both are set. With [shapeCues] off the result is
/// upstream's: a 2 px bar for both, and a start padding of 14 (7 in the
/// inbox) that moves the text 2 px (1 px) towards the bar. With [shapeCues]
/// on a mention gets a [kPartyMentionBarWidth] bar and keeps the padding of a
/// row without a bar, so its text lines up with the rows around it. The jump
/// bar is the same in both states.
///
/// [borderInsetsContent] is true while the row's chrome is an
/// AnimatedContainer (the jump highlight and its fade-out), which counts the
/// bar's width as padding. A mention in that state keeps upstream's 2 px bar
/// and padding, so its text stays where the jump highlight left it while the
/// highlight fades; the wider bar appears once the fade has ended. Without
/// this, the text would step out by 2 px and slide out by 2 more as the bar
/// widened, then snap back. With [shapeCues] off it has no effect.
PartyMessageMark partyMessageMark({
  required bool mentioned,
  required bool jumpHighlighted,
  required bool inboxPreview,
  required bool shapeCues,
  bool borderInsetsContent = false,
}) {
  final double plainPadding = inboxPreview
      ? kPartyInboxRowStartPadding
      : kPartyChatRowStartPadding;
  final double upstreamBarPadding = inboxPreview
      ? _kUpstreamInboxBarPadding
      : _kUpstreamChatBarPadding;
  if (jumpHighlighted) {
    return PartyMessageMark(
      kind: PartyMessageMarkKind.jump,
      barWidth: kPartyUpstreamBarWidth,
      startPadding: upstreamBarPadding,
    );
  }
  if (mentioned) {
    return shapeCues && !borderInsetsContent
        ? PartyMessageMark(
            kind: PartyMessageMarkKind.mention,
            barWidth: kPartyMentionBarWidth,
            startPadding: plainPadding,
          )
        : PartyMessageMark(
            kind: PartyMessageMarkKind.mention,
            barWidth: kPartyUpstreamBarWidth,
            startPadding: upstreamBarPadding,
          );
  }
  return PartyMessageMark(
    kind: PartyMessageMarkKind.none,
    barWidth: 0,
    startPadding: plainPadding,
  );
}

/// How a channel row in the server sidebar shows its state.
@immutable
final class PartyChannelRowCues {
  const PartyChannelRowCues({
    required this.labelWeight,
    required this.selectedOutline,
  });

  final FontWeight labelWeight;

  /// Whether the row asks for an outline around its selected fill.
  /// FluxerSelectableRow still leaves it out on mobile form factors.
  final bool selectedOutline;

  @override
  bool operator ==(Object other) =>
      other is PartyChannelRowCues &&
      other.labelWeight == labelWeight &&
      other.selectedOutline == selectedOutline;

  @override
  int get hashCode => Object.hash(labelWeight, selectedOutline);

  @override
  String toString() =>
      'PartyChannelRowCues($labelWeight, outline: $selectedOutline)';
}

/// The label weight and selection outline of a channel row.
///
/// With [shapeCues] off the result is upstream's: unread channels are
/// semibold on touch layouts only and there is no outline. With
/// [shapeCues] on unread channels are semibold with a pointer too, and the
/// open channel asks for an outline.
PartyChannelRowCues partyChannelRowCues({
  required bool selected,
  required bool unreadHighlight,
  required bool desktopPointer,
  required bool shapeCues,
}) {
  final bool bold =
      unreadHighlight && !selected && (shapeCues || !desktopPointer);
  return PartyChannelRowCues(
    labelWeight: bold ? FontWeight.w600 : FontWeight.w500,
    selectedOutline: shapeCues && selected,
  );
}

/// The colour of the 1 px outline around the open channel's fill.
///
/// Starts from [FluxerColorTheme.textTertiaryMuted], the colour of a read
/// channel's label. With [asDesigned] it is returned unchanged; otherwise
/// its tone is moved until it reaches 3:1 (WCAG 1.4.11) both on the selected
/// fill (surfaceInteractiveSelectedBg over chatBackground) and on the list
/// itself (chatBackground), since the 1 px line sits on their edge.
Color partySelectedOutlineColor(
  FluxerColorTheme colors, {
  required bool asDesigned,
}) {
  final Color start = colors.textTertiaryMuted;
  if (asDesigned) {
    return start;
  }
  final Color list = colors.chatBackground;
  final Color selected = colors.surfaceInteractiveSelectedBg;
  final (int, int, int) key = (
    list.toARGB32(),
    selected.toARGB32(),
    start.toARGB32(),
  );
  final Color? hit = _outlineMemo[key];
  if (hit != null) {
    return hit;
  }
  if (_outlineMemo.length >= 16) {
    _outlineMemo.clear();
  }
  return _outlineMemo[key] = _outlineFor(start, list: list, selected: selected);
}

final Map<(int, int, int), Color> _outlineMemo = <(int, int, int), Color>{};

Color _outlineFor(Color start, {required Color list, required Color selected}) {
  final Color fill = compositeOver(selected, list);
  bool passesBoth(Color color) =>
      contrastRatioOver(color, fill) >= kWcagMinimumNonTextContrast &&
      contrastRatioOver(color, list) >= kWcagMinimumNonTextContrast;
  final Color onFill = ensureContrast(start, fill, kWcagMinimumNonTextContrast);
  if (passesBoth(onFill)) {
    return onFill;
  }
  final Color onList = ensureContrast(
    onFill,
    list,
    kWcagMinimumNonTextContrast,
  );
  // A theme where the list is lighter than the fill could need the line
  // moved away from the list as well; theme_contrast_test.dart and
  // party_state_cues_test.dart check both surfaces on every theme.
  return onList;
}
