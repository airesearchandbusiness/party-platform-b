import 'package:flutter/foundation.dart';

/// The buttons of the channel header toolbar, in the order upstream's
/// `ChannelHeaderToolbar` lays them out when it shows message actions.
enum PartyHeaderActionId {
  notifications,
  threads,
  dmVoiceCall,
  dmVideoCall,
  follow,
  pins,
  addFriends,
  createGroupDm,
  favorite,
  members,
  search,
  update,
  inbox,
}

/// How long each button stays in the header as it narrows: lower numbers
/// stay inline longer. The call buttons come first because a call is the
/// one header action a player needs at once; update never folds.
const Map<PartyHeaderActionId, int> kPartyHeaderActionPriority =
    <PartyHeaderActionId, int>{
      PartyHeaderActionId.dmVoiceCall: 0,
      PartyHeaderActionId.dmVideoCall: 1,
      PartyHeaderActionId.update: 2,
      PartyHeaderActionId.search: 3,
      PartyHeaderActionId.members: 4,
      PartyHeaderActionId.pins: 5,
      PartyHeaderActionId.inbox: 6,
      PartyHeaderActionId.notifications: 7,
      PartyHeaderActionId.threads: 8,
      PartyHeaderActionId.favorite: 9,
      PartyHeaderActionId.follow: 10,
      PartyHeaderActionId.addFriends: 11,
      PartyHeaderActionId.createGroupDm: 12,
    };

/// The fold priority of [id]; lower numbers stay inline longer.
int partyHeaderActionPriority(PartyHeaderActionId id) =>
    kPartyHeaderActionPriority[id]!;

/// One slot of the toolbar as the fold sees it: which button, how wide it is
/// laid out, and whether it may move into the More menu.
///
/// [width] may be 0 for a slot whose widget renders nothing (no update, or
/// thread buttons behind the mature-content gate); such a slot still costs a
/// gap in the row and is never folded.
@immutable
class PartyHeaderSlotSpec {
  const PartyHeaderSlotSpec({
    required this.id,
    required this.width,
    this.foldable = true,
  });

  final PartyHeaderActionId id;
  final double width;
  final bool foldable;

  @override
  bool operator ==(Object other) =>
      other is PartyHeaderSlotSpec &&
      other.id == id &&
      other.width == width &&
      other.foldable == foldable;

  @override
  int get hashCode => Object.hash(id, width, foldable);

  @override
  String toString() => 'PartyHeaderSlotSpec($id, $width, foldable: $foldable)';
}

/// Width of a `Row` with [gap] spacing holding [slots]: `Row.spacing` puts a
/// gap between every pair of children, zero-width ones included.
double partyHeaderNaturalWidth(List<PartyHeaderSlotSpec> slots, double gap) {
  if (slots.isEmpty) {
    return 0;
  }
  double width = gap * (slots.length - 1);
  for (final PartyHeaderSlotSpec slot in slots) {
    width += slot.width;
  }
  return width;
}

/// The narrowest the channel name may get before buttons fold: 96 px,
/// growing with the text scale up to 1.5x.
double partyHeaderMinTitleWidth(double textScale) {
  final double scale = textScale.isNaN ? 1.0 : textScale.clamp(1.0, 1.5);
  return 96 * scale;
}

/// Row width from which the toolbar fits with every button inline and the
/// search field at full width. Below it the search field collapses.
double partyHeaderSearchInlineMinRowWidth({
  required List<PartyHeaderSlotSpec> slots,
  required double leadingWidth,
  required double textScale,
  required double gap,
}) =>
    leadingWidth +
    partyHeaderMinTitleWidth(textScale) +
    partyHeaderNaturalWidth(slots, gap);

/// What the toolbar does to fit: which slots moved into the More menu (in
/// toolbar order), whether the search field became a button, and how wide
/// the toolbar is then (0 when nothing changed).
@immutable
class PartyHeaderFold {
  const PartyHeaderFold({
    this.folded = const <PartyHeaderActionId>[],
    this.searchCollapsed = false,
    this.inlineWidth = 0,
  });

  /// The header has room for everything: the toolbar is upstream's.
  static const PartyHeaderFold none = PartyHeaderFold();

  final List<PartyHeaderActionId> folded;
  final bool searchCollapsed;
  final double inlineWidth;

  bool get active => searchCollapsed || folded.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      other is PartyHeaderFold &&
      other.searchCollapsed == searchCollapsed &&
      other.inlineWidth == inlineWidth &&
      listEquals(other.folded, folded);

  @override
  int get hashCode =>
      Object.hash(searchCollapsed, inlineWidth, Object.hashAll(folded));

  @override
  String toString() =>
      'PartyHeaderFold(folded: $folded, searchCollapsed: $searchCollapsed, '
      'inlineWidth: $inlineWidth)';
}

/// Decides how the toolbar fits a header row [rowWidth] wide, of which
/// [leadingWidth] goes to the back button and the gap before the toolbar.
///
/// 1. If every slot fits next to a name of [partyHeaderMinTitleWidth], the
///    result is [PartyHeaderFold.none].
/// 2. Otherwise the search field becomes a [buttonWidth] button.
/// 3. If that is not enough, foldable slots with a width move into the More
///    menu, highest priority number first; the first fold adds the More
///    button once.
/// 4. If it still does not fit, everything foldable is folded. It never
///    throws; a negative or NaN [rowWidth] counts as 0.
PartyHeaderFold partyHeaderFold({
  required List<PartyHeaderSlotSpec> slots,
  required double rowWidth,
  required double leadingWidth,
  required double textScale,
  required double gap,
  required double buttonWidth,
}) {
  final double row = rowWidth.isNaN || rowWidth < 0 ? 0 : rowWidth;
  final double budget =
      row - leadingWidth - partyHeaderMinTitleWidth(textScale);
  double width = partyHeaderNaturalWidth(slots, gap);
  if (width <= budget) {
    return PartyHeaderFold.none;
  }

  bool searchCollapsed = false;
  double widthOf(PartyHeaderSlotSpec slot) =>
      searchCollapsed && slot.id == PartyHeaderActionId.search
      ? buttonWidth
      : slot.width;

  final int searchIndex = slots.indexWhere(
    (PartyHeaderSlotSpec slot) => slot.id == PartyHeaderActionId.search,
  );
  if (searchIndex >= 0) {
    final PartyHeaderSlotSpec search = slots[searchIndex];
    width += buttonWidth - search.width;
    searchCollapsed = true;
    if (width <= budget) {
      return PartyHeaderFold(searchCollapsed: true, inlineWidth: width);
    }
  }

  final List<int> candidates =
      <int>[
        for (int i = 0; i < slots.length; i++)
          if (slots[i].foldable &&
              slots[i].id != PartyHeaderActionId.update &&
              slots[i].width > 0)
            i,
      ]..sort((int a, int b) {
        final int byPriority = partyHeaderActionPriority(
          slots[b].id,
        ).compareTo(partyHeaderActionPriority(slots[a].id));
        return byPriority != 0 ? byPriority : b.compareTo(a);
      });

  final Set<int> folded = <int>{};
  for (final int index in candidates) {
    if (folded.isEmpty) {
      width += buttonWidth + gap;
    }
    width -= widthOf(slots[index]) + gap;
    folded.add(index);
    if (width <= budget) {
      break;
    }
  }

  return PartyHeaderFold(
    folded: <PartyHeaderActionId>[
      for (int i = 0; i < slots.length; i++)
        if (folded.contains(i)) slots[i].id,
    ],
    searchCollapsed: searchCollapsed,
    inlineWidth: width,
  );
}
