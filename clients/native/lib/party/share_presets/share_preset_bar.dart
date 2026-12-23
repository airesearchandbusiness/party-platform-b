import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/screen_share_settings_view.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/video_quality_labels.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_picker.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/picker_style.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_settings_view_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_p2p_mode_provider.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_presets.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/share_presets/share_mode_description.dart';
import 'package:fluxer_app/party/share_presets/share_note.dart';
import 'package:fluxer_app/party/share_presets/share_preset_layout.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Long enough that crossing the bar on the way to the gear button shows no
/// tooltip.
const Duration _kTooltipDelay = Duration(milliseconds: 500);

/// Whether this platform restarts the capture for a new frame rate. A
/// provider, so that tests can set it on any host.
final Provider<bool> shareRestartsCaptureProvider = Provider<bool>(
  (Ref _) => canRestartScreenCaptureSilently,
);

/// The four share choices in the share picker, above its footer.
///
/// A radio group with one tab stop. Arrow keys only move the focus, so
/// passing over a choice never restarts a running stream; Space or Enter
/// picks it. In a short picker it gives way to the sources.
class PartySharePresetBar extends ConsumerStatefulWidget {
  const PartySharePresetBar({
    required this.enabled,
    required this.mode,
    super.key,
  });

  final bool enabled;
  final ScreenSharePickerMode mode;

  @override
  ConsumerState<PartySharePresetBar> createState() =>
      _PartySharePresetBarState();
}

class _PartySharePresetBarState extends ConsumerState<PartySharePresetBar> {
  late final Map<StreamingMode, FocusNode> _nodes = <StreamingMode, FocusNode>{
    for (final StreamingMode mode in StreamingMode.values)
      mode: FocusNode(debugLabel: 'share-preset-${mode.name}')
        ..addListener(_handleFocusChange),
  };
  StreamingMode _selected = StreamingMode.screenshare;

  @override
  void dispose() {
    for (final FocusNode node in _nodes.values) {
      node
        ..removeListener(_handleFocusChange)
        ..dispose();
    }
    super.dispose();
  }

  StreamingMode? get _focused {
    for (final MapEntry<StreamingMode, FocusNode> entry in _nodes.entries) {
      if (entry.value.hasFocus) {
        return entry.key;
      }
    }
    return null;
  }

  /// Afterwards: a node may not change while the focus manager is still
  /// telling the others.
  void _handleFocusChange() {
    scheduleMicrotask(() {
      if (mounted) {
        _syncTabStop();
      }
    });
  }

  /// Tab stops at the focused tile, else at the selected one.
  void _syncTabStop() {
    final StreamingMode stop = _focused ?? _selected;
    for (final MapEntry<StreamingMode, FocusNode> entry in _nodes.entries) {
      entry.value.skipTraversal = entry.key != stop;
    }
  }

  void _select(StreamingMode mode) {
    if (mode != ref.read(voiceSettingsProvider).streamingMode) {
      unawaited(
        ref.read(voiceSettingsProvider.notifier).setStreamingMode(mode),
      );
    }
  }

  KeyEventResult _handleKey(KeyEvent event, {required int columns}) {
    final StreamingMode? focused = _focused;
    final HardwareKeyboard keyboard = HardwareKeyboard.instance;
    if (event is KeyUpEvent ||
        focused == null ||
        keyboard.isAltPressed ||
        keyboard.isControlPressed ||
        keyboard.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    final int count = StreamingMode.values.length;
    final int forward = Directionality.of(context) == TextDirection.rtl
        ? -1
        : 1;
    // In one row, up and down step like left and right, as in any radio
    // group.
    final int row = columns < count ? columns : 1;
    final int? target = switch (event.logicalKey) {
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => count - 1,
      LogicalKeyboardKey.arrowRight => focused.index + forward,
      LogicalKeyboardKey.arrowLeft => focused.index - forward,
      LogicalKeyboardKey.arrowDown => focused.index + row,
      LogicalKeyboardKey.arrowUp => focused.index - row,
      _ => null,
    };
    if (target == null) {
      return KeyEventResult.ignored;
    }
    _nodes[StreamingMode.values[target % count]]!.requestFocus();
    return KeyEventResult.handled;
  }

  ShareNote _noteFor(
    StreamingMode mode,
    VoiceChannelMode channelMode,
    ScreenShareQuality? instanceLimit, {
    required bool restartsCapture,
  }) => shareNoteFor(
    pickerMode: widget.mode,
    restartsCapture: restartsCapture,
    channelMode: channelMode,
    selected: mode,
    instanceLimit: instanceLimit,
  );

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ScreenShareSettingsView view = ref.watch(
      screenShareSettingsViewProvider,
    );
    final VoiceChannelMode channelMode = ref.watch(
      activeVoiceChannelModeProvider,
    );
    final bool restartsCapture = ref.watch(shareRestartsCaptureProvider);
    _selected = view.mode;
    _syncTabStop();

    final Size window = MediaQuery.sizeOf(context);
    final ScreenSharePickerMetrics metrics = ScreenSharePickerMetrics.of(
      window,
    );
    final Size frame = metrics.frameSize(window);
    final double textScale =
        MediaQuery.textScalerOf(context).scale(kSharePresetLabelFontSize) /
        kSharePresetLabelFontSize;
    final int columns = sharePresetColumns(
      frameWidth: frame.width,
      padding: metrics.padding,
      textScale: textScale,
    );
    final SharePresetBarSpace space = sharePresetBarSpace(
      frameHeight: frame.height,
      padding: metrics.padding,
      textScale: textScale,
      rows: StreamingMode.values.length ~/ columns,
    );
    if (space == SharePresetBarSpace.hidden) {
      return const SizedBox.shrink();
    }

    final ShareNote note = _noteFor(
      view.mode,
      channelMode,
      view.instanceLimit,
      restartsCapture: restartsCapture,
    );
    // Where another choice would show a note, keep its room, so the tiles do
    // not move under the pointer when the choice changes.
    final ShareNote noteRoom = StreamingMode.values
        .map(
          (StreamingMode mode) => _noteFor(
            mode,
            channelMode,
            view.instanceLimit,
            restartsCapture: restartsCapture,
          ),
        )
        .firstWhere(
          (ShareNote candidate) => candidate != ShareNote.none,
          orElse: () => ShareNote.none,
        );
    final String? noteText = _noteText(
      l10n,
      note == ShareNote.none ? noteRoom : note,
      view.instanceLimit,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        metrics.padding,
        kSharePresetBarTopPadding,
        metrics.padding,
        0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: kSharePresetNoteGap,
        children: <Widget>[
          Semantics(
            container: true,
            explicitChildNodes: true,
            label: l10n.audioAndVideoStreamingModeSectionTitle,
            child: FocusTraversalGroup(
              child: Focus(
                canRequestFocus: false,
                skipTraversal: true,
                includeSemantics: false,
                onKeyEvent: (FocusNode _, KeyEvent event) =>
                    _handleKey(event, columns: columns),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: kSharePresetGap,
                  children: <Widget>[
                    for (
                      int start = 0;
                      start < StreamingMode.values.length;
                      start += columns
                    )
                      _buildRow(
                        l10n,
                        view,
                        StreamingMode.values.sublist(start, start + columns),
                        // Away from the other row: all four choices stay in
                        // sight while the player decides.
                        tooltipPosition: start == 0
                            ? FluxerTooltipPosition.above
                            : FluxerTooltipPosition.below,
                      ),
                  ],
                ),
              ),
            ),
          ),
          if (space == SharePresetBarSpace.full && noteText != null)
            Visibility(
              visible: note != ShareNote.none,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: Text(
                noteText,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textSecondary,
                  fontSize: kSharePresetNoteFontSize,
                  height: kSharePresetNoteLineHeight / kSharePresetNoteFontSize,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRow(
    FluxerLocalizations l10n,
    ScreenShareSettingsView view,
    List<StreamingMode> modes, {
    required FluxerTooltipPosition tooltipPosition,
  }) {
    // Tiles of one row share the height of the tallest label.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: kSharePresetGap,
        children: <Widget>[
          for (final StreamingMode mode in modes)
            Expanded(
              child: _SharePresetTile(
                key: ValueKey<StreamingMode>(mode),
                label: streamingModeLabel(l10n, mode),
                description: partyShareModeDescription(l10n, view, mode),
                tooltipPosition: tooltipPosition,
                icon: _icon(mode),
                selected: mode == view.mode,
                enabled: widget.enabled,
                focusNode: _nodes[mode]!,
                onTap: () => _select(mode),
              ),
            ),
        ],
      ),
    );
  }

  static PhosphorIconData _icon(StreamingMode mode) => switch (mode) {
    StreamingMode.gaming => PhosphorIconsFill.gameController,
    StreamingMode.screenshare => PhosphorIconsBold.textAa,
    StreamingMode.light => PhosphorIconsFill.leaf,
    StreamingMode.custom => PhosphorIconsBold.slidersHorizontal,
  };

  static String? _noteText(
    FluxerLocalizations l10n,
    ShareNote note,
    ScreenShareQuality? instanceLimit,
  ) => switch (note) {
    ShareNote.none => null,
    ShareNote.blankOnChange => l10n.partyShareNoteBlankOnChange,
    ShareNote.perViewer => l10n.partyShareNotePerViewer,
    ShareNote.serverLimit =>
      instanceLimit == null
          ? null
          : l10n.audioAndVideoInstanceScreenShareLimit(
              screenShareResolutionLabel(l10n, instanceLimit.resolution),
              instanceLimit.frameRate,
            ),
  };
}

class _SharePresetTile extends StatelessWidget {
  const _SharePresetTile({
    required this.label,
    required this.description,
    required this.tooltipPosition,
    required this.icon,
    required this.selected,
    required this.enabled,
    required this.focusNode,
    required this.onTap,
    super.key,
  });

  final String label;
  final String description;
  final FluxerTooltipPosition tooltipPosition;
  final PhosphorIconData icon;
  final bool selected;
  final bool enabled;
  final FocusNode focusNode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = context.layout.radiusMd;
    return FluxerTooltip(
      // Not `message`: that would be read out next to the label below.
      // A rich message has no width limit of its own.
      richMessage: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: FluxerTooltipMaxWidth.xl.width!),
        child: Text(description, textAlign: TextAlign.center),
      ),
      position: tooltipPosition,
      showDelay: _kTooltipDelay,
      child: MergeSemantics(
        child: Semantics(
          inMutuallyExclusiveGroup: true,
          child: FluxerTappable(
            onTap: onTap,
            enabled: enabled,
            checked: selected,
            button: false,
            focusNode: focusNode,
            focusRingRadius: radius,
            semanticLabel: '$label. $description',
            excludeChildSemantics: true,
            minSize: const Size(0, kSharePresetTileMinHeight),
            builder: (BuildContext context, Set<WidgetState> states) {
              final Color foreground =
                  selected ||
                      states.contains(WidgetState.hovered) ||
                      states.contains(WidgetState.focused)
                  ? context.colors.textPrimary
                  : context.colors.textSecondary;
              return DecoratedBox(
                decoration: BoxDecoration(
                  color: selected
                      ? context.colors.backgroundModifierSelected
                      : context.colors.backgroundTertiary,
                  borderRadius: radius,
                  border: Border.all(
                    color: selected
                        ? context.colors.accentPrimary
                        : context.colors.borderColor,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kSharePresetTileHorizontalPadding,
                    vertical: kSharePresetTileVerticalPadding,
                  ),
                  child: Row(
                    children: <Widget>[
                      PhosphorIcon(
                        icon,
                        size: kSharePresetTileIconSize,
                        color: foreground,
                      ),
                      const SizedBox(width: kSharePresetTileIconGap),
                      Expanded(
                        child: Text(
                          label,
                          style: context.textStyles.label.copyWith(
                            color: foreground,
                            fontSize: kSharePresetLabelFontSize,
                            fontWeight: FontWeight.w600,
                            height:
                                kSharePresetLabelLineHeight /
                                kSharePresetLabelFontSize,
                          ),
                        ),
                      ),
                      const SizedBox(width: kSharePresetTileCheckGap),
                      // The room stays, so a label does not wrap anew when
                      // its tile is picked.
                      SizedBox.square(
                        dimension: kSharePresetTileCheckSize,
                        child: selected
                            ? PhosphorIcon(
                                PhosphorIconsBold.check,
                                size: kSharePresetTileCheckSize,
                                color: context.colors.textPrimary,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
