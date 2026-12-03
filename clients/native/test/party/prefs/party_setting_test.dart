import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_setting_id.dart';
import 'package:fluxer_app/core/local_settings/local_settings_legacy_import.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum _Mode { off, quiet, loud }

const PartyBoolSetting _kBool = PartyBoolSetting(
  'party_test_bool',
  defaultValue: true,
);
const PartyIntSetting _kInt = PartyIntSetting(
  'party_test_int',
  defaultValue: 5,
  min: 0,
  max: 10,
);
const PartyDoubleSetting _kDouble = PartyDoubleSetting(
  'party_test_double',
  defaultValue: 0.5,
  min: 0,
  max: 1,
);
const PartyEnumSetting<_Mode> _kEnum = PartyEnumSetting<_Mode>(
  'party_test_enum',
  values: _Mode.values,
  defaultValue: _Mode.quiet,
);
const PartyStringListSetting _kList = PartyStringListSetting(
  'party_test_list',
  defaultValue: <String>['a'],
);

const List<PartySetting<Object?>> _kAll = <PartySetting<Object?>>[
  _kBool,
  _kInt,
  _kDouble,
  _kEnum,
  _kList,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FluxerDatabase db;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    db = FluxerDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  Future<ProviderContainer> start() async {
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
    return container;
  }

  Future<void> stop(ProviderContainer container) =>
      container.read(localSettingsStoreProvider).flush();

  Future<Set<String>> storedKeys() async => <String>{
    for (final LocalSettingId id in (await db.localSettingsDao.loadAll()).keys)
      id.key,
  };

  T read<T>(ProviderContainer container, PartySetting<T> setting) =>
      container.read(partySettingProvider(setting));

  void set<T>(ProviderContainer container, PartySetting<T> setting, T value) =>
      container.read(partySettingProvider(setting).notifier).set(value);

  test('every setting reads its default from an empty store', () async {
    final ProviderContainer container = await start();
    expect(read(container, _kBool), isTrue);
    expect(read(container, _kInt), 5);
    expect(read(container, _kDouble), 0.5);
    expect(read(container, _kEnum), _Mode.quiet);
    expect(read(container, _kList), <String>['a']);
    for (final PartySetting<Object?> setting in _kAll) {
      expect(setting.isDefault(read(container, setting)), isTrue);
    }
  });

  test('values round-trip and survive a restart', () async {
    final ProviderContainer first = await start();
    set(first, _kBool, false);
    set(first, _kInt, 7);
    set(first, _kDouble, 0.25);
    set(first, _kEnum, _Mode.loud);
    set(first, _kList, <String>['x', 'y']);

    expect(read(first, _kBool), isFalse);
    expect(read(first, _kInt), 7);
    expect(read(first, _kDouble), 0.25);
    expect(read(first, _kEnum), _Mode.loud);
    expect(read(first, _kList), <String>['x', 'y']);
    await stop(first);
    expect(
      await storedKeys(),
      containsAll(<String>[
        'party_test_bool',
        'party_test_int',
        'party_test_double',
        'party_test_enum',
        'party_test_list',
      ]),
    );

    final ProviderContainer second = await start();
    expect(read(second, _kBool), isFalse);
    expect(read(second, _kInt), 7);
    expect(read(second, _kDouble), 0.25);
    expect(read(second, _kEnum), _Mode.loud);
    expect(read(second, _kList), <String>['x', 'y']);
  });

  test('an unreadable or mistyped stored value falls back to the '
      'default', () async {
    await db.localSettingsDao.apply(<LocalSettingId, String?>{
      kLocalSettingsLegacyImportId: '1',
      (scope: kDeviceLocalSettingScope, key: 'party_test_bool'): '{broken',
      (scope: kDeviceLocalSettingScope, key: 'party_test_int'): '"seven"',
      (scope: kDeviceLocalSettingScope, key: 'party_test_double'): 'true',
      (scope: kDeviceLocalSettingScope, key: 'party_test_enum'): '"gone"',
      (scope: kDeviceLocalSettingScope, key: 'party_test_list'): '["ok", 3]',
    });
    final ProviderContainer container = await start();
    expect(read(container, _kBool), isTrue);
    expect(read(container, _kInt), 5);
    expect(read(container, _kDouble), 0.5);
    expect(read(container, _kEnum), _Mode.quiet);
    expect(read(container, _kList), <String>['a']);
  });

  test('stored numbers outside the range are clamped', () async {
    await db.localSettingsDao.apply(<LocalSettingId, String?>{
      kLocalSettingsLegacyImportId: '1',
      (scope: kDeviceLocalSettingScope, key: 'party_test_int'): '99',
      (scope: kDeviceLocalSettingScope, key: 'party_test_double'): '-3',
    });
    final ProviderContainer container = await start();
    expect(read(container, _kInt), 10);
    expect(read(container, _kDouble), 0.0);

    set(container, _kInt, -4);
    expect(read(container, _kInt), 0);
  });

  test('listeners hear each real change once and nothing else', () async {
    final ProviderContainer container = await start();
    final List<bool> boolChanges = <bool>[];
    final List<List<String>> listChanges = <List<String>>[];
    container
      ..listen<bool>(
        partySettingProvider(_kBool),
        (bool? _, bool next) => boolChanges.add(next),
      )
      ..listen<List<String>>(
        partySettingProvider(_kList),
        (List<String>? _, List<String> next) => listChanges.add(next),
      );

    set(container, _kBool, false);
    set(container, _kBool, false);
    set(container, _kInt, 2);
    set(container, _kList, <String>['a']);
    set(container, _kList, <String>['b']);
    set(container, _kList, <String>['b']);
    set(container, _kBool, true);

    expect(boolChanges, <bool>[false, true]);
    expect(listChanges, <List<String>>[
      <String>['b'],
    ]);
  });

  test('a select listener only hears the part it watches', () async {
    final ProviderContainer container = await start();
    final List<bool> hasX = <bool>[];
    container.listen<bool>(
      partySettingProvider(
        _kList,
      ).select((List<String> list) => list.contains('x')),
      (bool? _, bool next) => hasX.add(next),
    );

    set(container, _kList, <String>['b']);
    set(container, _kList, <String>['b', 'x']);
    set(container, _kList, <String>['x']);

    expect(hasX, <bool>[true]);
  });

  test('a stored list cannot be changed from outside', () async {
    final ProviderContainer container = await start();
    final List<String> input = <String>['x'];
    set(container, _kList, input);
    input.add('y');
    expect(read(container, _kList), <String>['x']);
    expect(() => read(container, _kList).add('z'), throwsUnsupportedError);
  });

  test('reset returns to defaults and deletes the stored rows', () async {
    final ProviderContainer first = await start();
    set(first, _kBool, false);
    set(first, _kEnum, _Mode.off);
    set(first, _kList, <String>['z']);
    await stop(first);
    expect(await storedKeys(), contains('party_test_enum'));

    final List<bool> boolChanges = <bool>[];
    first.listen<bool>(
      partySettingProvider(_kBool),
      (bool? _, bool next) => boolChanges.add(next),
    );
    resetPartySettings(first.read, _kAll);
    expect(read(first, _kBool), isTrue);
    expect(read(first, _kEnum), _Mode.quiet);
    expect(read(first, _kList), <String>['a']);
    expect(boolChanges, <bool>[true]);
    await stop(first);
    expect(
      (await storedKeys()).where((String key) => key.startsWith('party_')),
      isEmpty,
    );

    final ProviderContainer second = await start();
    expect(read(second, _kEnum), _Mode.quiet);
  });

  test('the same setting always gets the same provider', () {
    expect(
      identical(partySettingProvider(_kInt), partySettingProvider(_kInt)),
      isTrue,
    );
    const PartySetting<Object?> widened = _kInt;
    expect(
      identical(partySettingProvider(widened), partySettingProvider(_kInt)),
      isTrue,
    );
  });

  test('works before the store is loaded and keeps the change', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: [fluxerDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    final LocalSettingsStore store = container.read(localSettingsStoreProvider);
    set(container, _kBool, false);
    await store.load();
    expect(read(container, _kBool), isFalse);
  });
}
