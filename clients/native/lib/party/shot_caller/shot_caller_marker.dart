import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Size of the megaphone.
const double kPartyShotCallerGlyphSize = 12;

/// Diameter of the filled circle it sits on.
const double kPartyShotCallerBadgeSize = 14;

/// A small megaphone on the avatar of a person the player marked as a shot
/// caller, in the channel of the current call only.
///
/// Painted over [child], so the row keeps its layout, and [child] stays in
/// the same place in the tree, so the avatar does not reload when the mark
/// changes. Rebuilds only when this person's mark does.
class PartyShotCallerMarker extends ConsumerWidget {
  const PartyShotCallerMarker({
    required this.guildId,
    required this.channelId,
    required this.userId,
    required this.child,
    super.key,
  });

  final String? guildId;
  final String channelId;
  final String userId;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool marked = ref.watch(
      partyShotCallersProvider.select(
        (ShotCallerMarks marks) => marks.marksIn(
          guildId: guildId,
          channelId: channelId,
          userId: userId,
        ),
      ),
    );
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: <Widget>[
        child,
        if (marked)
          const PositionedDirectional(
            end: -5,
            bottom: -4,
            child: IgnorePointer(child: _Megaphone()),
          ),
      ],
    );
  }
}

class _Megaphone extends StatelessWidget {
  const _Megaphone();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Color surface = compositeOver(
      colors.channelSidebarBackground,
      colors.backgroundPrimary.withValues(alpha: 1),
    );
    final Color fill = compositeOver(colors.brandPrimary, surface);
    return Semantics(
      label: FluxerLocalizations.of(context).partyShotCallerMarkerLabel,
      child: ExcludeSemantics(
        child: Container(
          width: kPartyShotCallerBadgeSize,
          height: kPartyShotCallerBadgeSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: fill,
            // Sets the circle off from the avatar picture behind it.
            boxShadow: <BoxShadow>[BoxShadow(color: surface, spreadRadius: 1)],
          ),
          child: PhosphorIcon(
            PhosphorIconsFill.megaphone,
            size: kPartyShotCallerGlyphSize,
            color: ensureContrast(
              colors.textOnBrandPrimary,
              fill,
              kWcagMinimumNonTextContrast,
            ),
          ),
        ),
      ),
    );
  }
}
