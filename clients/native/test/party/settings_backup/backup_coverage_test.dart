import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_labels.dart';
import 'package:fluxer_app/party/settings_backup/backup_list_policies.dart';

import 'support/backup_test_support.dart';

// Fails when a new `party_` setting has not been dealt with in
// lib/party/settings_backup/. See "Add a setting" in lib/party/README.md.

/// Strings in lib/ that start with `party_` and are not storage names.
const Set<String> _kNotStorageNames = <String>{
  'party_',
  'party_call',
  'party_call_answer',
  'party_call_decline',
  'party_call_open',
  'party_channel_toast',
  'party_direct_message',
  'party_direct_messages_v1',
  'party_mention',
  'party_mentions_v1',
  'party_route',
  'party_sounds',
  'party_squad',
};

const String _kDir = 'lib/party/settings_backup';

/// Every quoted `party_` string in lib/, with a file it is in. Leaves out
/// this feature's own folder: its tables would otherwise find themselves,
/// and a stale entry would never fail.
Map<String, String> _namesInLib() {
  final RegExp quoted = RegExp('''['"](party_[A-Za-z0-9_.]*)''');
  final Map<String, String> names = <String, String>{};
  for (final FileSystemEntity file in Directory(
    'lib',
  ).listSync(recursive: true)) {
    final String path = file.path.replaceAll(r'\', '/');
    if (file is! File ||
        !path.endsWith('.dart') ||
        path.endsWith('.g.dart') ||
        path.startsWith('lib/l10n/generated/') ||
        path.startsWith('$_kDir/')) {
      continue;
    }
    for (final RegExpMatch match in quoted.allMatches(
      file.readAsStringSync(),
    )) {
      names[match.group(1)!] = path;
    }
  }
  return names;
}

/// Every setting that can be in a file on some platform.
Map<String, PartySetting<Object?>?> _portable() =>
    <String, PartySetting<Object?>?>{
      for (final PartySetting<Object?> setting in allPartyGamingSettings)
        if (isPartyBackupPortable(setting)) setting.name: setting,
      kPauseAnimationsWhenUnfocusedSetting.name: null,
    };

class _TextCodec extends LocalSettingCodec<String> {
  const _TextCodec();

  @override
  Object? encode(String value) => value;

  @override
  String? decode(Object? json) => json is String ? json : null;
}

void main() {
  final Map<String, String> inLib = _namesInLib();

  test('the scan finds the settings', () {
    expect(inLib, contains('party_contrast_level'));
    expect(inLib.length, greaterThan(50));
  });

  for (final TargetPlatform platform in <TargetPlatform>[
    TargetPlatform.windows,
    TargetPlatform.macOS,
    TargetPlatform.android,
  ]) {
    group('on ${platform.name}', () {
      setUp(() => useBackupPlatform(platform));

      test('every party_ name is saved, excluded or no storage name', () {
        final Set<String> portable = _portable().keys.toSet();
        for (final MapEntry<String, String> entry in inLib.entries) {
          final int places = <bool>[
            portable.contains(entry.key),
            partyBackupExclusionOf(entry.key) != null,
            _kNotStorageNames.contains(entry.key),
          ].where((bool found) => found).length;
          expect(
            places,
            1,
            reason:
                '"${entry.key}" (${entry.value}) is in $places places, not 1. '
                'A setting on the Gaming page is saved when it is on/off, a '
                'number or an enum; a list or custom one needs a policy in '
                '$_kDir/backup_list_policies.dart. Anything else, and '
                'whatever holds an id or passing state, goes into '
                'kPartyBackupExclusions in $_kDir/backup_catalogue.dart. A '
                'string that is no storage name goes into _kNotStorageNames '
                'in this test.',
          );
        }
      });

      test('what is saved here is portable and of this platform', () {
        final Set<String> here = <String>{
          for (final PartyBackupGroup group in partyBackupGroups())
            for (final PartyBackupItem item in group.items) item.name,
        };
        expect(_portable().keys, containsAll(here));
        expect(
          here.intersection(kPartyBackupWindowsOnlyNames),
          platform == TargetPlatform.windows
              ? kPartyBackupWindowsOnlyNames
              : isEmpty,
        );
        expect(
          here.intersection(kPartyBackupDesktopOnlyNames),
          platform == TargetPlatform.android
              ? isEmpty
              : kPartyBackupDesktopOnlyNames,
        );
      });

      test('no excluded value or account value is in the file', () async {
        const String marker = 'MARKER-1234567890';
        final FakeBackupFileIo io = FakeBackupFileIo();
        final ProviderContainer device = await startBackupDevice(io: io);
        final LocalSettingsStore store = device.read(
          localSettingsStoreProvider,
        );
        for (final String name in kPartyBackupExclusions.keys) {
          final String key = name.endsWith('.') ? '${name}device' : name;
          store
            ..write(
              DeviceSettingKey<String>(
                key,
                defaultValue: '',
                codec: const _TextCodec(),
              ),
              '$marker-$key',
            )
            ..writeAccount(
              AccountSettingKey<String>(
                key,
                defaultValue: '',
                codec: const _TextCodec(),
              ),
              '$marker-$key',
              userId: '$marker-user',
            );
        }
        store
          ..write(
            const DeviceSettingKey<String>(
              'keybind_preferences_v1',
              defaultValue: '',
              codec: _TextCodec(),
            ),
            marker,
          )
          ..writeAccount(
            const AccountSettingKey<String>(
              'party_contrast_level',
              defaultValue: '',
              codec: _TextCodec(),
            ),
            marker,
            userId: 'user-a',
          );
        await controllerOf(device).export(dialogTitle: '');
        final String file = utf8.decode(io.savedBytes!);
        expect(file, contains('party_contrast_level'));
        expect(file, isNot(contains(marker)));
        expect(file, isNot(contains('user-a')));
        for (final String name in kPartyBackupExclusions.keys) {
          // "party_recent_squad" is private; "party_recent_squad_enabled" is
          // a switch that belongs in the file.
          final String quoted = name.endsWith('.') ? '"$name' : '"$name"';
          expect(file, isNot(contains(quoted)), reason: name);
        }
        expect(file, isNot(contains('keybind')));
      });
    });
  }

  test('no table names a setting that is gone', () {
    final Set<String> portable = _portable().keys.toSet();
    for (final String name in kPartyBackupExclusions.keys) {
      expect(
        inLib.keys.any(
          (String found) =>
              name.endsWith('.') ? found.startsWith(name) : found == name,
        ),
        isTrue,
        reason:
            '"$name" is no longer in lib/. Remove it from '
            'kPartyBackupExclusions in $_kDir/backup_catalogue.dart.',
      );
    }
    for (final String name in _kNotStorageNames) {
      expect(
        inLib,
        contains(name),
        reason: 'Remove "$name" from _kNotStorageNames in this test.',
      );
    }
    <String, Iterable<String>>{
      'kPartyBackupReview in $_kDir/backup_catalogue.dart':
          kPartyBackupReview.keys,
      'kPartyBackupReviewOffValues in $_kDir/backup_catalogue.dart':
          kPartyBackupReviewOffValues.keys,
      'kPartyBackupWindowsOnlyNames in $_kDir/backup_catalogue.dart':
          kPartyBackupWindowsOnlyNames,
      'kPartyBackupDesktopOnlyNames in $_kDir/backup_catalogue.dart':
          kPartyBackupDesktopOnlyNames,
      'kPartyBackupListPolicies in $_kDir/backup_list_policies.dart':
          kPartyBackupListPolicies.keys,
      'kPartyBackupLabels in $_kDir/backup_labels.dart':
          kPartyBackupLabels.keys,
    }.forEach((String table, Iterable<String> names) {
      for (final String name in names) {
        expect(
          portable,
          contains(name),
          reason: '"$name" is not a saved setting. Remove it from $table.',
        );
      }
    });
  });

  test('every list or custom setting has a policy or an exclusion', () {
    for (final PartySetting<Object?> setting in allPartyGamingSettings) {
      expect(
        isPartyBackupPortable(setting) ||
            partyBackupExclusionOf(setting.name) != null,
        isTrue,
        reason:
            '"${setting.name}" needs a policy in '
            '$_kDir/backup_list_policies.dart or an entry in '
            'kPartyBackupExclusions in $_kDir/backup_catalogue.dart.',
      );
    }
  });

  test('every saved setting has a label, and its values have names', () {
    const String where = '$_kDir/backup_labels.dart';
    _portable().forEach((String name, PartySetting<Object?>? setting) {
      final PartyBackupLabel? label = kPartyBackupLabels[name];
      expect(
        label,
        isNotNull,
        reason:
            '"$name" has no label. Add one to kPartyBackupLabels in $where.',
      );
      switch (setting) {
        case PartyEnumSetting<Enum>(:final List<Enum> values):
          expect(label!.values.keys.toSet(), <String>{
            for (final Enum value in values) value.name,
          }, reason: 'Give each value of "$name" a name in $where.');
        case PartyNumberSetting<num>():
          expect(
            label!.formatNumber,
            isNotNull,
            reason: 'Give "$name" a formatNumber in $where.',
          );
        case _:
          expect(label!.values, isEmpty, reason: '$name in $where');
      }
    });
  });
}
