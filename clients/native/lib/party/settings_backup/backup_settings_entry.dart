import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings_backup/backup_controller.dart';
import 'package:fluxer_app/party/settings_backup/backup_preview.dart';

/// How long the notice after a load stays up. An ordinary success notice is
/// gone in 3 seconds, too short to notice something is off and press Undo.
const Duration kPartyBackupUndoNoticeDuration = Duration(seconds: 8);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partySettingsBackupTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partySettingsBackupDescription;
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partySettingsBackupSearchKeywords;
String _saveTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partySettingsBackupSave;
String _loadTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partySettingsBackupLoad;

/// The "Back up and move" section of the Gaming settings page, on every
/// platform. It has no settings of its own.
const PartySettingsEntry kPartySettingsBackupEntry = PartySettingsEntry(
  id: 'party-settings-backup',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_keywords, _saveTerm, _loadTerm],
  settings: <PartySetting<Object?>>[],
  builder: partySettingsBackupRows,
);

/// The rows of [kPartySettingsBackupEntry].
List<Widget> partySettingsBackupRows(BuildContext context, WidgetRef ref) =>
    const <Widget>[PartySettingsBackupSection()];

/// The sentence for [problem].
String partyBackupProblemText(
  FluxerLocalizations l10n,
  String productName,
  PartyBackupProblem problem,
) => switch (problem) {
  PartyBackupProblem.saveFailed => l10n.partySettingsBackupSaveFailed,
  PartyBackupProblem.couldNotRead => l10n.partySettingsBackupCouldNotRead,
  PartyBackupProblem.notABackup => l10n.partySettingsBackupNotAFile(
    productName,
  ),
  PartyBackupProblem.tooLarge => l10n.partySettingsBackupTooLarge(productName),
  PartyBackupProblem.newerVersion => l10n.partySettingsBackupNewerVersion(
    productName,
  ),
  PartyBackupProblem.undoFailed => l10n.partySettingsBackupUndoFailed,
  PartyBackupProblem.notKept => l10n.partySettingsBackupNotKept(productName),
};

/// Shows outcomes as notices. Holds everything it needs, so the Undo action
/// works after the settings page is closed.
class _Notices {
  _Notices({
    required this.controller,
    required this.toasts,
    required this.l10n,
    required this.productName,
  });

  final PartyBackupController controller;
  final Toast toasts;
  final FluxerLocalizations l10n;
  final String productName;

  /// [sectionVisible] is whether the section can show a problem itself.
  void show(PartyBackupOutcome outcome, {required bool sectionVisible}) {
    switch (outcome) {
      case PartyBackupNothing() || PartyBackupOpened():
        break;
      case PartyBackupSaved():
        _success(l10n.partySettingsBackupSaved);
      case PartyBackupLoaded(count: 0):
        _info(l10n.partySettingsBackupPreviewMatches);
      case PartyBackupLoaded(:final int count, :final bool kept):
        toasts.show(
          FluxerToast(
            message: kept
                ? l10n.partySettingsBackupLoaded(count)
                : l10n.partySettingsBackupNotKept(productName),
            variant: kept
                ? FluxerToastVariant.success
                : FluxerToastVariant.warning,
            duration: kPartyBackupUndoNoticeDuration,
            action: FluxerToastAction(
              label: l10n.partySettingsBackupUndoAction,
              onPressed: () => unawaited(_undoFromNotice()),
            ),
          ),
        );
      case PartyBackupUndone(:final int count, kept: true):
        _success(l10n.partySettingsBackupUndone(count));
      case PartyBackupUndone(kept: false):
        _problem(PartyBackupProblem.notKept);
      case PartyBackupNothingToUndo():
        _info(l10n.partySettingsBackupNothingToUndo);
      case PartyBackupFailed(:final PartyBackupProblem? problem):
        if (problem != null && !sectionVisible) {
          _problem(problem);
        }
    }
  }

  Future<void> _undoFromNotice() async =>
      show(await controller.undo(), sectionVisible: false);

  void _success(String message) => toasts.show(
    FluxerToast(message: message, variant: FluxerToastVariant.success),
  );

  void _info(String message) => toasts.show(
    FluxerToast(message: message, duration: const Duration(seconds: 5)),
  );

  void _problem(PartyBackupProblem problem) => toasts.show(
    FluxerToast(
      message: partyBackupProblemText(l10n, productName, problem),
      variant: FluxerToastVariant.warning,
    ),
  );
}

/// Save, load and undo, with what is going on under the buttons.
class PartySettingsBackupSection extends ConsumerStatefulWidget {
  const PartySettingsBackupSection({super.key});

  @override
  ConsumerState<PartySettingsBackupSection> createState() =>
      _PartySettingsBackupSectionState();
}

class _PartySettingsBackupSectionState
    extends ConsumerState<PartySettingsBackupSection> {
  /// Around everything in the section; only tells whether the focus is in it.
  final FocusNode _section = FocusNode(
    debugLabel: 'PartySettingsBackup',
    canRequestFocus: false,
    skipTraversal: true,
  );

  /// Around each button. A disabled button cannot hold the focus, so its place
  /// does while the action runs: Tab goes on from there instead of from the
  /// top of the page, and pressing Enter twice does nothing more.
  final Map<PartyBackupTask, FocusNode> _places = <PartyBackupTask, FocusNode>{
    for (final PartyBackupTask task in PartyBackupTask.values)
      task: FocusNode(
        debugLabel: 'PartySettingsBackup ${task.name}',
        skipTraversal: true,
      ),
  };

  /// The button that gets the focus back once it can be pressed again. Null
  /// when the focus was not in the section, as after a click.
  PartyBackupTask? _returnTo;
  bool _previewOpen = false;
  ModalRoute<Object?>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
  }

  @override
  void dispose() {
    for (final FocusNode place in _places.values) {
      place.dispose();
    }
    _section.dispose();
    super.dispose();
  }

  void _start(PartyBackupTask task, Future<void> Function() action) {
    _returnTo = null;
    if (_section.hasFocus) {
      _returnTo = task;
      _places[task]!.requestFocus();
    }
    unawaited(action());
  }

  /// Gives the focus back to the button in [_returnTo], or to its place while
  /// that button is still disabled. [fromPreview] says the focus was in the
  /// preview, which may not have let go of it yet.
  void _returnFocus({bool fromPreview = false}) {
    if (_returnTo == null) {
      return;
    }
    // The buttons have to be enabled, and Undo gone, before one is chosen.
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        final PartyBackupTask? task = _returnTo;
        if (!mounted || task == null || _previewOpen) {
          return;
        }
        if (!(_route?.isCurrent ?? true)) {
          return;
        }
        final FocusNode? now = FocusManager.instance.primaryFocus;
        if (!fromPreview &&
            now != null &&
            now is! FocusScopeNode &&
            !_section.hasFocus) {
          // The player has moved on to another control.
          _returnTo = null;
          return;
        }
        final FocusNode place = _places[task]!;
        if (ref.read(partyBackupControllerProvider).busy) {
          place.requestFocus();
          return;
        }
        _returnTo = null;
        // Undo goes away once it is used.
        (_button(place) ?? _button(_places[PartyBackupTask.load]!))
            ?.requestFocus();
      })
      ..ensureVisualUpdate();
  }

  /// The button inside [place], which takes no focus node of its own.
  FocusNode? _button(FocusNode place) =>
      place.context == null ? null : place.traversalDescendants.firstOrNull;

  // Taken before the first await: the page may be closed by the time the
  // file window or the preview is done.
  _Notices _notices() => _Notices(
    controller: ref.read(partyBackupControllerProvider.notifier),
    toasts: ref.read(toastProvider.notifier),
    l10n: FluxerLocalizations.of(context),
    productName: ref.read(instanceRuntimeConfigProvider).productName,
  );

  Future<void> _save() async {
    final _Notices notices = _notices();
    final PartyBackupOutcome outcome = await notices.controller.export(
      dialogTitle: notices.l10n.partySettingsBackupSaveDialogTitle(
        notices.productName,
      ),
    );
    notices.show(outcome, sectionVisible: mounted);
  }

  Future<void> _load() async {
    final _Notices notices = _notices();
    final PartyBackupController controller = notices.controller;
    final PartyBackupOutcome outcome = await controller.openFile(
      dialogTitle: notices.l10n.partySettingsBackupOpenDialogTitle(
        notices.productName,
      ),
    );
    if (outcome case PartyBackupOpened(:final int session)) {
      if (!mounted) {
        controller.cancelPreview(session);
        return;
      }
      _previewOpen = true;
      await showPartyBackupPreview(
        context,
        session: session,
        onApply: () async =>
            notices.show(await controller.apply(), sectionVisible: mounted),
      );
      _previewOpen = false;
      // However the dialog closed. Does nothing after a load.
      controller.cancelPreview(session);
      _returnFocus(fromPreview: true);
      return;
    }
    notices.show(outcome, sectionVisible: mounted);
  }

  Future<void> _undo() async {
    final _Notices notices = _notices();
    final PartyBackupOutcome outcome = await notices.controller.undo();
    notices.show(outcome, sectionVisible: mounted);
    // With nothing left to undo, the section was never busy.
    _returnFocus();
  }

  void _stopWaiting(PartyBackupTask? task) {
    // Stop waiting goes away when pressed.
    if (_section.hasFocus) {
      _returnTo ??= task;
    }
    ref.read(partyBackupControllerProvider.notifier).stopWaiting();
  }

  @override
  Widget build(BuildContext context) {
    // However it ended: a file window that never answers has no result.
    ref.listen<bool>(
      partyBackupControllerProvider.select((PartyBackupState s) => s.busy),
      (_, bool busy) {
        if (!busy) {
          _returnFocus();
        }
      },
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final (
      :PartyBackupPhase phase,
      :PartyBackupTask? task,
      :PartyBackupProblem? problem,
    ) = ref.watch(
      partyBackupControllerProvider.select(
        (PartyBackupState s) =>
            (phase: s.phase, task: s.task, problem: s.problem),
      ),
    );
    final bool canUndo = ref.watch(partyBackupUndoCountProvider) > 0;
    final bool busy = phase != PartyBackupPhase.idle;
    final layout = context.layout;
    final TextStyle noteStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimaryMuted,
    );
    // A bigger target where it is pressed with a finger.
    final FluxerButtonSize size = isMobileLayout(context)
        ? FluxerButtonSize.regular
        : FluxerButtonSize.compact;

    Widget button(
      PartyBackupTask of,
      String label,
      Future<void> Function() action,
    ) => Focus(
      focusNode: _places[of],
      includeSemantics: false,
      child: FluxerButton.secondary(
        size: size,
        fitContent: true,
        label: label,
        isLoading: task == of,
        onPressed: busy ? null : () => _start(of, action),
      ),
    );

    return Focus(
      focusNode: _section,
      includeSemantics: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(l10n.partySettingsBackupContents(productName), style: noteStyle),
          SizedBox(height: layout.s3),
          Wrap(
            spacing: layout.s2,
            runSpacing: layout.s2,
            children: <Widget>[
              button(PartyBackupTask.save, l10n.partySettingsBackupSave, _save),
              button(PartyBackupTask.load, l10n.partySettingsBackupLoad, _load),
              if (canUndo || task == PartyBackupTask.undo)
                button(
                  PartyBackupTask.undo,
                  l10n.partySettingsBackupUndo,
                  _undo,
                ),
            ],
          ),
          if (phase == PartyBackupPhase.waitingForDialog) ...<Widget>[
            SizedBox(height: layout.s3),
            Text(l10n.partySettingsBackupWaitingHint, style: noteStyle),
            SizedBox(height: layout.s2),
            FluxerButton.secondary(
              size: size,
              fitContent: true,
              label: l10n.partySettingsBackupStopWaiting,
              onPressed: () => _stopWaiting(task),
            ),
          ],
          // Announced by screen readers when it appears or changes.
          Semantics(
            liveRegion: true,
            child: problem == null
                ? const SizedBox.shrink()
                : Padding(
                    padding: EdgeInsets.only(top: layout.s2),
                    child: Text(
                      partyBackupProblemText(l10n, productName, problem),
                      style: context.textStyles.bodySmall.copyWith(
                        color: context.colors.textDanger,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
