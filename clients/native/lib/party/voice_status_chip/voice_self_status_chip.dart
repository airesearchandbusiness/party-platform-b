// The always-visible "am I transmitting?" chip: one glyph and a few words
// that say what the player's own microphone is doing, in the same place on
// every voice surface (sidebar voice status, call bar, call screen control
// bar). It reads the shared providers of the voice packages and keeps no
// state of its own.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart'
    show voiceActivityGateApplies;
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/android_mic_silenced.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_status.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

export 'package:fluxer_app/party/voice_status_chip/self_transmit_status.dart';

/// The chip's view of the player's own microphone, or null outside a call.
///
/// Outside a call it watches only the connection phase, so it costs nothing
/// then. In a call it rebuilds only when the resolved view changes; the
/// talking state comes from the local microphone gate.
final Provider<SelfTransmitView?> selfTransmitViewProvider =
    Provider<SelfTransmitView?>((Ref ref) {
      final VoiceConnectionPhase phase = ref.watch(
        voiceConnectionPhaseProvider,
      );
      if (phase == VoiceConnectionPhase.idle ||
          phase == VoiceConnectionPhase.failed) {
        return null;
      }
      final SelfAudioState audio = ref.watch(selfAudioStateProvider);
      final TransmitMode mode = ref.watch(voiceTransmitModeProvider);
      final bool gateOpen = ref.watch(voiceMicrophoneGateOpenProvider);
      final bool pushToMuteHeld = ref.watch(
        voiceTransmitHoldProvider.select(
          (VoiceTransmitHoldState hold) => hold.pushToMuteHeld,
        ),
      );
      final bool androidMicSilenced = ref.watch(androidMicSilencedProvider);
      final bool gateTracksSpeech = ref.watch(
        voiceSettingsProvider.select(voiceActivityGateApplies),
      );
      final SelfTransmitStatus? status = resolveSelfTransmitStatus(
        phase: phase,
        audio: audio,
        mode: mode,
        gateOpen: gateOpen,
        androidMicSilenced: androidMicSilenced,
        gateTracksSpeech: gateTracksSpeech,
        pushToMuteHeld: pushToMuteHeld,
      );
      if (status == null) {
        return null;
      }
      return SelfTransmitView(
        status: status,
        audio: audio,
        androidMicSilenced: androidMicSilenced,
        pushToMuteHeld: pushToMuteHeld,
      );
    }, name: 'selfTransmitViewProvider');

/// Test seam: called on every build of [VoiceSelfStatusChip]. Null in
/// production.
@visibleForTesting
void Function()? debugOnVoiceSelfStatusChipBuild;

/// Size of the chip's glyph, in logical pixels.
const double kVoiceSelfStatusGlyphSize = 18;

/// The chip. Empty outside a call.
///
/// [background] is the colour the chip fills itself with; it defaults to
/// the theme's tertiary background. Pass it where the chip sits on a fixed
/// surface (the call screen's black control bar). The glyph and the words
/// are lifted to WCAG contrast against it (3:1 and 4.5:1). [width] fixes the
/// chip's width, for a row whose other controls must not move when the
/// label changes; the label is shortened with an ellipsis then, and the
/// tooltip still has it in full.
class VoiceSelfStatusChip extends ConsumerWidget {
  const VoiceSelfStatusChip({this.background, this.width, super.key});

  final Color? background;
  final double? width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugOnVoiceSelfStatusChipBuild?.call();
    final SelfTransmitView? view = ref.watch(selfTransmitViewProvider);
    if (view == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfTransmitStatus status = view.status;
    final bool pushToTalk =
        status == SelfTransmitStatus.pttIdle ||
        status == SelfTransmitStatus.pttTalking;
    final String? pttKeyLabel = pushToTalk
        ? ref.watch(
            keybindPreferencesProvider.select(
              (KeybindPreferencesState state) => _pttKeyLabel(l10n, state),
            ),
          )
        : null;
    final FluxerColorTheme colors = context.colors;
    final VoiceSelfStatusChipColors palette = voiceSelfStatusChipColors(
      colors,
      status,
      background: background,
    );
    final String label = selfTransmitLabel(l10n, status);
    final Duration fade = status.isTalking
        ? context.motion.normal
        : Duration.zero;
    final Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _Glyph(status: status, color: palette.glyph),
        SizedBox(width: context.layout.s2),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.categoryName.copyWith(
              color: palette.text,
              height: 18 / 14,
            ),
          ),
        ),
      ],
    );
    return Semantics(
      container: true,
      liveRegion: true,
      label: selfTransmitSemanticsLabel(l10n, status),
      child: ExcludeSemantics(
        child: Tooltip(
          message: selfTransmitTooltip(l10n, view, pttKeyLabel: pttKeyLabel),
          excludeFromSemantics: true,
          child: AnimatedContainer(
            key: const ValueKey<String>('voice-self-status-chip'),
            duration: fade,
            curve: context.motion.curve,
            width: width,
            constraints: const BoxConstraints(minHeight: 28),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: palette.background,
              borderRadius: BorderRadius.circular(999),
            ),
            child: width == null
                ? content
                : Align(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: 1,
                    child: content,
                  ),
          ),
        ),
      ),
    );
  }
}

/// The name of the key that opens push-to-talk (or priority push-to-talk),
/// or null when none has a printable name.
String? _pttKeyLabel(FluxerLocalizations l10n, KeybindPreferencesState state) {
  for (final KeybindAction action in const <KeybindAction>[
    KeybindAction.voicePushToTalk,
    KeybindAction.voicePushToTalkPriority,
  ]) {
    final CustomKeybindEntry? entry = state.primaryFor(action);
    if (entry == null || !entry.isActive) {
      continue;
    }
    final List<String> chips = formatCustomKeybindChips(
      l10n,
      entry.combo.toKeybindCombo(),
    );
    if (chips.isNotEmpty) {
      return chips.join('+');
    }
  }
  return null;
}

class _Glyph extends StatelessWidget {
  const _Glyph({required this.status, required this.color});

  final SelfTransmitStatus status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final Widget glyph = PhosphorIcon(
      selfTransmitGlyph(status),
      size: kVoiceSelfStatusGlyphSize,
      color: color,
    );
    if (status != SelfTransmitStatus.serverMuted) {
      return glyph;
    }
    return SizedBox.square(
      dimension: kVoiceSelfStatusGlyphSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          glyph,
          PositionedDirectional(
            end: -4,
            bottom: -3,
            child: PhosphorIcon(
              kSelfTransmitServerBadge,
              size: 11,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// The colours the chip paints for one status.
typedef VoiceSelfStatusChipColors = ({
  Color background,
  Color glyph,
  Color text,
});

/// The chip's colours for [status] in [colors], with the glyph at 3:1 and
/// the words at 4.5:1 against the chip's own fill.
///
/// A talking status fills the chip with its tone, so the onset reads as a
/// change of brightness and not only of colour. [background] replaces the
/// theme's fill for the other statuses.
VoiceSelfStatusChipColors voiceSelfStatusChipColors(
  FluxerColorTheme colors,
  SelfTransmitStatus status, {
  Color? background,
}) {
  final Color base = _opaque(colors.backgroundPrimary, const Color(0xFF000000));
  final Color tone = _opaque(
    _toneColor(colors, selfTransmitTone(status)),
    base,
  );
  if (status.isTalking) {
    final Color ink =
        contrastRatio(const Color(0xFFFFFFFF), tone) >=
            contrastRatio(const Color(0xFF000000), tone)
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF000000);
    return (
      background: tone,
      glyph: _lift(ink, tone, kWcagMinimumNonTextContrast),
      text: _lift(ink, tone, kWcagMinimumTextContrast),
    );
  }
  final Color fill = _opaque(background ?? colors.backgroundTertiary, base);
  return (
    background: fill,
    glyph: _lift(tone, fill, kWcagMinimumNonTextContrast),
    text: _lift(tone, fill, kWcagMinimumTextContrast),
  );
}

Color _toneColor(FluxerColorTheme colors, SelfTransmitTone tone) =>
    switch (tone) {
      SelfTransmitTone.neutral => colors.textPrimary,
      SelfTransmitTone.live => colors.statusOnline,
      SelfTransmitTone.pending => colors.statusIdle,
      SelfTransmitTone.warning => colors.accentWarning,
      SelfTransmitTone.danger => colors.statusDanger,
    };

Color _opaque(Color color, Color base) =>
    color.a >= 1 ? color : compositeOver(color, base);

final Map<(Color, Color, double), Color> _liftCache =
    <(Color, Color, double), Color>{};

/// [ensureContrast], cached: the chip rebuilds whenever the player starts
/// or stops talking, and a failing colour costs a few dozen HCT solves.
Color _lift(Color foreground, Color background, double minimum) {
  final (Color, Color, double) key = (foreground, background, minimum);
  final Color? cached = _liftCache[key];
  if (cached != null) {
    return cached;
  }
  if (_liftCache.length >= 64) {
    _liftCache.clear();
  }
  return _liftCache[key] = ensureContrast(foreground, background, minimum);
}
