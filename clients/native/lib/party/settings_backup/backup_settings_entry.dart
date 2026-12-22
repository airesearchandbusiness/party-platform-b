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
      await showPartyBackupPreview(
        context,
        session: session,
        onApply: () async =>
            notices.show(await controller.apply(), sectionVisible: mounted),
      );
      // However the dialog closed. Does nothing after a load.
      controller.cancelPreview(session);
      return;
    }
    notices.show(outcome, sectionVisible: mounted);
  }

  Future<void> _undo() async {
    final _Notices notices = _notices();
    final PartyBackupOutcome outcome = await notices.controller.undo();
    notices.show(outcome, sectionVisible: mounted);
  }

  @override
  Widget build(BuildContext context) {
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
    ) => FluxerButton.secondary(
      size: size,
      fitContent: true,
      label: label,
      isLoading: task == of,
      onPressed: busy ? null : () => unawaited(action()),
    );

    return Column(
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
              button(PartyBackupTask.undo, l10n.partySettingsBackupUndo, _undo),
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
            onPressed: () =>
                ref.read(partyBackupControllerProvider.notifier).stopWaiting(),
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
    );
  }
}
