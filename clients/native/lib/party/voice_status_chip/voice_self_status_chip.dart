// The always-visible "am I transmitting?" chip: one glyph and a few words
// that say what the player's own microphone is doing, in the same place on
// every voice surface (sidebar voice status, call bar, call screen control
// bar). It reads the shared providers of the voice packages and keeps no
// state of its own beyond a display-only hold of "Talking" between words.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/scheduler.dart' show SchedulerBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart'
    show voiceActivityGateApplies;
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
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

/// How long the chip keeps saying "Talking" after the voice-activity gate
/// closes. The gate itself closes 300 ms after the last word, so without
/// this the chip would flip between "Live" and "Talking" at speech rhythm.
/// Display only: the gate and what others hear are not touched. Push-to-talk
/// is never held, so letting go of the key shows at once.
const Duration kVoiceSelfStatusTalkingHold = Duration(milliseconds: 700);

/// The local microphone gate with its closing delayed by
/// [kVoiceSelfStatusTalkingHold], for the chip's voice-activity "Talking".
final NotifierProvider<VoiceSelfStatusHeldGate, bool>
voiceSelfStatusHeldGateProvider =
    NotifierProvider<VoiceSelfStatusHeldGate, bool>(
      VoiceSelfStatusHeldGate.new,
      name: 'voiceSelfStatusHeldGateProvider',
    );

/// Notifier of [voiceSelfStatusHeldGateProvider].
class VoiceSelfStatusHeldGate extends Notifier<bool> {
  Timer? _release;

  @override
  bool build() {
    ref
      ..onDispose(() => _release?.cancel())
      ..listen<bool>(voiceMicrophoneGateOpenProvider, (bool? _, bool open) {
        _release?.cancel();
        _release = null;
        if (open) {
          state = true;
          return;
        }
        _release = Timer(kVoiceSelfStatusTalkingHold, () {
          _release = null;
          state = false;
        });
      });
    return ref.read(voiceMicrophoneGateOpenProvider);
  }
}

/// Session errors that mean the call could not open or publish the
/// microphone while the player's own audio state still says unmuted.
bool _micFailed(VoiceSessionState state) =>
    state.errorMessage == kVoiceSessionErrorMicPublish ||
    state.errorMessage == kVoiceSessionErrorMicPermission;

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
      final bool gateTracksSpeech = ref.watch(
        voiceSettingsProvider.select(voiceActivityGateApplies),
      );
      final bool gateOpen = mode == TransmitMode.voiceActivity
          ? ref.watch(voiceSelfStatusHeldGateProvider)
          : ref.watch(voiceMicrophoneGateOpenProvider);
      final bool pushToMuteHeld = ref.watch(
        voiceTransmitHoldProvider.select(
          (VoiceTransmitHoldState hold) => hold.pushToMuteHeld,
        ),
      );
      final bool androidMicSilenced = ref.watch(androidMicSilencedProvider);
      final bool micFailed = ref.watch(voiceSessionProvider.select(_micFailed));
      final SelfTransmitStatus? status = resolveSelfTransmitStatus(
        phase: phase,
        audio: audio,
        mode: mode,
        gateOpen: gateOpen,
        androidMicSilenced: androidMicSilenced,
        gateTracksSpeech: gateTracksSpeech,
        pushToMuteHeld: pushToMuteHeld,
        micFailed: micFailed,
      );
      if (status == null) {
        return null;
      }
      return SelfTransmitView(
        status: status,
        audio: audio,
        androidMicSilenced: androidMicSilenced,
        pushToMuteHeld: pushToMuteHeld,
        micFailed: micFailed,
      );
    }, name: 'selfTransmitViewProvider');

/// Test seam: called on every build of [VoiceSelfStatusChip]. Null in
/// production.
@visibleForTesting
void Function()? debugOnVoiceSelfStatusChipBuild;

/// Size of the chip's glyph, in logical pixels.
const double kVoiceSelfStatusGlyphSize = 18;

const double _kChipMinHeight = 28;
const double _kChipVerticalPadding = 4;
const double _kLabelFontSize = 14;
const double _kLabelLineHeight = 18;

/// The chips mounted now, oldest first. Only the oldest is a screen reader
/// live region, so a change is spoken once even when the sidebar, the call
/// bar and the call screen all show a chip.
final List<_VoiceSelfStatusChipState> _mountedChips =
    <_VoiceSelfStatusChipState>[];

/// The chip. Empty outside a call.
///
/// [background] is the colour the chip fills itself with; it defaults to
/// the theme's tertiary background. Pass it where the chip sits on a fixed
/// surface (the call screen's black control bar). The glyph and the words
/// are lifted to WCAG contrast against it (3:1 and 4.5:1). The words keep
/// the width of the longer of a talking state and its steady state, so the
/// chip does not change width with every word.
class VoiceSelfStatusChip extends ConsumerStatefulWidget {
  const VoiceSelfStatusChip({this.background, super.key});

  final Color? background;

  @override
  ConsumerState<VoiceSelfStatusChip> createState() =>
      _VoiceSelfStatusChipState();
}

class _VoiceSelfStatusChipState extends ConsumerState<VoiceSelfStatusChip> {
  @override
  void initState() {
    super.initState();
    _mountedChips.add(this);
  }

  @override
  void dispose() {
    final bool wasLiveRegion = identical(_mountedChips.firstOrNull, this);
    _mountedChips.remove(this);
    final _VoiceSelfStatusChipState? next = _mountedChips.firstOrNull;
    if (wasLiveRegion && next != null) {
      // The next chip takes over the live region after this frame.
      SchedulerBinding.instance.addPostFrameCallback((Duration _) {
        if (next.mounted) {
          next._takeOverLiveRegion();
        }
      });
    }
    super.dispose();
  }

  void _takeOverLiveRegion() => setState(() {});

  @override
  Widget build(BuildContext context) {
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
      background: widget.background,
    );
    final String label = selfTransmitLabel(l10n, status);
    final TextStyle style = context.textStyles.categoryName.copyWith(
      color: palette.text,
      fontSize: _kLabelFontSize,
      height: _kLabelLineHeight / _kLabelFontSize,
    );
    final SelfTransmitStatus? partner = _talkingPartner(status);
    final double reservedWidth = partner == null
        ? 0
        : math.max(
            _labelWidth(context, label, style),
            _labelWidth(context, selfTransmitLabel(l10n, partner), style),
          );
    // No animation: a fade of the fill under a switched foreground passes
    // through unreadable contrast, and a step is readable at every frame.
    return Semantics(
      container: true,
      liveRegion: identical(_mountedChips.firstOrNull, this),
      label: selfTransmitSemanticsLabel(l10n, status),
      hint: selfTransmitSemanticsHint(l10n, view, pttKeyLabel: pttKeyLabel),
      child: ExcludeSemantics(
        child: Tooltip(
          message: selfTransmitTooltip(l10n, view, pttKeyLabel: pttKeyLabel),
          excludeFromSemantics: true,
          child: Container(
            key: const ValueKey<String>('voice-self-status-chip'),
            constraints: const BoxConstraints(minHeight: _kChipMinHeight),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 10,
              vertical: _kChipVerticalPadding,
            ),
            decoration: BoxDecoration(
              color: palette.background,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _Glyph(status: status, color: palette.glyph),
                SizedBox(width: context.layout.s2),
                Flexible(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: reservedWidth),
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: style,
                    ),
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

/// The status a talking state and its steady state swap with between
/// words, or null for a status that has none.
SelfTransmitStatus? _talkingPartner(SelfTransmitStatus status) =>
    switch (status) {
      SelfTransmitStatus.pttIdle => SelfTransmitStatus.pttTalking,
      SelfTransmitStatus.pttTalking => SelfTransmitStatus.pttIdle,
      SelfTransmitStatus.live => SelfTransmitStatus.liveTalking,
      SelfTransmitStatus.liveTalking => SelfTransmitStatus.live,
      _ => null,
    };

double _labelWidth(BuildContext context, String text, TextStyle style) {
  final TextPainter painter = TextPainter(
    text: TextSpan(
      text: text,
      style: DefaultTextStyle.of(context).style.merge(style),
    ),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: 1,
  )..layout();
  final double width = painter.width;
  painter.dispose();
  return width.ceilToDouble();
}

/// Height of the chip under the current text scale.
double _chipHeight(BuildContext context) {
  final double line =
      MediaQuery.textScalerOf(context).scale(_kLabelFontSize) *
      _kLabelLineHeight /
      _kLabelFontSize;
  return math.max(
    _kChipMinHeight,
    math.max(line, kVoiceSelfStatusGlyphSize) + 2 * _kChipVerticalPadding,
  );
}

/// The call screen's control bar with the chip on its own row above the
/// bar's start edge, over the mute button.
///
/// The chip sits above the bar, not in its row, so the bar keeps its
/// upstream width: the call screen scales the bar down to fit narrow
/// windows, and a wider bar would shrink every call button with it. The
/// chip is as wide as the bar at most, and the row is only there in a call.
class VoiceHudSelfStatusChipSlot extends ConsumerWidget {
  const VoiceHudSelfStatusChipSlot({required this.bar, super.key});

  final Widget bar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool inCall = ref.watch(
      selfTransmitViewProvider.select((SelfTransmitView? view) => view != null),
    );
    final double chipHeight = _chipHeight(context);
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(
            top: inCall ? chipHeight + kVoiceHudBarPadding : 0,
          ),
          child: bar,
        ),
        if (inCall)
          PositionedDirectional(
            start: 0,
            end: 0,
            top: 0,
            height: chipHeight,
            child: const Align(
              alignment: AlignmentDirectional.bottomStart,
              child: VoiceSelfStatusChip(background: kVoiceHudSurface),
            ),
          ),
      ],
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
