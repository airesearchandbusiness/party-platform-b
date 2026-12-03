import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/attention/pause_animations_switch.dart';

import '../../helpers/pump_fluxer_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the setting survives a restart', () async {
    final FluxerDatabase db = FluxerDatabase.forTesting(
      NativeDatabase.memory(),
    );
    addTearDown(db.close);

    Future<ProviderContainer> start() async {
      final ProviderContainer container = ProviderContainer(
        overrides: [fluxerDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);
      await container.read(localSettingsStoreProvider).load();
      return container;
    }

    final ProviderContainer first = await start();
    expect(first.read(pauseAnimationsWhenUnfocusedProvider), isTrue);
    first
        .read(pauseAnimationsWhenUnfocusedProvider.notifier)
        .set(enabled: false);
    await first.read(localSettingsStoreProvider).flush();

    final ProviderContainer second = await start();
    expect(second.read(pauseAnimationsWhenUnfocusedProvider), isFalse);
  });

  testWidgets('the switch shows the setting and toggles it', (
    WidgetTester tester,
  ) async {
    late WidgetRef widgetRef;
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Scaffold(
          body: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              widgetRef = ref;
              return const PauseAnimationsWhenUnfocusedSwitch();
            },
          ),
        ),
      ),
    );
    await pumpFluxerFramesQuick(tester);

    final FluxerLocalizations l10n = FluxerLocalizations.of(
      tester.element(find.byType(PauseAnimationsWhenUnfocusedSwitch)),
    );
    expect(
      find.textContaining(l10n.partyPauseAnimationsWhenUnfocusedDescription),
      findsOneWidget,
    );
    final FluxerSettingsSwitchItem item = tester.widget(
      find.byType(FluxerSettingsSwitchItem),
    );
    expect(item.value, isTrue);
    expect(widgetRef.read(pauseAnimationsWhenUnfocusedProvider), isTrue);

    item.onChanged(false);
    await tester.pump();
    expect(widgetRef.read(pauseAnimationsWhenUnfocusedProvider), isFalse);
    expect(
      tester
          .widget<FluxerSettingsSwitchItem>(
            find.byType(FluxerSettingsSwitchItem),
          )
          .value,
      isFalse,
    );
  });

  test('settings search finds the switch on desktop only', () async {
    final FluxerLocalizations l10n = await FluxerLocalizations.delegate.load(
      const Locale('en'),
    );
    final List<UserSettingsSearchHit> hits = searchUserSettings(
      l10n: l10n,
      query: 'pause animations focused',
      visibleSections: {UserSettingsSection.accessibility},
      isTouchPrimary: false,
    );
    final bool found = hits.any(
      (UserSettingsSearchHit hit) =>
          hit.label ==
              l10n.partyPauseAnimationsWhenUnfocusedLabel(
                InstanceConstants.defaultProductName,
              ) &&
          hit.section == UserSettingsSection.accessibility &&
          hit.fieldId == 'animation',
    );
    expect(found, isPauseAnimationsWhenUnfocusedAvailable);
  });
}
