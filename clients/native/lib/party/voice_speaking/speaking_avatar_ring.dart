import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/voice/voice_speaking_ring.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_marker.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_ring_paint.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_settings.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';

/// Width of the speaking ring around small avatars (channel list, user area).
const double kPartySpeakingRingWidth = 2;

/// Space between an avatar and a ring drawn outside it.
const double kPartySpeakingRingGap = 1;

/// The ring changes at most once per this interval: at most 3 visible
/// changes per second, however fast the speaker flag flickers.
const Duration kPartySpeakingRingMinToggle = Duration(milliseconds: 350);

/// How long a thin ring stays after someone stops talking, so short pauses
/// between words do not blink the ring.
const Duration kPartySpeakingRecentHold = Duration(seconds: 1);

/// The ring colour on [surface]: the theme's online colour, moved until it
/// reaches 3:1 (WCAG 1.4.11) against [surface] when it does not already.
///
/// A translucent [surface] is measured over [base].
Color partySpeakingRingColor(
  FluxerColorTheme colors,
  Color surface, {
  Color? base,
}) {
  return ensureContrast(
    colors.statusOnline,
    surface,
    kWcagMinimumNonTextContrast,
    base: surface.a < 1 ? (base ?? colors.backgroundPrimary) : null,
  );
}

/// A speaking ring around [child], an avatar.
///
/// With [outside] the ring is drawn around the avatar, leaving its edge
/// visible; otherwise inside its bounds (for avatars that overlap), with a
/// band of [surface] just inside it so the ring sits on [surface] on both
/// sides rather than on the avatar picture. Layout never changes: the ring
/// is painted over, never beside.
class PartySpeakingAvatarRing extends StatelessWidget {
  const PartySpeakingAvatarRing({
    required this.speaking,
    required this.surface,
    required this.child,
    this.outside = true,
    this.recentHold = kPartySpeakingRecentHold,
    this.minToggleInterval = kPartySpeakingRingMinToggle,
    super.key,
  });

  final bool speaking;

  /// The colour the ring is drawn on, for its contrast.
  final Color surface;
  final bool outside;

  /// See [PartySpeakingRingPaint]; null keeps no thin ring.
  final Duration? recentHold;
  final Duration minToggleInterval;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double inset = outside
        ? -(kPartySpeakingRingWidth + kPartySpeakingRingGap)
        : 0;
    return Semantics(
      value: speaking
          ? FluxerLocalizations.of(context).voiceParticipantSpeaking
          : null,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          child,
          Positioned(
            left: inset,
            top: inset,
            right: inset,
            bottom: inset,
            child: VoiceSpeakingRingOverlay.speaking(
              speaking: speaking,
              circular: true,
              ringWidth: kPartySpeakingRingWidth,
              color: partySpeakingRingColor(context.colors, surface),
              recentHold: recentHold,
              minToggleInterval: minToggleInterval,
              backing: outside ? null : surface,
            ),
          ),
        ],
      ),
    );
  }
}

/// The ring around a voice participant's avatar in the channel list.
///
/// Rebuilds only when this user's speaking state in this channel changes.
/// Shows nothing outside the connected channel or with
/// [kPartySidebarSpeakingRings] off.
class PartySidebarSpeakingRing extends ConsumerWidget {
  const PartySidebarSpeakingRing({
    required this.guildId,
    required this.channelId,
    required this.userId,
    required this.child,
    this.outside = true,
    super.key,
  });

  final String? guildId;
  final String channelId;
  final String userId;
  final bool outside;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Widget avatar = _buildRing(context, ref);
    // Overlapping avatars (outside false) have no room for the megaphone.
    // Around the ring, not inside it, so the ring never crosses the glyph.
    return outside
        ? PartyShotCallerMarker(
            guildId: guildId,
            channelId: channelId,
            userId: userId,
            child: avatar,
          )
        : avatar;
  }

  Widget _buildRing(BuildContext context, WidgetRef ref) {
    final bool enabled = ref.watch(
      partySettingProvider(kPartySidebarSpeakingRings),
    );
    if (!enabled) {
      return child;
    }
    final bool speaking = ref.watch(
      voiceSpeakingUserIdsProvider.select(
        (VoiceSpeakingUserIds s) => s.isSpeakingIn(
          guildId: guildId,
          channelId: channelId,
          userId: userId,
        ),
      ),
    );
    return PartySpeakingAvatarRing(
      speaking: speaking,
      surface: context.colors.channelSidebarBackground,
      outside: outside,
      child: child,
    );
  }
}

/// The ring around the player's own avatar in the user area: on while the
/// microphone is sending (see [partySelfTransmittingProvider]).
///
/// While it follows the local microphone gate it switches the moment the
/// gate does: no thin ring after the gate closes and no spacing of changes.
/// While it follows the voice engine's speaker detection instead
/// ([partySelfRingFollowsGateProvider] false), changes are spaced like the
/// channel list's, since that signal can flip every 100 ms.
class PartySelfTransmitRing extends ConsumerWidget {
  const PartySelfTransmitRing({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool followsGate = ref.watch(partySelfRingFollowsGateProvider);
    return PartySpeakingAvatarRing(
      speaking: ref.watch(partySelfTransmittingProvider),
      surface: context.colors.panelControlBg,
      recentHold: null,
      minToggleInterval: followsGate
          ? Duration.zero
          : kPartySpeakingRingMinToggle,
      child: child,
    );
  }
}
