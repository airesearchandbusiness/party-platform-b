// The reconnecting label and glyph every voice surface shows while a dropped
// call is being restored. The glyph is a second, colour-independent code for
// the state; it carries no semantics because the label (and the voice call
// announcer) already say it, so a screen reader hears it once.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// The glyph for a call that is being restored.
const PhosphorIconData kVoiceReconnectGlyph = PhosphorIconsBold.arrowsClockwise;

/// "Reconnecting to voice", with the attempt number from the second attempt
/// on (the first is implied and would only add reading).
String voiceReconnectingLabel(FluxerLocalizations l10n, {int? attempt}) {
  if (attempt != null && attempt > 1) {
    return l10n.partyVoiceReconnectAttempt(attempt);
  }
  return l10n.voiceAnnounceReconnecting;
}

/// The reconnect glyph in the status colour for "not settled yet".
class VoiceReconnectGlyph extends StatelessWidget {
  const VoiceReconnectGlyph({this.size = 16, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: PhosphorIcon(
        kVoiceReconnectGlyph,
        color: context.colors.statusIdle,
        size: size,
      ),
    );
  }
}

/// Shows [child] normally and [VoiceReconnectGlyph] in its place while the
/// call is being restored.
class VoiceReconnectAwareIcon extends ConsumerWidget {
  const VoiceReconnectAwareIcon({
    required this.child,
    required this.size,
    super.key,
  });

  final Widget child;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool restoring = ref.watch(
      voiceConnectionPhaseProvider.select(
        (VoiceConnectionPhase phase) => phase.isRestoring,
      ),
    );
    return restoring ? VoiceReconnectGlyph(size: size) : child;
  }
}
