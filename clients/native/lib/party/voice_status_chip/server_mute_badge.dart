import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_status.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Draws [kSelfTransmitServerBadge] (the lock) over the bottom end corner of
/// a [size] glyph, in [color]: the voice status chip's server-mute glyph.
/// The lock is decoration; the control's own label says why.
class SelfTransmitServerLock extends StatelessWidget {
  const SelfTransmitServerLock({
    required this.glyph,
    required this.size,
    this.color,
    super.key,
  });

  final Widget glyph;
  final double size;

  /// The lock's colour; the ambient icon colour when null.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          glyph,
          PositionedDirectional(
            end: -4 * size / 18,
            bottom: -3 * size / 18,
            child: ExcludeSemantics(
              child: PhosphorIcon(
                kSelfTransmitServerBadge,
                key: const ValueKey<String>('self-transmit-server-lock'),
                size: 11 * size / 18,
                color: color ?? IconTheme.of(context).color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A mute button's microphone [glyph], with the chip's lock while a
/// moderator or the server mutes the player ([SelfAudioState.serverMuted]),
/// so the button tells that mute from the player's own: toggling it cannot
/// lift a server mute. Rebuilds only when that changes. [size] defaults to
/// the ambient icon size.
class SelfMuteButtonGlyph extends ConsumerWidget {
  const SelfMuteButtonGlyph({
    required this.glyph,
    this.size,
    this.color,
    super.key,
  });

  final Widget glyph;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool serverMuted = ref.watch(
      selfAudioStateProvider.select((SelfAudioState s) => s.serverMuted),
    );
    if (!serverMuted) {
      return glyph;
    }
    return SelfTransmitServerLock(
      glyph: glyph,
      size: size ?? IconTheme.of(context).size ?? 24,
      color: color,
    );
  }
}
