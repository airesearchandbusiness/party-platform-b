import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_time_choices.dart';
import 'package:fluxer_app/party/play_times/play_time_labels.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// How often an open picker reads the clock again.
const Duration kPlayTimePickerRefresh = Duration(seconds: 30);

/// How long typing must pause before the window comments on what was typed:
/// "21:3" on the way to "21:30" is not a mistake yet.
const Duration kPlayTimePickerSettleDelay = Duration(milliseconds: 600);

/// Opens the "When?" window. Returns the picked instant in Unix seconds,
/// always still ahead, or null when the player closed it.
///
/// [initialUnix] is preselected when it is ahead and on an offered day.
Future<int?> showPlayTimePicker(BuildContext context, {int? initialUnix}) {
  final _InsertAction insert = _InsertAction();
  return FluxerModal.show<int>(
    context,
    title: FluxerLocalizations.of(context).partyPlayTimePickerTitle,
    builder: (BuildContext context, VoidCallback _) => _fitted(
      context,
      _PlayTimePickerBody(initialUnix: initialUnix, insert: insert),
    ),
    actionsBuilder: (void Function([int? result]) pop) => <Widget>[
      ListenableBuilder(
        listenable: insert,
        builder: (BuildContext context, Widget? _) => FluxerButton.primary(
          label: FluxerLocalizations.of(context).partyPlayTimeInsertButton,
          onPressed: insert.run,
        ),
      ),
    ],
  );
}

/// Leaves room for the title and the Insert button in a short window: the
/// dialog does not count its buttons when it limits [body]. The full-width
/// phone layout does, and needs nothing.
Widget _fitted(BuildContext context, Widget body) {
  if (isMobileLayout(context)) {
    return body;
  }
  final double height =
      MediaQuery.sizeOf(context).height -
      MediaQuery.viewInsetsOf(context).bottom;
  // Margins and paddings, then the title and the button with their text.
  final double taken = 160 + MediaQuery.textScalerOf(context).scale(60);
  return ConstrainedBox(
    constraints: BoxConstraints(maxHeight: math.max(0, height - taken)),
    child: SingleChildScrollView(child: body),
  );
}

/// What the Insert button does; the button is outside the scrolling body, so
/// it stays in view in a short window.
class _InsertAction extends ChangeNotifier {
  VoidCallback? _run;

  /// Null while there is no valid time.
  VoidCallback? get run => _run;

  void set(VoidCallback? run) {
    if (run != _run) {
      _run = run;
      notifyListeners();
    }
  }
}

class _PlayTimePickerBody extends ConsumerStatefulWidget {
  const _PlayTimePickerBody({required this.initialUnix, required this.insert});

  final int? initialUnix;
  final _InsertAction insert;

  @override
  ConsumerState<_PlayTimePickerBody> createState() =>
      _PlayTimePickerBodyState();
}

class _PlayTimePickerBodyState extends ConsumerState<_PlayTimePickerBody> {
  final TextEditingController _clockText = TextEditingController();
  final FocusNode _clockFocus = FocusNode();
  late CivilTime _day;
  late final Timer _refresh;

  /// The instant behind the fields when it came from a choice or a phrase.
  /// Kept because the fields alone cannot name the second of two equal times
  /// on the day the clocks go back. Null once the player edits a field.
  int? _exactUnix;

  /// Whether the player is done typing for now, so that an error may show and
  /// a screen reader may hear the result.
  bool _settled = true;
  Timer? _settle;

  int? _spokenUnix;
  String _spoken = '';

  @override
  void initState() {
    super.initState();
    final DateTime now = _now();
    _day = playDayOptions(now, _offsetAt).first;
    final int? initial = widget.initialUnix;
    if (initial != null &&
        initial > unixSecondsOf(now) &&
        playDayOptions(now, _offsetAt).contains(_dayOf(initial))) {
      _fill(initial);
    }
    _clockFocus.addListener(_onClockFocus);
    _refresh = Timer.periodic(kPlayTimePickerRefresh, (Timer _) {
      setState(() {});
      _syncInsert();
    });
    _syncInsert();
  }

  @override
  void dispose() {
    _refresh.cancel();
    _settle?.cancel();
    _clockText.dispose();
    _clockFocus.dispose();
    super.dispose();
  }

  DateTime _now() => ref.read(playTimeClockProvider)();

  ClockText _typed() => parseClockText(
    _clockText.text,
    use12Hour: ref.read(use12HourTimeFormatProvider),
  );

  UtcOffsetAt get _offsetAt => ref.read(playTimeOffsetProvider);

  PlayTimeLabels _labels(FluxerLocalizations l10n, {required bool use12Hour}) =>
      PlayTimeLabels(l10n: l10n, use12Hour: use12Hour, offsetAt: _offsetAt);

  CivilTime _dayOf(int unixSeconds) =>
      CivilTime.at(utcFromUnix(unixSeconds), _offsetAt).onDay(0);

  void _fill(int unixSeconds) {
    final CivilTime civil = CivilTime.at(utcFromUnix(unixSeconds), _offsetAt);
    _exactUnix = unixSeconds;
    _day = civil.onDay(0);
    _clockText.text = playClockInput((
      hour: civil.hour,
      minute: civil.minute,
    ), use12Hour: ref.read(use12HourTimeFormatProvider));
  }

  PlayTimeCheck _check() {
    final DateTime now = _now();
    final int? exact = _exactUnix;
    if (exact != null) {
      return (
        status: exact <= unixSecondsOf(now)
            ? PlayTimeStatus.past
            : PlayTimeStatus.ok,
        unixSeconds: exact,
      );
    }
    return validatePlayTime(
      day: _day,
      clock: _typed().clock,
      now: now,
      offsetAt: _offsetAt,
    );
  }

  /// The time to insert, or null while the fields hold none.
  int? _validUnix() {
    final PlayTimeCheck check = _check();
    return switch (check.status) {
      PlayTimeStatus.ok || PlayTimeStatus.shifted => check.unixSeconds,
      PlayTimeStatus.past || PlayTimeStatus.invalidTime => null,
    };
  }

  void _syncInsert() {
    // The button is built by the route, possibly in this same frame.
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      if (mounted) {
        widget.insert.set(_validUnix() == null ? null : _submit);
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _submit() {
    if (!mounted) {
      return;
    }
    // Checked again: the time may have passed since the last refresh.
    final int? unix = _validUnix();
    if (unix == null) {
      _settleNow();
      _syncInsert();
      // Enter takes the focus off the field; the player still has to fix it.
      _clockFocus.requestFocus();
      return;
    }
    Navigator.of(context).pop(unix);
  }

  void _settleNow() {
    _settle?.cancel();
    setState(() => _settled = true);
  }

  void _onClockFocus() {
    if (!_settled && !_clockFocus.hasFocus) {
      _settleNow();
    }
  }

  void _onTyped() {
    _settle?.cancel();
    _settle = Timer(kPlayTimePickerSettleDelay, _settleNow);
    setState(() {
      _exactUnix = null;
      _settled = false;
    });
    _syncInsert();
  }

  void _pickDay(CivilTime day) {
    _exactUnix = null;
    _day = day;
    _settleNow();
    _syncInsert();
  }

  void _pickChoice(QuickPlayTime choice) {
    _fill(choice.unixSeconds);
    _settleNow();
    _syncInsert();
  }

  String? _errorText(
    FluxerLocalizations l10n,
    PlayTimeLabels labels,
    PlayTimeStatus status,
  ) => switch (status) {
    PlayTimeStatus.ok || PlayTimeStatus.shifted => null,
    PlayTimeStatus.past => l10n.partyPlayTimeErrorPast,
    PlayTimeStatus.invalidTime => switch (_typed().problem) {
      // Nothing to complain about before the player typed anything.
      null || ClockTextProblem.empty => null,
      ClockTextProblem.invalid => l10n.partyPlayTimeErrorInvalid(
        labels.clockExample,
      ),
      ClockTextProblem.ambiguous => l10n.partyPlayTimeErrorAmbiguous,
    },
  };

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool use12Hour = ref.watch(use12HourTimeFormatProvider);
    final PlayTimeLabels labels = _labels(l10n, use12Hour: use12Hour);
    final DateTime now = _now();
    final PlayTimeCheck check = _check();
    final int? unix = _validUnix();
    final List<CivilTime> days = playDayOptions(now, _offsetAt);
    final String? error = _settled
        ? _errorText(l10n, labels, check.status)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s4,
      children: <Widget>[
        Wrap(
          spacing: context.layout.s2,
          runSpacing: context.layout.s2,
          children: <Widget>[
            for (final QuickPlayTime choice in quickPlayTimes(now, _offsetAt))
              _QuickChoiceButton(
                label: labels.quickChoice(choice),
                selected: choice.unixSeconds == unix,
                onPressed: () => _pickChoice(choice),
              ),
          ],
        ),
        FluxerSelect<CivilTime>(
          label: l10n.partyPlayTimeDayLabel,
          value: _day,
          stretch: true,
          items: <FluxerSelectItem<CivilTime>>[
            // Yesterday, when midnight passed with the window open.
            if (!days.contains(_day))
              FluxerSelectItem<CivilTime>(
                value: _day,
                label: labels.day(_day, now: now),
              ),
            for (final CivilTime day in days)
              FluxerSelectItem<CivilTime>(
                value: day,
                label: labels.day(day, now: now),
              ),
          ],
          onChanged: _pickDay,
        ),
        _KeepsHeight(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: context.layout.s4,
            children: <Widget>[
              FluxerInput(
                controller: _clockText,
                focusNode: _clockFocus,
                label: l10n.partyPlayTimeClockLabel,
                hint: l10n.partyPlayTimeClockHint(labels.clockExample),
                errorText: error,
                autofocus: true,
                // The digits-only keyboard of a phone may not have the
                // letters of am and pm.
                keyboardType: use12Hour
                    ? TextInputType.text
                    : TextInputType.datetime,
                textInputAction: TextInputAction.done,
                autocorrect: false,
                enableSuggestions: false,
                onChanged: (String _) => _onTyped(),
                onSubmitted: (String _) => _submit(),
              ),
              // An error takes the room of the preview, and otherwise the
              // room stays while there is no time to show.
              if (error == null)
                if (unix != null)
                  _preview(
                    context,
                    labels: labels,
                    unix: unix,
                    now: now,
                    shifted: check.status == PlayTimeStatus.shifted,
                  )
                else
                  Visibility(
                    visible: false,
                    maintainState: true,
                    maintainAnimation: true,
                    maintainSize: true,
                    child: _previewTexts(
                      context,
                      l10n: l10n,
                      when: labels.preview(_eveningOf(_day), now: now),
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }

  /// A likely time on [day]: its text is as high as the one to come.
  int _eveningOf(CivilTime day) =>
      resolveCivil(day.onDay(0, hour: 21, minute: 30), _offsetAt).unixSeconds;

  Widget _preview(
    BuildContext context, {
    required PlayTimeLabels labels,
    required int unix,
    required DateTime now,
    required bool shifted,
  }) {
    final FluxerLocalizations l10n = labels.l10n;
    final String when = labels.preview(unix, now: now);
    final String? note = shifted
        ? l10n.partyPlayTimeShifted(labels.clock(unix))
        : null;
    if (_settled && unix != _spokenUnix) {
      // Only a new time is announced, not "in 9 minutes" every refresh.
      _spokenUnix = unix;
      _spoken = <String>[
        ?note,
        when,
        l10n.partyPlayTimeEveryoneSees,
      ].join('\n');
    }
    // While typing goes on, "21" is not announced as 21:00: the region comes
    // when the time is settled.
    return Semantics(
      container: _settled,
      liveRegion: _settled,
      label: _settled ? _spoken : null,
      child: ExcludeSemantics(
        child: _previewTexts(context, l10n: l10n, when: when, note: note),
      ),
    );
  }

  Widget _previewTexts(
    BuildContext context, {
    required FluxerLocalizations l10n,
    required String when,
    String? note,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    spacing: context.layout.s1,
    children: <Widget>[
      if (note != null)
        Text(
          note,
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
      Text(
        when,
        style: context.textStyles.label.copyWith(
          color: context.colors.textPrimary,
        ),
      ),
      Text(
        l10n.partyPlayTimeEveryoneSees,
        style: context.textStyles.bodySmall.copyWith(
          color: context.colors.textSecondary,
        ),
      ),
    ],
  );
}

/// Never gets lower than it has been at the same width, so what is below it,
/// and the centred window around it, stay where they are while [child]
/// changes between an error and a result.
class _KeepsHeight extends SingleChildRenderObjectWidget {
  const _KeepsHeight({required Widget super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderKeepsHeight();
}

class _RenderKeepsHeight extends RenderProxyBox {
  double _width = 0;
  double _tallest = 0;

  double _heightFor(Size child) =>
      child.width == _width ? math.max(child.height, _tallest) : child.height;

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final Size inner = super.computeDryLayout(constraints);
    return constraints.constrain(Size(inner.width, _heightFor(inner)));
  }

  @override
  void performLayout() {
    super.performLayout();
    _tallest = _heightFor(size);
    _width = size.width;
    size = constraints.constrain(Size(_width, _tallest));
  }
}

class _QuickChoiceButton extends StatelessWidget {
  const _QuickChoiceButton({
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      selected: selected,
      child: selected
          ? FluxerButton.primary(
              label: label,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: onPressed,
            )
          : FluxerButton.secondary(
              label: label,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: onPressed,
            ),
    ),
  );
}

/// The channel whose composer should open the picker, set by a control that
/// cannot reach the composer itself.
class PlayTimePickerRequest extends Notifier<String?> {
  @override
  String? build() {
    ref.listen(
      chatViewModelProvider.select((ChatViewState chat) => chat.channelId),
      (String? _, String channelId) {
        if (state != channelId) {
          state = null;
        }
      },
    );
    return null;
  }

  // Asks for something; a setter would read as configuration.
  // ignore: use_setters_to_change_properties
  void request(String channelId) => state = channelId;

  /// Whether the picker was asked for in [channelId]. True only once per
  /// request.
  bool take(String channelId) {
    if (state != channelId) {
      return false;
    }
    state = null;
    return true;
  }
}

final NotifierProvider<PlayTimePickerRequest, String?>
playTimePickerRequestProvider =
    NotifierProvider<PlayTimePickerRequest, String?>(
      PlayTimePickerRequest.new,
      name: 'playTimePickerRequest',
    );

/// The clock button beside Photos and Files in the phone's attachment panel.
/// Icon only: a third label does not fit a narrow phone.
class PartyPlayTimeAttachButton extends ConsumerWidget {
  const PartyPlayTimeAttachButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String label = FluxerLocalizations.of(context).partyPlayTimeInsert;
    return FluxerTooltip(
      message: label,
      child: FluxerButton.ghost(
        icon: PhosphorIconsBold.clock,
        semanticLabel: label,
        size: FluxerButtonSize.small,
        isSquare: true,
        onPressed: () {
          final String channelId = ref.read(chatViewModelProvider).channelId;
          ref.read(attachmentPanelProvider.notifier).close();
          if (channelId.isNotEmpty) {
            ref.read(playTimePickerRequestProvider.notifier).request(channelId);
          }
        },
      ),
    );
  }
}
