import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badges.dart';
import 'package:fluxer_app/party/voice_status_chip/server_mute_badge.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// How far the server lock reaches past the end of a [size] glyph
/// (see [SelfTransmitServerLock]).
double partyVoiceBadgeLockOverhang(double size) => 4 * size / 18;

/// One badge of another person in voice. A badge set by a moderator or the
/// server carries the same small lock as the player's own server-mute chip,
/// so it can be told from the person's own mute without colour.
///
/// The tooltip is never read by screen readers: the row or card around it
/// says the same words once.
class PartyVoiceBadgeIcon extends StatelessWidget {
  const PartyVoiceBadgeIcon({
    required this.badge,
    required this.size,
    required this.color,
    this.tooltip,
    super.key,
  });

  final VoiceParticipantBadge badge;
  final double size;
  final Color color;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final PhosphorIconData? data = voiceParticipantBadgeGlyph(badge);
    Widget child;
    if (data == null) {
      child = const FluxerLiveBadge();
    } else {
      child = PhosphorIcon(data, size: size, color: color);
      if (voiceParticipantBadgeIsServerImposed(badge)) {
        // The lock overhangs the glyph's end; reserve that room so it never
        // draws over the next icon in a row.
        child = Padding(
          padding: EdgeInsetsDirectional.only(
            end: partyVoiceBadgeLockOverhang(size),
          ),
          child: SelfTransmitServerLock(glyph: child, size: size, color: color),
        );
      }
    }
    final String? message = tooltip;
    if (message != null && message.isNotEmpty) {
      child = Tooltip(
        message: message,
        excludeFromSemantics: true,
        child: child,
      );
    }
    return KeyedSubtree(
      key: ValueKey<String>('party-voice-badge-${badge.name}'),
      child: child,
    );
  }
}

/// A row of [badges] in their reading order. Server badges use
/// [dangerColor], the rest [mutedColor]; streaming is the Live badge.
///
/// With [semantics] the row is read as the badge words joined with ', ';
/// without it the row is silent (the surrounding label says them).
/// [endPadding] puts [spacing] after each icon instead of between items,
/// as the phone channel list lays them out.
class PartyVoiceBadgeRow extends StatelessWidget {
  const PartyVoiceBadgeRow({
    required this.badges,
    required this.size,
    required this.mutedColor,
    required this.dangerColor,
    this.spacing = 4,
    this.endPadding = false,
    this.semantics = true,
    super.key,
  });

  final List<VoiceParticipantBadge> badges;
  final double size;
  final Color mutedColor;
  final Color dangerColor;
  final double spacing;
  final bool endPadding;
  final bool semantics;

  Widget _icon(VoiceParticipantBadge badge) {
    final Widget icon = PartyVoiceBadgeIcon(
      badge: badge,
      size: size,
      color: voiceParticipantBadgeIsServerImposed(badge)
          ? dangerColor
          : mutedColor,
    );
    if (!endPadding || badge == VoiceParticipantBadge.streaming) {
      return icon;
    }
    return Padding(
      padding: EdgeInsetsDirectional.only(end: spacing),
      child: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (badges.isEmpty) {
      return const SizedBox.shrink();
    }
    final Widget row = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < badges.length; i++) ...<Widget>[
          if (i > 0 && !endPadding) SizedBox(width: spacing),
          _icon(badges[i]),
        ],
      ],
    );
    if (!semantics) {
      return ExcludeSemantics(child: row);
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      label: <String>[
        for (final VoiceParticipantBadge b in badges)
          voiceParticipantBadgeLabel(l10n, b),
      ].join(', '),
      child: ExcludeSemantics(child: row),
    );
  }
}
