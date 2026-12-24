import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_id.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show currentUserIdProvider;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_document.dart';
import 'package:fluxer_app/party/settings_backup/backup_file_io.dart';
import 'package:fluxer_app/party/settings_backup/backup_plan.dart';

/// The clock that dates a saved file.
final Provider<DateTime Function()> partyBackupClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) => clock.now,
      name: 'partyBackupClock',
    );

/// Whether [PartyBackupWrite]s that are live now have reached this device's
/// storage.
typedef PartyBackupPersistCheck =
    Future<bool> Function(List<PartyBackupWrite> writes);

/// Flushes the settings store and reads the rows back. The store itself only
/// logs a failed write.
final Provider<PartyBackupPersistCheck> partyBackupPersistCheckProvider =
    Provider<PartyBackupPersistCheck>((Ref ref) {
      return (List<PartyBackupWrite> writes) async {
        try {
          final LocalSettingsStore store = ref.read(localSettingsStoreProvider);
          await store.flush();
          if (!store.isPersistent) {
            return false;
          }
          final Map<LocalSettingId, String> rows = await ref
              .read(fluxerDatabaseProvider)
              .localSettingsDao
              .loadAll();
          return writes.every(
            (PartyBackupWrite write) =>
                // Changed again by the player meanwhile: not ours to judge.
                !partyBackupJsonEquals(
                  write.item.readRaw(ref.read),
                  write.json,
                ) ||
                write.item.storedRowMatches(
                  rows[(scope: kDeviceLocalSettingScope, key: write.item.name)],
                  write.json,
                ),
          );
        } on Object catch (error) {
          _logFailure('Checking the store', error);
          return false;
        }
      };
    }, name: 'partyBackupPersistCheck');

/// Logs what failed without the error's text: a file error prints the path,
/// and a format error quotes the file.
void _logFailure(String what, Object error) =>
    talker.warning('[SettingsBackup] $what failed (${error.runtimeType})');

enum PartyBackupPhase {
  idle,

  /// The system's file window is (or should be) open.
  waitingForDialog,

  /// Storing what was applied.
  working,
}

/// Which button started what is running.
enum PartyBackupTask { save, load, undo }

/// Something the section keeps showing until the next action.
enum PartyBackupProblem {
  saveFailed,
  couldNotRead,
  notABackup,
  tooLarge,
  newerVersion,
  undoFailed,

  /// Live, but not in this device's storage.
  notKept,
}

/// The file waiting for the player's yes.
@immutable
final class PartyBackupPreview {
  const PartyBackupPreview({
    required this.session,
    required this.document,
    required this.plan,
    required this.selected,
    this.applyFailed = false,
  });

  /// Numbers the previews, so a dialog can tell whether it is still current.
  final int session;
  final PartyBackupDocument document;

  /// The plan as shown; [PartyBackupController.apply] compares afresh.
  final PartyBackupPlan plan;

  /// Ids of the ticked groups.
  final Set<String> selected;

  /// The last attempt to apply failed and was taken back.
  final bool applyFailed;

  PartyBackupPreview _with({Set<String>? selected, bool applyFailed = false}) =>
      PartyBackupPreview(
        session: session,
        document: document,
        plan: plan,
        selected: selected ?? this.selected,
        applyFailed: applyFailed,
      );
}

@immutable
final class PartyBackupState {
  const PartyBackupState({
    this.phase = PartyBackupPhase.idle,
    this.task,
    this.preview,
    this.undo = const <PartyBackupApplied>[],
    this.problem,
  });

  final PartyBackupPhase phase;

  /// Set while [phase] is not idle.
  final PartyBackupTask? task;

  final PartyBackupPreview? preview;

  /// What the last load changed. In memory only: gone once used, replaced by
  /// the next load, or when Party closes.
  final List<PartyBackupApplied> undo;

  final PartyBackupProblem? problem;

  bool get busy => phase != PartyBackupPhase.idle;
}

/// What an action came to. The widgets turn these into text.
sealed class PartyBackupOutcome {
  const PartyBackupOutcome();
}

/// Nothing to say: cancelled by the player, pressed twice, or overtaken by
/// Stop waiting or an account switch.
final class PartyBackupNothing extends PartyBackupOutcome {
  const PartyBackupNothing();
}

final class PartyBackupSaved extends PartyBackupOutcome {
  const PartyBackupSaved();
}

/// A file was read; preview [session] is ready to show.
final class PartyBackupOpened extends PartyBackupOutcome {
  const PartyBackupOpened(this.session);

  final int session;
}

/// [count] settings changed. [kept] is false when they are live but did not
/// reach storage.
final class PartyBackupLoaded extends PartyBackupOutcome {
  const PartyBackupLoaded(this.count, {required this.kept});

  final int count;
  final bool kept;
}

final class PartyBackupUndone extends PartyBackupOutcome {
  const PartyBackupUndone(this.count, {required this.kept});

  final int count;
  final bool kept;
}

/// Every setting of the last load has changed since, or was put back.
final class PartyBackupNothingToUndo extends PartyBackupOutcome {
  const PartyBackupNothingToUndo();
}

/// Failed, and nothing changed. [problem] is also in
/// [PartyBackupState.problem]; null when applying a preview failed, which
/// [PartyBackupPreview.applyFailed] shows.
final class PartyBackupFailed extends PartyBackupOutcome {
  const PartyBackupFailed([this.problem]);

  final PartyBackupProblem? problem;
}

final NotifierProvider<PartyBackupController, PartyBackupState>
partyBackupControllerProvider =
    NotifierProvider<PartyBackupController, PartyBackupState>(
      PartyBackupController.new,
      name: 'partyBackupController',
    );

/// How many settings "Undo last load" would put back now. Follows the
/// settings themselves.
final Provider<int> partyBackupUndoCountProvider = Provider<int>((Ref ref) {
  final List<PartyBackupApplied> undo = ref.watch(
    partyBackupControllerProvider.select((PartyBackupState s) => s.undo),
  );
  return undoWrites(
    applied: undo,
    currentJson: (PartyBackupItem item) => item.readRaw(ref.watch),
  ).length;
}, name: 'partyBackupUndoCount');

/// Saves settings to a file, reads one back, applies it and takes that back.
///
/// Not autoDispose: the undo and a running file window outlive the settings
/// page.
class PartyBackupController extends Notifier<PartyBackupState> {
  /// Raised whenever what is running stops mattering.
  int _token = 0;
  int _session = 0;

  @override
  PartyBackupState build() {
    ref.listen<String?>(currentUserIdProvider, (String? previous, String? id) {
      if (previous == id) {
        return;
      }
      // The file and its preview belong to whoever opened them. The undo
      // stays: these settings belong to the device.
      _token++;
      state = PartyBackupState(undo: state.undo, problem: state.problem);
    });
    return const PartyBackupState();
  }

  bool _current(int token) => ref.mounted && token == _token;

  Object? _currentJson(PartyBackupItem item) => item.readRaw(ref.read);

  /// Starts [task] and returns its token, or null while another one runs.
  int? _begin(PartyBackupTask task, PartyBackupPhase phase) {
    if (!ref.mounted || state.busy) {
      return null;
    }
    state = PartyBackupState(phase: phase, task: task, undo: state.undo);
    return ++_token;
  }

  void _end({PartyBackupProblem? problem, PartyBackupPreview? preview}) {
    state = PartyBackupState(
      undo: state.undo,
      problem: problem,
      preview: preview,
    );
  }

  /// Saves every setting shown on this device to a file the player names.
  Future<PartyBackupOutcome> export({required String dialogTitle}) async {
    final int? token = _begin(
      PartyBackupTask.save,
      PartyBackupPhase.waitingForDialog,
    );
    if (token == null) {
      return const PartyBackupNothing();
    }
    bool saved = false;
    PartyBackupProblem? problem;
    try {
      final DateTime now = ref.read(partyBackupClockProvider)();
      final Uint8List bytes = encodePartyBackup(
        groups: ref.read(partyBackupGroupsProvider)(),
        currentJson: _currentJson,
        now: now,
      );
      saved = await ref
          .read(partyBackupFileIoProvider)
          .save(partyBackupFileName(now), bytes, dialogTitle);
    } on Object catch (error) {
      _logFailure('Saving', error);
      problem = PartyBackupProblem.saveFailed;
    }
    if (!_current(token)) {
      return const PartyBackupNothing();
    }
    _end(problem: problem);
    if (problem != null) {
      return PartyBackupFailed(problem);
    }
    return saved ? const PartyBackupSaved() : const PartyBackupNothing();
  }

  /// Reads a file the player picks and prepares its preview. Changes no
  /// setting.
  Future<PartyBackupOutcome> openFile({required String dialogTitle}) async {
    final int? token = _begin(
      PartyBackupTask.load,
      PartyBackupPhase.waitingForDialog,
    );
    if (token == null) {
      return const PartyBackupNothing();
    }
    PartyBackupPick? pick;
    try {
      pick = await ref.read(partyBackupFileIoProvider).open(dialogTitle);
    } on Object catch (error) {
      _logFailure('Opening', error);
    }
    if (!_current(token)) {
      return const PartyBackupNothing();
    }
    switch (pick) {
      case null:
        return _reject(PartyBackupProblem.couldNotRead);
      case PartyBackupPickCancelled():
        _end();
        return const PartyBackupNothing();
      case PartyBackupPickTooLarge():
        return _reject(PartyBackupProblem.tooLarge);
      case PartyBackupPickBytes(:final Uint8List bytes):
        return switch (parsePartyBackup(bytes)) {
          PartyBackupTooLarge() => _reject(PartyBackupProblem.tooLarge),
          PartyBackupNotABackup() => _reject(PartyBackupProblem.notABackup),
          PartyBackupNewerVersion() => _reject(PartyBackupProblem.newerVersion),
          PartyBackupParsed(:final PartyBackupDocument document) => _preview(
            document,
          ),
        };
    }
  }

  PartyBackupOutcome _reject(PartyBackupProblem problem) {
    _end(problem: problem);
    return PartyBackupFailed(problem);
  }

  PartyBackupOutcome _preview(PartyBackupDocument document) {
    final PartyBackupPlan plan = _plan(document);
    final int session = ++_session;
    _end(
      preview: PartyBackupPreview(
        session: session,
        document: document,
        plan: plan,
        selected: plan.initiallySelected,
      ),
    );
    return PartyBackupOpened(session);
  }

  PartyBackupPlan _plan(PartyBackupDocument document) => buildImportPlan(
    groups: ref.read(partyBackupGroupsProvider)(),
    document: document,
    currentJson: _currentJson,
  );

  /// Gives up on a file window that never answered. A late answer is ignored.
  void stopWaiting() {
    if (ref.mounted && state.phase == PartyBackupPhase.waitingForDialog) {
      _token++;
      _end();
    }
  }

  void toggleGroup(String id) => _select(
    (PartyBackupPreview preview) => preview.selected.contains(id)
        ? preview.selected.difference(<String>{id})
        : <String>{...preview.selected, id},
  );

  void selectAll() => _select(
    (PartyBackupPreview preview) => <String>{
      for (final PartyBackupPlanGroup group in preview.plan.groups) group.id,
    },
  );

  void selectNone() => _select((_) => const <String>{});

  void _select(Set<String> Function(PartyBackupPreview preview) selected) {
    if (state.preview case final PartyBackupPreview preview when !state.busy) {
      _end(preview: preview._with(selected: selected(preview)));
    }
  }

  /// Drops preview [session]. Does nothing when another one replaced it.
  void cancelPreview(int session) {
    if (ref.mounted && !state.busy && state.preview?.session == session) {
      _end();
    }
  }

  /// Applies the ticked groups of the preview, all or nothing.
  Future<PartyBackupOutcome> apply() async {
    final PartyBackupPreview? preview = ref.mounted ? state.preview : null;
    if (preview == null || state.busy || preview.selected.isEmpty) {
      return const PartyBackupNothing();
    }
    // Compared again: a setting may have changed while the preview was open.
    // Only what the player saw in a ticked group is written.
    final Set<String> shown = <String>{
      for (final PartyBackupPlanGroup group in preview.plan.groups)
        if (preview.selected.contains(group.id))
          for (final PartyBackupChange change in group.changes)
            change.item.name,
    };
    final List<PartyBackupApplied>? applied = _writeAll(<PartyBackupWrite>[
      for (final PartyBackupPlanGroup group in _plan(preview.document).groups)
        for (final PartyBackupChange change in group.changes)
          if (shown.contains(change.item.name))
            (item: change.item, json: change.next),
    ]);
    if (applied == null) {
      _end(preview: preview._with(applyFailed: true));
      return const PartyBackupFailed();
    }
    final int token = ++_token;
    state = PartyBackupState(
      phase: PartyBackupPhase.working,
      task: PartyBackupTask.load,
      // Everything ticked was already in place: the earlier undo still holds.
      undo: applied.isEmpty ? state.undo : applied,
    );
    final bool kept = await _isKept(applied);
    if (!_current(token)) {
      return const PartyBackupNothing();
    }
    _end(problem: kept ? null : PartyBackupProblem.notKept);
    return PartyBackupLoaded(applied.length, kept: kept);
  }

  /// Puts back what the last load changed, except what the player has
  /// changed since.
  Future<PartyBackupOutcome> undo() async {
    if (!ref.mounted || state.busy) {
      return const PartyBackupNothing();
    }
    final List<PartyBackupWrite> writes = undoWrites(
      applied: state.undo,
      currentJson: _currentJson,
    );
    if (writes.isEmpty) {
      state = const PartyBackupState();
      return const PartyBackupNothingToUndo();
    }
    final List<PartyBackupApplied>? restored = _writeAll(writes);
    if (restored == null) {
      return _reject(PartyBackupProblem.undoFailed);
    }
    final int token = ++_token;
    state = const PartyBackupState(
      phase: PartyBackupPhase.working,
      task: PartyBackupTask.undo,
    );
    final bool kept = await _isKept(restored);
    if (!_current(token)) {
      return const PartyBackupNothing();
    }
    _end(problem: kept ? null : PartyBackupProblem.notKept);
    return PartyBackupUndone(restored.length, kept: kept);
  }

  /// Makes every one of [writes] live, or none of them (null).
  ///
  /// No await in here: listeners never see half a load across frames, and
  /// the store puts all rows into one batch.
  List<PartyBackupApplied>? _writeAll(List<PartyBackupWrite> writes) {
    final List<PartyBackupApplied> done = <PartyBackupApplied>[];
    try {
      for (final PartyBackupWrite write in applyOrder(writes)) {
        // Listed before the write: a setting changes its live value first and
        // may throw after that, so the one that threw is restored too.
        done.add((
          item: write.item,
          before: _currentJson(write.item),
          after: write.json,
        ));
        write.item.write(ref.read, write.json);
        // Read back: a setting may hold more than a file does.
        done.last = (
          item: write.item,
          before: done.last.before,
          after: _currentJson(write.item),
        );
      }
      return done;
    } on Object catch (error) {
      _logFailure('Applying', error);
      for (final PartyBackupWrite write in applyOrder(<PartyBackupWrite>[
        for (final PartyBackupApplied change in done)
          (item: change.item, json: change.before),
      ])) {
        try {
          write.item.write(ref.read, write.json);
        } on Object catch (error) {
          _logFailure('Restoring', error);
        }
      }
      return null;
    }
  }

  Future<bool> _isKept(List<PartyBackupApplied> changes) async {
    if (changes.isEmpty) {
      return true;
    }
    try {
      return await ref.read(partyBackupPersistCheckProvider)(<PartyBackupWrite>[
        for (final PartyBackupApplied change in changes)
          (item: change.item, json: change.after),
      ]);
    } on Object catch (error) {
      _logFailure('Checking the store', error);
      return false;
    }
  }
}
