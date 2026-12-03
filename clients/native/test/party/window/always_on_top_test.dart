import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_window_manager.dart';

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

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('the setting is device-local, Party-prefixed and off by default', () {
    expect(kPartyAlwaysOnTop.name, 'party_window_always_on_top');
    expect(kPartyAlwaysOnTop.defaultValue, isFalse);
  });

  test('the binding applies the stored value at once, then every change, '
      'and a reset unpins', () async {
    final List<bool> pins = fakeAlwaysOnTopChannel();
    final ProviderContainer container = await start();

    container.listen(partyAlwaysOnTopBindingProvider, (_, _) {});
    await settle();
    expect(pins, <bool>[false]);

    container.read(partySettingProvider(kPartyAlwaysOnTop).notifier).set(true);
    await settle();
    expect(pins, <bool>[false, true]);

    resetPartySettings(container.read, <PartySetting<Object?>>[
      kPartyAlwaysOnTop,
    ]);
    await settle();
    expect(pins, <bool>[false, true, false]);
  });

  test('the shell keeps the binding alive', () {
    expect(partyShellBindings, contains(partyAlwaysOnTopBindingProvider));
  });

  test('startup reads the stored pin with readFrom, before any provider '
      'exists', () async {
    final ProviderContainer first = await start();
    first.read(partySettingProvider(kPartyAlwaysOnTop).notifier).set(true);
    await first.read(localSettingsStoreProvider).flush();

    final LocalSettingsStore store = LocalSettingsStore(() => db);
    addTearDown(store.dispose);
    expect(kPartyAlwaysOnTop.readFrom(store), isFalse);
    await store.load();
    expect(kPartyAlwaysOnTop.readFrom(store), isTrue);
  });

  test('applying the pin records setAlwaysOnTop on the desktop', () async {
    final List<bool> pins = fakeAlwaysOnTopChannel();

    await applyPartyAlwaysOnTop(onTop: true);
    await applyPartyAlwaysOnTop(onTop: false);

    expect(pins, <bool>[true, false]);
  }, testOn: 'linux || mac-os');

  test('a failing window call is swallowed', () async {
    fakeAlwaysOnTopChannel(fail: true);

    await expectLater(applyPartyAlwaysOnTop(onTop: true), completes);
  });

  test('on Windows the pin never goes through window_manager, even when the '
      'native call fails', () async {
    final List<bool> pins = fakeAlwaysOnTopChannel();
    final List<bool> native = <bool>[];

    for (final bool works in <bool>[true, false]) {
      await applyPartyAlwaysOnTop(
        onTop: true,
        isWindows: true,
        setTopmost: ({required bool topmost}) {
          native.add(topmost);
          return works;
        },
      );
    }

    expect(native, <bool>[true, true]);
    expect(pins, isEmpty);
  });

  Future<LocalSettingsStore> storeWithPin({required bool pinned}) async {
    final ProviderContainer first = await start();
    first.read(partySettingProvider(kPartyAlwaysOnTop).notifier).set(pinned);
    await first.read(localSettingsStoreProvider).flush();
    final LocalSettingsStore store = LocalSettingsStore(() => db);
    addTearDown(store.dispose);
    await store.load();
    return store;
  }

  test('startup applies a stored pin', () async {
    final LocalSettingsStore store = await storeWithPin(pinned: true);
    final List<bool> pins = fakeAlwaysOnTopChannel();

    await applyStoredPartyAlwaysOnTop(store);

    expect(pins, <bool>[true]);
  }, testOn: 'linux || mac-os');

  test('startup leaves an unpinned window untouched', () async {
    final LocalSettingsStore store = await storeWithPin(pinned: false);
    final List<bool> pins = fakeAlwaysOnTopChannel();

    await applyStoredPartyAlwaysOnTop(store);

    expect(pins, isEmpty);
  });
}
