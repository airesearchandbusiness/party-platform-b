import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_setting_id.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/cues/self_cue_settings.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_controller.dart';
import 'package:fluxer_app/party/settings_backup/backup_file_io.dart';
import 'package:fluxer_app/party/settings_backup/backup_plan.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';

import '../../helpers/open_test_database.dart';
import 'support/backup_test_support.dart';

Future<PartyBackupOutcome> _open(
  ProviderContainer device,
  FakeBackupFileIo io,
  Map<String, Object?> settings,
) {
  io.openReturns(backupFile(settings));
  return controllerOf(device).openFile(dialogTitle: 'Open');
}

Future<Map<String, String>> _deviceRows(FluxerDatabase db) async =>
    <String, String>{
      for (final MapEntry<LocalSettingId, String> row
          in (await db.localSettingsDao.loadAll()).entries)
        if (row.key.scope == kDeviceLocalSettingScope &&
            row.key.key.startsWith('party_'))
          row.key.key: row.value,
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeBackupFileIo io;

  // Some tests are about two PCs, each with a store of its own.
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);

  setUp(() {
    useBackupPlatform(TargetPlatform.windows);
    io = FakeBackupFileIo();
  });

  test('a file saved on one PC makes a second one the same', () async {
    final ProviderContainer first = await startBackupDevice(io: io);
    setValue(first, kPartyContrastLevel, PartyContrastLevel.high);
    setValue(first, kPartyLegibleNameColours, false);
    setValue(first, kHighlightWords, <String>['Tank', 'raid lead']);
    setValue(first, kNowPlayingRenames, <String>['cs2.exe=Counter-Strike']);
    setValue(first, kGameModeManual, true);
    expect(
      await controllerOf(first).export(dialogTitle: 'Save'),
      isA<PartyBackupSaved>(),
    );
    expect(io.savedName, 'party-settings-2026-12-22.json');

    // The second PC, already in use, with the real check against its store.
    final FluxerDatabase db = openTestDatabase();
    final ProviderContainer second = await startBackupDevice(
      io: io,
      database: db,
    );
    setValue(second, kPartySofterText, true);
    setValue(second, kHighlightWords, <String>['old']);
    second
        .read(pauseAnimationsWhenUnfocusedProvider.notifier)
        .set(enabled: false);
    final List<PartyContrastLevel> heard = <PartyContrastLevel>[];
    second.listen(
      partySettingProvider(kPartyContrastLevel),
      (_, PartyContrastLevel next) => heard.add(next),
    );

    io.openReturns(io.savedBytes!);
    final PartyBackupController controller = controllerOf(second);
    expect(
      await controller.openFile(dialogTitle: 'Open'),
      isA<PartyBackupOpened>(),
    );
    // Looking changes nothing.
    expect(valueOf(second, kPartyContrastLevel), PartyContrastLevel.standard);
    controller.selectAll();
    expect(
      await controller.apply(),
      isA<PartyBackupLoaded>()
          .having((PartyBackupLoaded o) => o.count, 'count', 6)
          .having((PartyBackupLoaded o) => o.kept, 'kept', isTrue),
    );

    expect(heard, <PartyContrastLevel>[PartyContrastLevel.high]);
    for (final PartySetting<Object?> setting in allPartyGamingSettings) {
      if (isPartyBackupPortable(setting)) {
        expect(
          valueOf(second, setting),
          valueOf(first, setting),
          reason: setting.name,
        );
      }
    }
    expect(second.read(pauseAnimationsWhenUnfocusedProvider), isTrue);
    expect(valueOf(second, kGameModeManual), isFalse);

    // A default leaves no row, so a later default still arrives; the pause
    // flag has no reset and keeps one.
    expect(await _deviceRows(db), <String, String>{
      'party_contrast_level': '"high"',
      'party_legible_name_colours': 'false',
      'party_highlight_words': '["Tank","raid lead"]',
      'party_now_playing_renames': '["cs2.exe=Counter-Strike"]',
      'party_pause_animations_when_unfocused': 'true',
    });
  });

  test('a file from a Mac has no full-screen switch', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    final ProviderContainer mac = await startBackupDevice(io: io);
    await controllerOf(mac).export(dialogTitle: '');
    expect(
      parsedOf(io.savedBytes!).settings.keys,
      isNot(contains('party_game_mode_auto_fullscreen')),
    );
  });

  test('a hand-made file cannot reach excluded or account settings', () async {
    final FluxerDatabase db = openTestDatabase();
    final ProviderContainer device = await startBackupDevice(
      io: io,
      database: db,
    );
    final Map<String, String> before = await _deviceRows(db);
    await _open(device, io, <String, Object?>{
      for (final String name in kPartyBackupExclusions.keys)
        name.endsWith('.') ? '${name}device' : name: true,
      'account:user-a': true,
      'keybind_preferences_v1': '{}',
    });
    final PartyBackupPlan plan = stateOf(device).preview!.plan;
    expect(plan.groups, isEmpty);
    expect(plan.notUsedHere, kPartyBackupExclusions.length + 2);
    controllerOf(device).selectAll();
    expect(await controllerOf(device).apply(), isA<PartyBackupNothing>());
    expect(valueOf(device, kGameModeManual), isFalse);
    expect(await _deviceRows(db), before);
  });

  test('applies only the ticked sections', () async {
    final ProviderContainer device = await startBackupDevice(
      io: io,
      persistCheck: alwaysKept,
    );
    final PartyBackupController controller = controllerOf(device);
    await _open(device, io, <String, Object?>{
      'party_softer_text': true,
      'party_self_cue_volume': 50,
      'party_rejoin_voice_on_launch': true,
    });
    Set<String> ticked() => stateOf(device).preview!.selected;
    expect(ticked(), <String>{'party-readability', 'party-own-cues'});
    controller
      ..selectNone()
      ..toggleGroup('party-own-cues');
    expect(ticked(), <String>{'party-own-cues'});
    controller.toggleGroup('party-own-cues');
    expect(ticked(), isEmpty);
    expect(await controller.apply(), isA<PartyBackupNothing>());
    expect(stateOf(device).preview, isNotNull);

    controller.toggleGroup('party-readability');
    await controller.apply();
    expect(stateOf(device).preview, isNull);
    expect(valueOf(device, kPartySofterText), isTrue);
    expect(valueOf(device, kPartySelfCueVolume), 100);
  });

  test('compares again when applying', () async {
    final ProviderContainer device = await startBackupDevice(
      io: io,
      persistCheck: alwaysKept,
    );
    await _open(device, io, <String, Object?>{
      'party_softer_text': true,
      // The same as now, so not in the preview.
      'party_shape_cues': true,
    });
    // Changed while the preview is open, in both directions.
    setValue(device, kPartySofterText, true);
    setValue(device, kPartyShapeCues, false);
    expect(
      await controllerOf(device).apply(),
      isA<PartyBackupLoaded>().having(
        (PartyBackupLoaded o) => o.count,
        'count',
        0,
      ),
    );
    // Never shown to the player, so not written.
    expect(valueOf(device, kPartyShapeCues), isFalse);
  });

  group('a write that throws half way', () {
    late FakeBackupItem first;
    late FakeBackupItem bad;
    late FakeBackupItem last;
    late ProviderContainer device;

    setUp(() async {
      first = FakeBackupItem('party_a');
      bad = FakeBackupItem('party_b');
      last = FakeBackupItem('party_c');
      device = await startBackupDevice(
        io: io,
        persistCheck: alwaysKept,
        groups: () => <PartyBackupGroup>[
          backupGroup('g', <PartyBackupItem>[first, bad, last]),
        ],
      );
    });

    test('puts everything back, also the one that threw', () async {
      // An earlier load that can be undone.
      await _open(device, io, <String, Object?>{'party_a': true});
      await controllerOf(device).apply();
      first.writes.clear();

      bad.throwOnTrue = true;
      await _open(device, io, <String, Object?>{
        'party_a': false,
        'party_b': true,
        'party_c': true,
      });
      expect(await controllerOf(device).apply(), isA<PartyBackupFailed>());
      expect(first.value, isTrue);
      expect(first.writes, <bool>[false, true]);
      expect(bad.value, isFalse);
      expect(bad.writes, <bool>[true, false]);
      expect(last.writes, isEmpty);

      final PartyBackupState state = stateOf(device);
      expect(state.busy, isFalse);
      expect(state.preview!.applyFailed, isTrue);
      expect(state.undo.single.item, same(first));

      // Trying again works once the cause is gone.
      bad.throwOnTrue = false;
      expect(await controllerOf(device).apply(), isA<PartyBackupLoaded>());
      expect(
        <bool>[first.value, bad.value, last.value],
        <bool>[false, true, true],
      );
    });

    test('while undoing keeps the loaded values and the undo', () async {
      bad.value = true;
      await _open(device, io, <String, Object?>{
        'party_a': true,
        'party_b': false,
      });
      await controllerOf(device).apply();
      bad.throwOnTrue = true;
      expect(await controllerOf(device).undo(), isA<PartyBackupFailed>());
      expect(stateOf(device).problem, PartyBackupProblem.undoFailed);
      expect((first.value, bad.value), (true, false));
      bad.throwOnTrue = false;
      expect(await controllerOf(device).undo(), isA<PartyBackupUndone>());
      expect((first.value, bad.value), (false, true));
    });
  });

  group('storage', () {
    test('that fails is reported, and the undo stays', () async {
      final ProviderContainer device = await startBackupDevice(
        io: io,
        persistCheck: (_) async => false,
      );
      await _open(device, io, <String, Object?>{'party_softer_text': true});
      expect(
        await controllerOf(device).apply(),
        isA<PartyBackupLoaded>().having(
          (PartyBackupLoaded o) => o.kept,
          'kept',
          isFalse,
        ),
      );
      expect(valueOf(device, kPartySofterText), isTrue);
      expect(stateOf(device).problem, PartyBackupProblem.notKept);
      expect(device.read(partyBackupUndoCountProvider), 1);
      expect(
        await controllerOf(device).undo(),
        isA<PartyBackupUndone>().having(
          (PartyBackupUndone o) => o.kept,
          'kept',
          isFalse,
        ),
      );
      expect(valueOf(device, kPartySofterText), isFalse);
    });

    test('that was never loaded counts as failed', () async {
      final ProviderContainer device = ProviderContainer(
        overrides: backupOverrides(io: io),
      );
      addTearDown(device.dispose);
      expect(
        await device.read(partyBackupPersistCheckProvider)(
          const <PartyBackupWrite>[],
        ),
        isFalse,
      );
    });

    test('is read back: a row that is not there counts as failed', () async {
      final ProviderContainer device = await startBackupDevice(io: io);
      final PartyBackupPersistCheck check = device.read(
        partyBackupPersistCheckProvider,
      );
      const FakeStoredItem lost = FakeStoredItem(matches: false);
      const FakeStoredItem kept = FakeStoredItem(matches: true);
      expect(await check(<PartyBackupWrite>[(item: kept, json: 1)]), isTrue);
      expect(
        await check(<PartyBackupWrite>[
          (item: kept, json: 1),
          (item: lost, json: 1),
        ]),
        isFalse,
      );
      // Live value is 1, so 2 has been changed again since.
      expect(await check(<PartyBackupWrite>[(item: lost, json: 2)]), isTrue);
    });
  });

  group('file windows', () {
    late ProviderContainer device;
    late PartyBackupController controller;

    setUp(() async {
      device = await startBackupDevice(io: io, persistCheck: alwaysKept);
      controller = controllerOf(device);
    });

    test('closing one says nothing', () async {
      io.onSave = () async => false;
      expect(
        await controller.export(dialogTitle: ''),
        isA<PartyBackupNothing>(),
      );
      expect(
        await controller.openFile(dialogTitle: ''),
        isA<PartyBackupNothing>(),
      );
      expect(stateOf(device).busy, isFalse);
      expect(stateOf(device).problem, isNull);
    });

    test('each failure has its own message, cleared by the next try', () async {
      io.onSave = () async =>
          throw const FileSystemException('denied', r'C:\Users\me\x.json');
      expect(
        await controller.export(dialogTitle: ''),
        isA<PartyBackupFailed>(),
      );
      expect(stateOf(device).problem, PartyBackupProblem.saveFailed);

      Future<PartyBackupProblem?> open(
        Future<PartyBackupPick> Function() onOpen,
      ) async {
        io.onOpen = onOpen;
        await controller.openFile(dialogTitle: '');
        expect(stateOf(device).busy, isFalse);
        expect(stateOf(device).preview, isNull);
        return stateOf(device).problem;
      }

      expect(
        await open(() async => throw StateError('gone')),
        PartyBackupProblem.couldNotRead,
      );
      expect(
        await open(() async => const PartyBackupPickTooLarge()),
        PartyBackupProblem.tooLarge,
      );
      expect(
        await open(() async => PartyBackupPickBytes(Uint8List(300 * 1024))),
        PartyBackupProblem.tooLarge,
      );
      expect(
        await open(() async => PartyBackupPickBytes(Uint8List(3))),
        PartyBackupProblem.notABackup,
      );
      expect(
        await open(
          () async => PartyBackupPickBytes(
            Uint8List.fromList(
              '{"format":"party-settings","version":2}'.codeUnits,
            ),
          ),
        ),
        PartyBackupProblem.newerVersion,
      );
      expect(await open(() async => const PartyBackupPickCancelled()), isNull);
    });

    test('a second press while one is open does nothing', () async {
      final Completer<PartyBackupPick> window = Completer<PartyBackupPick>();
      io.onOpen = () => window.future;
      final Future<PartyBackupOutcome> first = controller.openFile(
        dialogTitle: '',
      );
      expect(stateOf(device).phase, PartyBackupPhase.waitingForDialog);
      expect(stateOf(device).task, PartyBackupTask.load);
      expect(
        await controller.openFile(dialogTitle: ''),
        isA<PartyBackupNothing>(),
      );
      expect(
        await controller.export(dialogTitle: ''),
        isA<PartyBackupNothing>(),
      );
      expect(await controller.undo(), isA<PartyBackupNothing>());
      expect((io.openCalls, io.saveCalls), (1, 0));
      window.complete(const PartyBackupPickCancelled());
      await first;
      expect(stateOf(device).busy, isFalse);
    });

    test('one that never answers can be given up on', () async {
      final Completer<PartyBackupPick> stuck = Completer<PartyBackupPick>();
      io.onOpen = () => stuck.future;
      final Future<PartyBackupOutcome> first = controller.openFile(
        dialogTitle: '',
      );
      controller.stopWaiting();
      expect(stateOf(device).busy, isFalse);

      await _open(device, io, <String, Object?>{'party_softer_text': true});
      final int session = stateOf(device).preview!.session;

      // The late answer changes nothing.
      stuck.complete(
        PartyBackupPickBytes(
          backupFile(<String, Object?>{'party_shape_cues': false}),
        ),
      );
      expect(await first, isA<PartyBackupNothing>());
      expect(stateOf(device).preview!.session, session);
      expect(
        stateOf(device).preview!.plan.groups.single.changes.single.item.name,
        'party_softer_text',
      );
    });

    test('a save answered after Stop waiting says nothing', () async {
      final Completer<bool> stuck = Completer<bool>();
      io.onSave = () => stuck.future;
      final Future<PartyBackupOutcome> save = controller.export(
        dialogTitle: '',
      );
      controller.stopWaiting();
      stuck.complete(true);
      expect(await save, isA<PartyBackupNothing>());
    });

    test('an answer after Party has closed does not throw', () async {
      final Completer<PartyBackupPick> window = Completer<PartyBackupPick>();
      io.onOpen = () => window.future;
      final Future<PartyBackupOutcome> open = controller.openFile(
        dialogTitle: '',
      );
      device.dispose();
      window.complete(PartyBackupPickBytes(backupFile(<String, Object?>{})));
      expect(await open, isA<PartyBackupNothing>());
      controller
        ..stopWaiting()
        ..cancelPreview(1);
    });
  });

  group('switching account', () {
    late ProviderContainer device;

    setUp(() async {
      device = await startBackupDevice(io: io, persistCheck: alwaysKept)
        ..listen(partyBackupControllerProvider, (_, _) {});
    });

    Future<void> switchTo(String? id) async {
      switchAccount(device, id);
      await device.pump();
    }

    test('drops an open preview and keeps the undo', () async {
      await _open(device, io, <String, Object?>{'party_softer_text': true});
      await controllerOf(device).apply();
      await _open(device, io, <String, Object?>{'party_shape_cues': false});
      await switchTo('user-b');
      expect(stateOf(device).preview, isNull);
      expect(await controllerOf(device).apply(), isA<PartyBackupNothing>());
      expect(valueOf(device, kPartyShapeCues), isTrue);

      await switchTo(null);
      expect(await controllerOf(device).undo(), isA<PartyBackupUndone>());
      expect(valueOf(device, kPartySofterText), isFalse);
    });

    test('ignores a file picked before it', () async {
      final Completer<PartyBackupPick> window = Completer<PartyBackupPick>();
      io.onOpen = () => window.future;
      final Future<PartyBackupOutcome> open = controllerOf(
        device,
      ).openFile(dialogTitle: '');
      await switchTo('user-b');
      expect(stateOf(device).busy, isFalse);
      window.complete(
        PartyBackupPickBytes(
          backupFile(<String, Object?>{'party_softer_text': true}),
        ),
      );
      expect(await open, isA<PartyBackupNothing>());
      expect(stateOf(device).preview, isNull);
    });
  });

  group('undo', () {
    late ProviderContainer device;
    late PartyBackupController controller;

    setUp(() async {
      device = await startBackupDevice(io: io, persistCheck: alwaysKept);
      controller = controllerOf(device);
      setValue(device, kHighlightWords, <String>['z', 'old']);
      await _open(device, io, <String, Object?>{
        'party_softer_text': true,
        'party_highlight_words': <String>['new'],
      });
      await controller.apply();
    });

    int left() => device.read(partyBackupUndoCountProvider);

    test('puts back the raw old values, once', () async {
      expect(left(), 2);
      expect(
        await controller.undo(),
        isA<PartyBackupUndone>().having(
          (PartyBackupUndone o) => o.count,
          'count',
          2,
        ),
      );
      expect(valueOf(device, kPartySofterText), isFalse);
      expect(valueOf(device, kHighlightWords), <String>['z', 'old']);
      expect(left(), 0);
      expect(await controller.undo(), isA<PartyBackupNothingToUndo>());
    });

    test('keeps what the player changed since', () async {
      setValue(device, kHighlightWords, <String>['mine']);
      expect(left(), 1);
      await controller.undo();
      expect(valueOf(device, kHighlightWords), <String>['mine']);
      expect(valueOf(device, kPartySofterText), isFalse);
    });

    test('has nothing left after a reset to defaults', () async {
      resetPartySettings(device.read, allPartyGamingSettings);
      expect(left(), 0);
      expect(await controller.undo(), isA<PartyBackupNothingToUndo>());
      expect(valueOf(device, kHighlightWords), isEmpty);
    });

    test('belongs to the last load that changed something', () async {
      await _open(device, io, <String, Object?>{'party_softer_text': true});
      expect(stateOf(device).preview!.plan.groups, isEmpty);
      controller.cancelPreview(stateOf(device).preview!.session);
      expect(left(), 2);
      await _open(device, io, <String, Object?>{'party_shape_cues': false});
      await controller.apply();
      expect(left(), 1);
      await controller.undo();
      expect(valueOf(device, kPartySofterText), isTrue);
    });
  });

  test('an old dialog cannot drop a newer preview', () async {
    final ProviderContainer device = await startBackupDevice(io: io);
    await _open(device, io, <String, Object?>{'party_softer_text': true});
    final int old = stateOf(device).preview!.session;
    await _open(device, io, <String, Object?>{'party_softer_text': true});
    controllerOf(device).cancelPreview(old);
    expect(stateOf(device).preview, isNotNull);
    controllerOf(device).cancelPreview(old + 1);
    expect(stateOf(device).preview, isNull);
  });
}

/// An item whose live value is 1 and whose stored row is as told.
class FakeStoredItem implements PartyBackupItem {
  const FakeStoredItem({required this.matches});

  final bool matches;

  @override
  String get name => 'party_fake';

  @override
  Object? get defaultJson => 0;

  @override
  Object? readRaw(PartyBackupRead read) => 1;

  @override
  PartyBackupValue? validate(Object? json) => PartyBackupValue(json);

  @override
  void write(PartyBackupRead read, Object? json) {}

  @override
  bool storedRowMatches(String? rawRow, Object? json) => matches;
}
