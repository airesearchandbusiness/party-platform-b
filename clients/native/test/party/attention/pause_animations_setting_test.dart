// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preference_field.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_accessibility.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/attention/pause_animations_switch.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

class _InertSyncedPreferencesStore extends SyncedPreferencesStore {
  // Test stub does not use super parameters.
  // ignore: use_super_parameters
  _InertSyncedPreferencesStore(Ref ref) : super(ref);

  @override
  void markDirty(SyncedPreferenceField field) {}

  @override
  void scheduleFlush() {}
}

class _FakeAppearancePreferences extends AppearancePreferences {
  @override
  AppearancePreferencesState build() => const AppearancePreferencesState();
}

class _FakeUserSettingsViewModel extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: '1',
    username: 'preview',
    displayName: 'Preview',
    discriminator: '0000',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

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
      find.textContaining(
        l10n.partyPauseAnimationsWhenUnfocusedDescription(
          InstanceConstants.defaultProductName,
        ),
      ),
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
      query: 'pause gifs animated images focused',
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

  test('the GIF row promises focus only while GIFs really pause', () {
    for (final bool mobileLayout in <bool>[true, false]) {
      for (final bool pauseAvailable in <bool>[true, false]) {
        for (final bool pause in <bool>[true, false]) {
          expect(
            gifAutoPlayLabelPromisesFocus(
              mobileLayout: mobileLayout,
              pauseAvailable: pauseAvailable,
              pauseWhenUnfocused: pause,
            ),
            !mobileLayout && (!pauseAvailable || pause),
            reason:
                'mobile $mobileLayout, available $pauseAvailable, '
                'pause $pause',
          );
        }
      }
    }
    expect(
      gifAutoPlayLabelPromisesFocus(
        mobileLayout: false,
        pauseAvailable: true,
        pauseWhenUnfocused: false,
      ),
      isFalse,
    );
  });

  testWidgets('turning the pause off drops "when focused" from the GIF row', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        instanceRuntimeConfigOverride(),
        syncedPreferencesStoreProvider.overrideWith(
          _InertSyncedPreferencesStore.new,
        ),
        appearancePreferencesProvider.overrideWith(
          _FakeAppearancePreferences.new,
        ),
        userSettingsViewModelProvider.overrideWith(
          _FakeUserSettingsViewModel.new,
        ),
      ],
    );
    addTearDown(container.dispose);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const MediaQuery(
            data: MediaQueryData(size: Size(1200, 900)),
            child: Scaffold(body: UserAccessibility()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final FluxerLocalizations l10n = lookupFluxerLocalizations(
      const Locale('en', 'US'),
    );
    final String focusedLabel = l10n.accessibilityAutoPlayGifsDesktopLabel(
      InstanceConstants.defaultProductName,
    );
    final String plainLabel = l10n.accessibilityAutoPlayGifsMobileLabel;
    if (!isPauseAnimationsWhenUnfocusedAvailable) {
      expect(find.text(focusedLabel), findsOneWidget);
      return;
    }
    expect(find.text(focusedLabel), findsOneWidget);
    expect(find.text(plainLabel), findsNothing);

    container
        .read(pauseAnimationsWhenUnfocusedProvider.notifier)
        .set(enabled: false);
    await tester.pumpAndSettle();
    expect(find.text(focusedLabel), findsNothing);
    expect(find.text(plainLabel), findsOneWidget);
  });
}
