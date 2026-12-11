import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';

Future<ProviderContainer> _container() async {
  final ProviderContainer container = ProviderContainer(
    overrides: [fluxerDatabaseProvider.overrideWithValue(openTestDatabase())],
  );
  addTearDown(container.dispose);
  await container.read(localSettingsStoreProvider).load();
  return container;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('on Windows, global binds work only while "voice keys in games" '
      'is on', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer container = await _container();

    expect(container.read(partyGlobalInputAvailableProvider), isTrue);

    container
        .read(partySettingProvider(kPartyGlobalVoiceKeys).notifier)
        .set(false);
    expect(
      container.read(partyGlobalInputAvailableProvider),
      isFalse,
      reason: 'overlay and game-key warnings must go with the listener',
    );
  });

  test('on Linux, global binds never work', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    final ProviderContainer container = await _container();

    expect(container.read(partyGlobalInputAvailableProvider), isFalse);
  });

  test('the platform seam follows the host platform', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final ProviderContainer container = await _container();

    expect(container.read(partyKeybindPlatformProvider).name, 'windows');
  });
}
