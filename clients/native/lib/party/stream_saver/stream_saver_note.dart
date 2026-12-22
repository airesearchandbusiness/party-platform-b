import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_style.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_card_data.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_binding.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_keep.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_policy.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Tiles narrower than this show the note as an icon only.
const double kStreamSaverNoteTextMinTileWidth = 160;

/// The overlay of a call tile: [child] (the tile's own overlay) with, on
/// top, the "Paused for your game" note while the video saver is the reason
/// no video shows.
///
/// Without a full-screen detector (every platform but Windows) it is just
/// [child]. With one, [child] always keeps the same place in the tree, so
/// the note coming and going never resets its state.
class PartyStreamSaverNote extends ConsumerWidget {
  const PartyStreamSaverNote({
    required this.data,
    required this.localConnectionId,
    this.child,
    super.key,
  });

  final VoiceParticipantCardData data;

  /// The connection of this device, whose own video is never received.
  final String? localConnectionId;

  final Widget? child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Widget below = child ?? const SizedBox.shrink();
    if (ref.watch(osQuietProbeProvider) == null) {
      return below;
    }
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        below,
        // Taps and right-clicks belong to the tile.
        IgnorePointer(
          child: _NoteLayer(data: data, localConnectionId: localConnectionId),
        ),
      ],
    );
  }
}

class _NoteLayer extends ConsumerWidget {
  const _NoteLayer({required this.data, required this.localConnectionId});

  final VoiceParticipantCardData data;
  final String? localConnectionId;

  bool get _isOwnConnection =>
      localConnectionId != null && data.voice.connectionId == localConnectionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StreamSaverPhase phase = ref.watch(partyStreamSaverPhaseProvider);
    final VoiceMediaParticipant? participant = data.participant;
    final bool wanted =
        !data.omitVideoTrack &&
        !_isOwnConnection &&
        (data.isScreenShare ? data.isWatching : data.voice.selfVideo);
    // Nothing below runs, or listens, in an ordinary call.
    if (phase == StreamSaverPhase.off || participant == null || !wanted) {
      return const SizedBox.shrink();
    }
    final bool blocked = ref.watch(
      blockedUserIdsProvider.select(
        (Set<String> ids) => ids.contains(data.userId),
      ),
    );
    final bool kept =
        data.isScreenShare &&
        ref.watch(
          partyKeepStreamProvider.select(
            (Set<String> ids) => ids.contains(data.userId),
          ),
        );
    return ListenableBuilder(
      listenable: participant,
      builder: (BuildContext context, Widget? _) {
        final bool show = showStreamSaverNote(
          phase: phase,
          kept: kept,
          videoWanted: !blocked,
          hasTrack:
              (data.isScreenShare
                  ? participant.screenShareTrack
                  : participant.cameraTrack) !=
              null,
          connectionFailed: participant.directConnectionFailed,
        );
        return show ? const _PausedChip() : const SizedBox.shrink();
      },
    );
  }
}

/// White on near-black, whatever is behind it, and still: no fade, no
/// focus, no live region, so it never speaks over a match.
class _PausedChip extends StatelessWidget {
  const _PausedChip();

  static const Color _kBackground = Color(0xE6000000);
  static const Color _kForeground = Color(0xFFFFFFFF);
  static const double _kFontSize = 12;
  static const double _kLineHeight = 1.2;
  static const double _kIconSize = 14;
  static const double _kSidePadding = 8;
  static const double _kVerticalPadding = 4;
  static const double _kIconChipSize = 22;
  static const int _kMaxLines = 2;

  /// From the tile's centre to the chip: half the 32 px spinner and a gap.
  static const double _kCentreClearance = 20;

  /// The name plate and its inset at the bottom of the tile.
  static const double _kNamePlateBand = 28;

  @override
  Widget build(BuildContext context) {
    final String text = FluxerLocalizations.of(
      context,
    ).partyStreamSaverPausedNote;
    final double textLine =
        MediaQuery.textScalerOf(context).scale(_kFontSize) * _kLineHeight;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Size tile = constraints.biggest;
        final double room =
            tile.height / 2 - _kCentreClearance - _kNamePlateBand;
        final int lines = math.min(
          _kMaxLines,
          ((room - _kVerticalPadding * 2) / textLine).floor(),
        );
        if (tile.width >= kStreamSaverNoteTextMinTileWidth && lines >= 1) {
          return _belowCentre(tile, _textChip(context, text, lines));
        }
        if (room >= _kIconChipSize) {
          return _belowCentre(tile, _iconChip(text));
        }
        // A short tile has no room between the spinner and the name plate:
        // the icon sits beside the spinner instead.
        return Align(
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: (_kCentreClearance + _kIconChipSize / 2) * 2,
            ),
            child: _iconChip(text),
          ),
        );
      },
    );
  }

  Widget _belowCentre(Size tile, Widget chip) => Padding(
    padding: EdgeInsets.only(
      top: tile.height / 2 + _kCentreClearance,
      left: _kSidePadding,
      right: _kSidePadding,
    ),
    child: Align(alignment: Alignment.topCenter, child: chip),
  );

  Widget _textChip(BuildContext context, String text, int lines) =>
      DecoratedBox(
        decoration: BoxDecoration(
          color: _kBackground,
          borderRadius: context.layout.radiusLg,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _kSidePadding,
            vertical: _kVerticalPadding,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: _kVerticalPadding,
            children: <Widget>[
              const ExcludeSemantics(child: _icon),
              Flexible(
                child: Text(
                  text,
                  maxLines: lines,
                  overflow: TextOverflow.ellipsis,
                  style: voiceDesktopTileTextStyle(
                    context,
                    fontSize: _kFontSize,
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _iconChip(String text) => Semantics(
    label: text,
    child: const SizedBox.square(
      dimension: _kIconChipSize,
      child: DecoratedBox(
        decoration: BoxDecoration(color: _kBackground, shape: BoxShape.circle),
        child: Center(child: ExcludeSemantics(child: _icon)),
      ),
    ),
  );

  static const Widget _icon = PhosphorIcon(
    PhosphorIconsFill.pause,
    size: _kIconSize,
    color: _kForeground,
  );
}
