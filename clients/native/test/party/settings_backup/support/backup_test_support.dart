import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show CurrentUserId, currentUserIdProvider;
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_controller.dart';
import 'package:fluxer_app/party/settings_backup/backup_document.dart';
import 'package:fluxer_app/party/settings_backup/backup_file_io.dart';
import 'package:fluxer_app/party/settings_backup/backup_plan.dart';
import 'package:riverpod/src/framework.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/open_test_database.dart';

final DateTime kBackupTestNow = DateTime(2026, 12, 22, 21, 30);

/// Runs the rest of the test as [platform].
void useBackupPlatform(TargetPlatform platform) {
  debugDefaultTargetPlatformOverride = platform;
  debugPartySettingsPlatformOverride = switch (platform) {
    TargetPlatform.android ||
    TargetPlatform.iOS => PartySettingsPlatform.mobile,
    _ => PartySettingsPlatform.desktop,
  };
  addTearDown(() {
    debugDefaultTargetPlatformOverride = null;
    debugPartySettingsPlatformOverride = null;
  });
}

/// File windows that answer when the test says so.
class FakeBackupFileIo implements PartyBackupFileIo {
  Uint8List? savedBytes;
  String? savedName;
  int saveCalls = 0;
  int openCalls = 0;

  Future<bool> Function() onSave = () async => true;
  Future<PartyBackupPick> Function() onOpen = () async =>
      const PartyBackupPickCancelled();

  void openReturns(Uint8List bytes) =>
      onOpen = () async => PartyBackupPickBytes(bytes);

  @override
  Future<bool> save(String fileName, Uint8List bytes, String dialogTitle) {
    saveCalls++;
    savedName = fileName;
    savedBytes = bytes;
    return onSave();
  }

  @override
  Future<PartyBackupPick> open(String dialogTitle) {
    openCalls++;
    return onOpen();
  }
}

/// The signed-in account, switchable by a test.
class _TestUserId extends CurrentUserId {
  @override
  String? build() => 'user-a';

  // ignore: use_setters_to_change_properties -- reads as an action.
  void switchTo(String? id) => state = id;
}

/// Signs in as [id], or out when null.
void switchAccount(ProviderContainer c, String? id) =>
    (c.read(currentUserIdProvider.notifier) as _TestUserId).switchTo(id);

List<Override> backupOverrides({
  required FakeBackupFileIo io,
  FluxerDatabase? database,
  PartyBackupPersistCheck? persistCheck,
  List<PartyBackupGroup> Function()? groups,
}) => <Override>[
  fluxerDatabaseProvider.overrideWithValue(database ?? openTestDatabase()),
  currentUserIdProvider.overrideWith(_TestUserId.new),
  partyBackupClockProvider.overrideWithValue(() => kBackupTestNow),
  partyBackupFileIoProvider.overrideWithValue(io),
  if (persistCheck != null)
    partyBackupPersistCheckProvider.overrideWithValue(persistCheck),
  if (groups != null) partyBackupGroupsProvider.overrideWithValue(groups),
];

/// A device: a loaded store on its own in-memory database.
Future<ProviderContainer> startBackupDevice({
  required FakeBackupFileIo io,
  FluxerDatabase? database,
  PartyBackupPersistCheck? persistCheck,
  List<PartyBackupGroup> Function()? groups,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final ProviderContainer container = ProviderContainer(
    overrides: backupOverrides(
      io: io,
      database: database,
      persistCheck: persistCheck,
      groups: groups,
    ),
  );
  addTearDown(container.dispose);
  await container.read(localSettingsStoreProvider).load();
  return container;
}

Future<bool> alwaysKept(List<PartyBackupWrite> writes) async => true;

PartyBackupController controllerOf(ProviderContainer c) =>
    c.read(partyBackupControllerProvider.notifier);

PartyBackupState stateOf(ProviderContainer c) =>
    c.read(partyBackupControllerProvider);

T valueOf<T>(ProviderContainer c, PartySetting<T> setting) =>
    c.read(partySettingProvider(setting));

void setValue<T>(ProviderContainer c, PartySetting<T> setting, T value) =>
    c.read(partySettingProvider(setting).notifier).set(value);

/// A settings file with [settings] in one section.
Uint8List backupFile(Map<String, Object?> settings) => utf8.encode(
  jsonEncode(<String, Object?>{
    'format': kPartyBackupFormat,
    'version': 1,
    'saved_at': '2026-12-22',
    'settings': <String, Object?>{'any': settings},
  }),
);

PartyBackupDocument parsedOf(Uint8List bytes) =>
    (parsePartyBackup(bytes) as PartyBackupParsed).document;

/// An on/off item in memory that can be told to fail after it has changed
/// its live value, as a real setting does when storing throws.
class FakeBackupItem implements PartyBackupItem {
  FakeBackupItem(this.name, {this.value = false});

  @override
  final String name;

  bool value;
  bool throwOnTrue = false;
  final List<bool> writes = <bool>[];

  @override
  Object? get defaultJson => false;

  @override
  Object? readRaw(PartyBackupRead read) => value;

  @override
  PartyBackupValue? validate(Object? json) =>
      json is bool ? PartyBackupValue(json) : null;

  @override
  void write(PartyBackupRead read, Object? json) {
    value = json! as bool;
    writes.add(value);
    if (value && throwOnTrue) {
      throw StateError('storage is gone');
    }
  }

  @override
  bool storedRowMatches(String? rawRow, Object? json) => true;
}

PartyBackupGroup backupGroup(String id, List<PartyBackupItem> items) =>
    PartyBackupGroup(id: id, title: (_, _) => 'Group $id', items: items);
