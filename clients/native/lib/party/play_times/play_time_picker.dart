import 'dart:async';
import 'dart:math' as math;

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
    _refresh = Timer.periodic(kPlayTimePickerRefresh, (Timer _) {
      setState(() {});
      _syncInsert();
    });
    _syncInsert();
  }

  @override
  void dispose() {
    _refresh.cancel();
    _clockText.dispose();
    _clockFocus.dispose();
    super.dispose();
  }

  DateTime _now() => ref.read(playTimeClockProvider)();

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
      clock: parseClockText(_clockText.text).clock,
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
      setState(() {});
      _syncInsert();
      // Enter takes the focus off the field; the player still has to fix it.
      _clockFocus.requestFocus();
      return;
    }
    Navigator.of(context).pop(unix);
  }

  void _edit(VoidCallback change) {
    setState(() {
      _exactUnix = null;
      change();
    });
    _syncInsert();
  }

  String? _errorText(
    FluxerLocalizations l10n,
    PlayTimeLabels labels,
    PlayTimeStatus status,
  ) => switch (status) {
    PlayTimeStatus.ok || PlayTimeStatus.shifted => null,
    PlayTimeStatus.past => l10n.partyPlayTimeErrorPast,
    PlayTimeStatus.invalidTime => switch (parseClockText(
      _clockText.text,
    ).problem) {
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
    final PlayTimeLabels labels = _labels(
      l10n,
      use12Hour: ref.watch(use12HourTimeFormatProvider),
    );
    final DateTime now = _now();
    final PlayTimeCheck check = _check();
    final int? unix = _validUnix();
    final List<CivilTime> days = playDayOptions(now, _offsetAt);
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
                onPressed: () {
                  setState(() => _fill(choice.unixSeconds));
                  _syncInsert();
                },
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
          onChanged: (CivilTime day) => _edit(() => _day = day),
        ),
        FluxerInput(
          controller: _clockText,
          focusNode: _clockFocus,
          label: l10n.partyPlayTimeClockLabel,
          hint: l10n.partyPlayTimeClockHint(labels.clockExample),
          errorText: _errorText(l10n, labels, check.status),
          autofocus: true,
          keyboardType: TextInputType.datetime,
          textInputAction: TextInputAction.done,
          autocorrect: false,
          enableSuggestions: false,
          onChanged: (String _) => _edit(() {}),
          onSubmitted: (String _) => _submit(),
        ),
        if (unix != null)
          _preview(
            context,
            labels: labels,
            unix: unix,
            now: now,
            shifted: check.status == PlayTimeStatus.shifted,
          ),
      ],
    );
  }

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
    if (unix != _spokenUnix) {
      // Only a new time is announced, not "in 9 minutes" every refresh.
      _spokenUnix = unix;
      _spoken = <String>[
        ?note,
        when,
        l10n.partyPlayTimeEveryoneSees,
      ].join('\n');
    }
    return Semantics(
      container: true,
      liveRegion: true,
      label: _spoken,
      child: ExcludeSemantics(
        child: Column(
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
        ),
      ),
    );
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
