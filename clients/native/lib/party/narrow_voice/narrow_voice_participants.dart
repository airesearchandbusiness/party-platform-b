import 'dart:math' as math;

import 'package:fluxer_app/features/voice/domain/desktop_tile_presentation.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/call_status_overlay.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_call_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_tile_keys.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_layout_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/call_grid_stage_insets.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_main_tile.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_layout.dart';

/// The tile that goes full width above the people list, if any.
///
/// A pinned tile first; then upstream's automatic main tile in focus mode.
/// Then, a rule only the narrow page has: the first screen share the player
/// watches. Upstream's grid reaches a main tile when its tiles overflow the
/// stage; a scrolling list never overflows, so without this rule a stream
/// the player chose to watch would sit in a list cell.
VoiceGridTile? partyNarrowVoiceMainTile({
  required List<VoiceGridTile> tiles,
  required VoiceCallLayoutState layout,
  required VoiceGridCallData call,
}) {
  if (tiles.isEmpty) {
    return null;
  }
  final VoiceGridTile? pinned = tiles.byId(layout.pinnedTileId);
  if (pinned != null) {
    return pinned;
  }
  if (layout.mode == VoiceCallLayoutMode.focus) {
    return autoMainVoiceGridTile(
      tiles,
      watchedTileIds: call.watchedTileIds,
      currentUserId: call.currentUserId,
    );
  }
  for (final VoiceGridTile tile in tiles) {
    if (tile.isScreenShare && call.watchedTileIds.contains(tile.tileId)) {
      return tile;
    }
  }
  return null;
}

/// What [tile] shows in the list. A camera tile counts as video when its
/// voice state has the camera on (`selfVideo`), the same field upstream's
/// media tile uses to choose between the video and the avatar.
PartyNarrowTileKind partyNarrowTileKind(VoiceGridTile tile) {
  if (tile.isScreenShare) {
    return PartyNarrowTileKind.screenShare;
  }
  return tile.data.voice.selfVideo
      ? PartyNarrowTileKind.camera
      : PartyNarrowTileKind.audio;
}

/// The people in a call on the narrow voice page: an optional main tile
/// full width at the top, then everyone else in a scrolling list of compact
/// tiles. Each tile is upstream's participant card, so speaking rings,
/// names, stream badges, context menus and the watch button all stay.
class PartyNarrowVoiceLayout extends StatefulWidget {
  const PartyNarrowVoiceLayout({
    required this.size,
    required this.tiles,
    required this.layout,
    required this.call,
    required this.cardBuilder,
    super.key,
  });

  final Size size;
  final List<VoiceGridTile> tiles;
  final VoiceCallLayoutState layout;
  final VoiceGridCallData call;
  final VoiceGridCardBuilder cardBuilder;

  @override
  State<PartyNarrowVoiceLayout> createState() => _PartyNarrowVoiceLayoutState();
}

class _PartyNarrowVoiceLayoutState extends State<PartyNarrowVoiceLayout> {
  final VoiceGridTileKeys _tileKeys = VoiceGridTileKeys();
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Widget _card(
    VoiceGridTile tile,
    VoiceDesktopTilePresentation presentation,
    Size size,
  ) {
    return KeyedSubtree(
      key: _tileKeys.of(tile.tileId),
      child: RepaintBoundary(
        child: widget.cardBuilder(
          tile,
          VoiceGridCardSlot.desktop(presentation, size: size),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = widget.size;
    if (!size.width.isFinite ||
        !size.height.isFinite ||
        size.width <= 0 ||
        size.height <= 0) {
      return const SizedBox.shrink();
    }
    final EdgeInsets systemInsets = voiceStageSystemInsets(context);
    final Size stage = Size(
      math.max(0, size.width - systemInsets.horizontal),
      math.max(0, size.height - systemInsets.vertical),
    );
    final List<VoiceGridTile> tiles = widget.tiles;
    final VoiceGridTile? main = partyNarrowVoiceMainTile(
      tiles: tiles,
      layout: widget.layout,
      call: widget.call,
    );
    final PartyNarrowVoicePlan plan = resolvePartyNarrowVoicePlan(
      stage: stage,
      textScale: MediaQuery.textScalerOf(context).scale(14) / 14,
      columns: partyNarrowVoiceColumns(stage.width),
      tiles: <PartyNarrowTileKind>[
        for (final VoiceGridTile tile in tiles) partyNarrowTileKind(tile),
      ],
      mainIndex: main == null ? null : tiles.indexOf(main),
    );
    final Rect? mainRect = plan.mainRect;
    final double listTop = mainRect?.bottom ?? 0;
    return SizedBox.fromSize(
      size: size,
      child: Padding(
        padding: systemInsets,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            if (main != null && mainRect != null)
              Positioned.fromRect(
                rect: mainRect,
                child: _card(
                  main,
                  VoiceDesktopTilePresentation.focusMain,
                  mainRect.size,
                ),
              ),
            if (plan.itemRects.isNotEmpty)
              Positioned(
                left: 0,
                right: 0,
                top: listTop,
                bottom: 0,
                child: _buildList(plan, tiles),
              ),
            VoiceCallStatusOverlay(
              channelId: widget.call.channelId,
              guildId: widget.call.guildId,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(PartyNarrowVoicePlan plan, List<VoiceGridTile> tiles) {
    return Semantics(
      container: true,
      label: FluxerLocalizations.of(context).partyNarrowVoiceParticipantsLabel,
      child: Scrollbar(
        controller: _scroll,
        child: SingleChildScrollView(
          controller: _scroll,
          child: SizedBox(
            height: plan.scrollExtent,
            child: Stack(
              children: <Widget>[
                for (int i = 0; i < plan.itemRects.length; i++)
                  Positioned.fromRect(
                    rect: plan.itemRects[i],
                    child: _card(
                      tiles[plan.itemTileIndexes[i]],
                      VoiceDesktopTilePresentation.grid,
                      plan.itemRects[i].size,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
