import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_composer_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_slash_session.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_time_labels.dart';
import 'package:fluxer_app/party/play_times/play_time_phrase.dart';
import 'package:fluxer_app/party/play_times/play_time_picker.dart';
import 'package:fluxer_app/party/play_times/play_time_token.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/party/play_times/play_times_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// How long typing must pause before the text is searched for a time.
const Duration kPlayTimeSuggestionDelay = Duration(milliseconds: 400);

/// In a window shorter than this, the messages need the room more than the
/// suggestion does.
const double kPlayTimeStripMinimumWindowHeight = 440;

/// How far the clock may move what the shown words mean before a press shows
/// the new time instead of using the old one. "in 30 min" moves on by a
/// minute every minute; a press right after such a step still counts.
const int _kShownTimeToleranceSeconds = 60;

const double _kStripFontSize = 14;
const double _kStripPadding = 4;

/// The exact height of the suggestion line, known before layout so the
/// input below it can be given the rest.
double playTimeStripExtent(TextScaler textScaler, {required bool touch}) {
  final double button = touch
      ? FluxerButtonSize.small.height
      : FluxerButtonSize.compact.height;
  return math.max(
        button,
        (textScaler.scale(_kStripFontSize) * 1.5).ceilToDouble(),
      ) +
      2 * _kStripPadding;
}

/// Lets the menus of the composer open the time picker.
class PartyPlayTimeScope extends InheritedWidget {
  const PartyPlayTimeScope({
    required this.openPicker,
    required super.child,
    super.key,
  });

  final VoidCallback openPicker;

  @override
  bool updateShouldNotify(PartyPlayTimeScope oldWidget) => false;
}

/// How a menu opened from [anchorContext] opens the time picker, or null
/// where no composer is around. Look it up before showing the menu: the
/// menu's own context is outside the composer.
///
/// A narrow window opens its menu with the context of the whole composer,
/// which is above the scope, so the scope is also looked for below.
VoidCallback? partyPlayTimePickerOpener(BuildContext anchorContext) {
  PartyPlayTimeScope? scope = anchorContext
      .getInheritedWidgetOfExactType<PartyPlayTimeScope>();
  void find(Element element) {
    if (scope != null) {
      return;
    }
    if (element.widget case final PartyPlayTimeScope found) {
      scope = found;
    } else {
      element.visitChildElements(find);
    }
  }

  if (scope == null) {
    anchorContext.visitChildElements(find);
  }
  return scope?.openPicker;
}

/// Wraps the composer's input: shows a line above it when the player typed a
/// time, and inserts picked times into it. The text is only ever changed by
/// a press.
class PartyPlayTimeComposer extends ConsumerStatefulWidget {
  const PartyPlayTimeComposer({
    required this.channelId,
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.slashSession,
    required this.voiceRecording,
    required this.maxHeight,
    required this.builder,
    super.key,
  });

  final String channelId;
  final TextEditingController controller;
  final FocusNode focusNode;

  /// Whether the player may write here.
  final bool enabled;
  final ComposerSlashSession slashSession;
  final VoiceMessageRecordingController voiceRecording;

  /// The height the input and the suggestion line share.
  final double maxHeight;

  /// Builds the input into the height that is left.
  final Widget Function(double maxHeight) builder;

  @override
  ConsumerState<PartyPlayTimeComposer> createState() =>
      _PartyPlayTimeComposerState();
}

class _PartyPlayTimeComposerState extends ConsumerState<PartyPlayTimeComposer> {
  Timer? _debounce;
  PlayTimePhrase? _suggestion;

  /// Whether [_suggestion] is new to a screen reader.
  bool _announce = false;
  final Set<String> _announced = <String>{};
  String? _dismissedSource;
  TextEditingValue _seen = TextEditingValue.empty;
  bool _pickerOpen = false;

  @override
  void initState() {
    super.initState();
    _seen = widget.controller.value;
    widget.controller.addListener(_onEdited);
    widget.focusNode.addListener(_schedule);
    widget.slashSession.addListener(_onSessionChanged);
    widget.voiceRecording.addListener(_onSessionChanged);
    ref.listenManual<String?>(playTimePickerRequestProvider, (
      String? _,
      String? channelId,
    ) {
      if (channelId != null) {
        _takeRequestAfterFrame();
      }
    }, fireImmediately: true);
  }

  @override
  void didUpdateWidget(PartyPlayTimeComposer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onEdited);
      widget.controller.addListener(_onEdited);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_schedule);
      widget.focusNode.addListener(_schedule);
    }
    if (oldWidget.slashSession != widget.slashSession) {
      oldWidget.slashSession.removeListener(_onSessionChanged);
      widget.slashSession.addListener(_onSessionChanged);
    }
    if (oldWidget.voiceRecording != widget.voiceRecording) {
      oldWidget.voiceRecording.removeListener(_onSessionChanged);
      widget.voiceRecording.addListener(_onSessionChanged);
    }
    if (oldWidget.channelId != widget.channelId ||
        oldWidget.controller != widget.controller) {
      _forget();
      _suggestion = null;
      _seen = widget.controller.value;
      _schedule();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    widget.controller.removeListener(_onEdited);
    widget.focusNode.removeListener(_schedule);
    widget.slashSession.removeListener(_onSessionChanged);
    widget.voiceRecording.removeListener(_onSessionChanged);
    super.dispose();
  }

  /// A slash command or a voice message has the input.
  bool get _inputTaken =>
      widget.slashSession.isActive || widget.voiceRecording.isActive;

  bool get _canInsert => mounted && widget.enabled && !_inputTaken;

  void _forget() {
    _dismissedSource = null;
    _announced.clear();
  }

  void _onEdited() {
    final TextEditingValue value = widget.controller.value;
    if (value == _seen) {
      return;
    }
    _seen = value;
    if (value.text.isEmpty) {
      _forget();
    }
    final PlayTimePhrase? suggestion = _suggestion;
    // At once, not after the pause: a lookup can stay away for long, while an
    // input method composes or once the field lost the focus.
    if (suggestion != null && _readAgain(suggestion) == null) {
      _show(null);
    }
    _schedule();
  }

  void _onSessionChanged() {
    if (_inputTaken) {
      _debounce?.cancel();
      _show(null);
    } else {
      _schedule();
    }
  }

  /// What [phrase] means in the text and at the time of now. Null when its
  /// words changed or go on ("tonight at 9" became "tonight at 9:30"), or
  /// when its time has passed.
  PlayTimePhrase? _readAgain(PlayTimePhrase phrase) {
    final PlayTimePhrase? now = _phraseAt(phrase.end);
    return now != null &&
            now.start == phrase.start &&
            now.end == phrase.end &&
            now.source == phrase.source
        ? now
        : null;
  }

  void _schedule() {
    _debounce?.cancel();
    if (widget.controller.text.isEmpty || !widget.focusNode.hasFocus) {
      return;
    }
    _debounce = Timer(kPlayTimeSuggestionDelay, _lookUp);
  }

  PlayTimePhrase? _phraseAt(int caret) => findPlayTimePhrase(
    text: widget.controller.text,
    caret: caret,
    nowUtc: ref.read(playTimeClockProvider)().toUtc(),
    offsetAt: ref.read(playTimeOffsetProvider),
    weekdayNames: playTimeWeekdayNames(
      FluxerLocalizations.of(context).localeName,
    ),
  );

  void _lookUp() {
    // Losing the focus keeps the line: the player may be pressing it.
    if (!mounted || !widget.focusNode.hasFocus) {
      return;
    }
    if (!_canInsert || !ref.read(partySettingProvider(kPlayTimeSuggestions))) {
      _show(null);
      return;
    }
    final TextEditingValue value = widget.controller.value;
    if (value.isComposingRangeValid && !value.composing.isCollapsed) {
      // An input method is still building this word; its next edit asks again.
      return;
    }
    if (!value.selection.isValid || !value.selection.isCollapsed) {
      _show(null);
      return;
    }
    final PlayTimePhrase? phrase = _phraseAt(value.selection.extentOffset);
    _show(phrase?.source == _dismissedSource ? null : phrase);
  }

  void _show(PlayTimePhrase? phrase) {
    if (!mounted || phrase == _suggestion) {
      return;
    }
    // The same words found again keep their announcement as it was.
    final bool isSame = phrase != null && phrase.source == _suggestion?.source;
    setState(() {
      _suggestion = phrase;
      if (phrase != null && !isSame) {
        _announce = _announced.add(phrase.source);
      }
    });
  }

  void _dismiss() {
    _dismissedSource = _suggestion?.source;
    _show(null);
    widget.focusNode.requestFocus();
  }

  void _useSuggestion() {
    final PlayTimePhrase? shown = _suggestion;
    if (shown == null) {
      return;
    }
    final int unix = shown.time.unixSeconds;
    final PlayTimePhrase? now = _canInsert ? _readAgain(shown) : null;
    if (now != null &&
        (now.time.unixSeconds - unix).abs() > _kShownTimeToleranceSeconds) {
      // The words mean another time by now. Never insert one that was not on
      // screen: show it, and leave it to the next press.
      _show(now);
    } else {
      _show(null);
      if (now != null) {
        _replace(shown.start, shown.end, playTimeInlineToken(unix));
      }
    }
    widget.focusNode.requestFocus();
    // The field may have had the focus all along, which starts no lookup.
    _schedule();
  }

  void _replace(int start, int end, String replacement) {
    final String text = widget.controller.text;
    widget.controller.value = TextEditingValue(
      text: text.replaceRange(start, end, replacement),
      selection: TextSelection.collapsed(offset: start + replacement.length),
    );
  }

  void _openPicker() => unawaited(_pickAndInsert());

  Future<void> _pickAndInsert() async {
    if (_pickerOpen || !_canInsert) {
      return;
    }
    final String channelId = widget.channelId;
    final String text = widget.controller.text;
    TextSelection selection = widget.controller.selection;
    if (!selection.isValid || selection.end > text.length) {
      selection = TextSelection.collapsed(offset: text.length);
    }
    final int? initialUnix =
        _suggestion?.time.unixSeconds ??
        _phraseAt(selection.end)?.time.unixSeconds;
    _pickerOpen = true;
    final int? unix;
    try {
      unix = await showPlayTimePicker(context, initialUnix: initialUnix);
    } finally {
      _pickerOpen = false;
    }
    if (!mounted || widget.channelId != channelId) {
      return;
    }
    if (unix != null && _canInsert) {
      _insertAt(selection, playTimeToken(unix));
    }
    if (widget.enabled) {
      widget.focusNode.requestFocus();
    }
  }

  void _insertAt(TextSelection selection, String token) {
    final String text = widget.controller.text;
    final int start = math.min(selection.start, text.length);
    final int end = math.min(selection.end, text.length);
    bool touches(int index) =>
        index >= 0 && index < text.length && text[index].trim().isNotEmpty;
    _replace(
      start,
      end,
      '${touches(start - 1) ? ' ' : ''}$token${touches(end) ? ' ' : ''}',
    );
  }

  void _takeRequestAfterFrame() {
    // The attachment panel closes in this frame.
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      if (mounted &&
          ref
              .read(playTimePickerRequestProvider.notifier)
              .take(widget.channelId)) {
        _openPicker();
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  Widget build(BuildContext context) {
    final PlayTimePhrase? suggestion =
        ref.watch(partySettingProvider(kPlayTimeSuggestions)) &&
            widget.enabled &&
            !_inputTaken
        ? _suggestion
        : null;
    final bool touch = !usesDesktopPointerUi(context);
    final double extent = playTimeStripExtent(
      MediaQuery.textScalerOf(context),
      touch: touch,
    );
    final bool fits =
        MediaQuery.sizeOf(context).height >=
            kPlayTimeStripMinimumWindowHeight &&
        widget.maxHeight - extent >= MobileComposerLayout.minHeight;
    final bool shows = suggestion != null && fits;
    return PartyPlayTimeScope(
      openPicker: _openPicker,
      // The slot stays when it is empty, so the input keeps its state.
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (shows)
            _SuggestionStrip(
              key: const ValueKey<String>('party-play-time-strip'),
              time: suggestion.time.unixSeconds,
              extent: extent,
              touch: touch,
              liveRegion: _announce,
              onUse: _useSuggestion,
              onDismiss: _dismiss,
            )
          else
            const SizedBox.shrink(),
          KeyedSubtree(
            key: const ValueKey<String>('party-play-time-input'),
            child: widget.builder(
              shows ? widget.maxHeight - extent : widget.maxHeight,
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionStrip extends ConsumerWidget {
  const _SuggestionStrip({
    required this.time,
    required this.extent,
    required this.touch,
    required this.liveRegion,
    required this.onUse,
    required this.onDismiss,
    super.key,
  });

  final int time;
  final double extent;
  final bool touch;
  final bool liveRegion;
  final VoidCallback onUse;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PlayTimeLabels labels = PlayTimeLabels(
      l10n: l10n,
      use12Hour: ref.watch(use12HourTimeFormatProvider),
      offsetAt: ref.watch(playTimeOffsetProvider),
    );
    final FluxerButtonSize size = touch
        ? FluxerButtonSize.small
        : FluxerButtonSize.compact;
    // Part of the field, so a press neither blurs it nor drops the keyboard.
    return TextFieldTapRegion(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: context.motion.fast,
        builder: (BuildContext context, double opacity, Widget? child) =>
            Opacity(
              opacity: opacity,
              alwaysIncludeSemantics: true,
              child: child,
            ),
        child: Container(
          height: extent,
          padding: const EdgeInsetsDirectional.only(
            start: 12,
            end: 4,
            top: _kStripPadding,
            bottom: _kStripPadding,
          ),
          // On a phone the line floats over the messages, outside the box.
          decoration: isMobileLayout(context)
              ? BoxDecoration(
                  color: context.colors.backgroundSecondaryLighter,
                  borderRadius: context.layout.radiusLg,
                )
              : null,
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) => Row(
              children: <Widget>[
                ExcludeSemantics(
                  child: PhosphorIcon(
                    PhosphorIconsBold.clock,
                    size: 16,
                    color: context.colors.textSecondary,
                  ),
                ),
                SizedBox(width: context.layout.s2),
                Expanded(
                  child: Semantics(
                    container: true,
                    liveRegion: liveRegion,
                    label: l10n.partyPlayTimeSuggestionSemantics(
                      labels.full(time),
                    ),
                    child: ExcludeSemantics(
                      child: Text(
                        labels.short(
                          time,
                          now: ref.read(playTimeClockProvider)(),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodySmall.copyWith(
                          fontSize: _kStripFontSize,
                          color: context.colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: context.layout.s2),
                ConstrainedBox(
                  // A long translation leaves room for the time itself.
                  constraints: BoxConstraints(
                    maxWidth: constraints.maxWidth * 0.55,
                  ),
                  child: FluxerButton.secondary(
                    label: l10n.partyPlayTimeUse,
                    size: size,
                    fitContent: true,
                    onPressed: onUse,
                  ),
                ),
                SizedBox(width: context.layout.s1),
                FluxerTooltip(
                  message: l10n.partyPlayTimeDismiss,
                  child: FluxerButton.ghost(
                    icon: PhosphorIconsBold.x,
                    semanticLabel: l10n.partyPlayTimeDismiss,
                    size: size,
                    isSquare: true,
                    onPressed: onDismiss,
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
