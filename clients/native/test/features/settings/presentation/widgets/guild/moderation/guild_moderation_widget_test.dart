import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_settings_details.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/moderation/guild_moderation_widget.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_settings_tab_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/ui/radio_group/fluxer_radio_group.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_save_bar.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

import '../../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../../helpers/test_l10n.dart';

const String _guildId = 'guild-1';
const String _ownerId = 'owner-1';

class _FixedUserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: 'member-1',
    username: 'member',
    displayName: 'member',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

class _RecordingModerationActions extends GuildSettingsModerationActions {
  _RecordingModerationActions(this._requests);

  final List<GuildUpdateRequest> _requests;

  @override
  void build(String guildId) {}

  @override
  Future<void> updateModeration(GuildUpdateRequest body) async {
    _requests.add(body);
  }
}

GuildSettingsDetails _details({required int verificationLevel}) {
  return GuildSettingsDetails(
    guild: Guild(
      id: _guildId,
      name: 'Guild',
      ownerId: _ownerId,
      verificationLevel: verificationLevel,
    ),
  );
}

GuildSettingsDetails _warned({
  required int verificationLevel,
  required String text,
}) {
  return GuildSettingsDetails(
    guild: _details(verificationLevel: verificationLevel).guild,
    contentWarningLevel: 1,
    contentWarningText: text,
  );
}

class _EditedModeration {
  _EditedModeration(this.tester);

  final WidgetTester tester;
  final List<GuildUpdateRequest> requests = <GuildUpdateRequest>[];

  ValueNotifier<GuildSettingsDetails>? _details;

  Future<void> show(GuildSettingsDetails details) async {
    final ValueNotifier<GuildSettingsDetails>? shown = _details;
    if (shown != null) {
      shown.value = details;
      await pumpFluxerFramesQuick(tester);
      return;
    }
    final ValueNotifier<GuildSettingsDetails> first =
        ValueNotifier<GuildSettingsDetails>(details);
    addTearDown(first.dispose);
    _details = first;
    await _pumpDetails(tester, details: first, requests: requests);
  }

  FluxerSaveBar get saveBar =>
      tester.widget<FluxerSaveBar>(find.byType(FluxerSaveBar));

  Future<void> save() async {
    saveBar.onSave();
    await pumpFluxerFramesQuick(tester);
  }

  Map<String, Object?> get sentFields =>
      jsonDecode(jsonEncode(requests.single)) as Map<String, Object?>;
}

Future<List<GuildUpdateRequest>> _pump(
  WidgetTester tester, {
  required int verificationLevel,
}) async {
  final List<GuildUpdateRequest> requests = <GuildUpdateRequest>[];
  await _pumpDetails(
    tester,
    details: AlwaysStoppedAnimation<GuildSettingsDetails>(
      _details(verificationLevel: verificationLevel),
    ),
    requests: requests,
  );
  return requests;
}

Future<void> _pumpDetails(
  WidgetTester tester, {
  required ValueListenable<GuildSettingsDetails> details,
  required List<GuildUpdateRequest> requests,
}) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: coreTestProviderOverrides(
        extra: [
          currentUserIdProvider.overrideWithValue('member-1'),
          userSettingsViewModelProvider.overrideWith(_FixedUserSettings.new),
          guildSettingsModerationActionsProvider(
            _guildId,
          ).overrideWith(() => _RecordingModerationActions(requests)),
        ],
      ),
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: buildDarkColorTheme(),
          textTheme: FluxerTextTheme.fromColors(buildDarkColorTheme()),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: ValueListenableBuilder<GuildSettingsDetails>(
            valueListenable: details,
            builder: (_, GuildSettingsDetails value, _) =>
                GuildModerationWidget(guildId: _guildId, details: value),
          ),
        ),
      ),
    ),
  );
  await pumpFluxerFramesQuick(tester);
}

FluxerRadioGroup<int> _verificationGroup(WidgetTester tester) {
  return tester
      .widgetList<FluxerRadioGroup<int>>(
        find.byWidgetPredicate(
          (Widget widget) => widget is FluxerRadioGroup<int>,
        ),
      )
      .first;
}

void main() {
  testWidgets('offers the four supported verification levels', (
    WidgetTester tester,
  ) async {
    await _pump(tester, verificationLevel: 2);
    final FluxerRadioGroup<int> group = _verificationGroup(tester);
    expect(group.items.map((FluxerRadioItem<int> item) => item.value), <int>[
      0,
      1,
      2,
      3,
    ]);
    expect(group.items.map((FluxerRadioItem<int> item) => item.label), <String>[
      testL10n.guildSettingsVerificationNone,
      testL10n.guildSettingsVerificationLow,
      testL10n.guildSettingsVerificationMedium,
      testL10n.guildSettingsVerificationHigh,
    ]);
    expect(group.value, 2);
  });

  testWidgets('shows a retired level above high as high with nothing to save', (
    WidgetTester tester,
  ) async {
    await _pump(tester, verificationLevel: 4);
    expect(_verificationGroup(tester).value, 3);
    expect(
      tester.widget<FluxerSaveBar>(find.byType(FluxerSaveBar)).visible,
      isFalse,
    );
  });

  testWidgets('saves high for a guild stored with a retired level', (
    WidgetTester tester,
  ) async {
    final List<GuildUpdateRequest> requests = await _pump(
      tester,
      verificationLevel: 4,
    );
    await tester.tap(
      find.widgetWithText(
        FluxerSettingsSwitchItem,
        testL10n.guildSettingsModerationMatureToggle,
      ),
    );
    await pumpFluxerFramesQuick(tester);
    final FluxerSaveBar saveBar = tester.widget<FluxerSaveBar>(
      find.byType(FluxerSaveBar),
    );
    expect(saveBar.visible, isTrue);
    saveBar.onSave();
    await pumpFluxerFramesQuick(tester);
    expect(requests, hasLength(1));
    expect(requests.single.verificationLevel, GuildVerificationLevelInput.high);
    final Object? wire = jsonDecode(jsonEncode(requests.single));
    expect((wire! as Map<String, Object?>)['verification_level'], 3);
  });

  testWidgets('saving the warning text sends nothing else', (
    WidgetTester tester,
  ) async {
    final _EditedModeration page = _EditedModeration(tester);
    await page.show(_warned(verificationLevel: 1, text: 'Old'));
    await tester.enterText(find.byType(EditableText), 'New');
    await pumpFluxerFramesQuick(tester);
    await page.save();

    expect(page.sentFields, <String, Object?>{
      'content_warning_level': 1,
      'content_warning_text': 'New',
    });
  });

  testWidgets('a level another moderator raised is taken over after saving', (
    WidgetTester tester,
  ) async {
    final _EditedModeration page = _EditedModeration(tester);
    await page.show(_warned(verificationLevel: 1, text: 'Old'));
    await tester.enterText(find.byType(EditableText), 'New');
    await pumpFluxerFramesQuick(tester);
    await page.show(_warned(verificationLevel: 3, text: 'New'));

    expect(_verificationGroup(tester).value, 3);
    expect(page.saveBar.visible, isFalse);
  });

  testWidgets('new details leave an edit that is not saved yet alone', (
    WidgetTester tester,
  ) async {
    final _EditedModeration page = _EditedModeration(tester);
    await page.show(_warned(verificationLevel: 1, text: 'Old'));
    await tester.enterText(find.byType(EditableText), 'New');
    await pumpFluxerFramesQuick(tester);
    await page.show(_warned(verificationLevel: 3, text: 'Theirs'));

    expect(find.text('New'), findsOneWidget);
    expect(_verificationGroup(tester).value, 3);
    await page.save();
    expect(page.sentFields.containsKey('verification_level'), isFalse);
  });

  testWidgets('turning the warning off leaves nothing to save afterwards', (
    WidgetTester tester,
  ) async {
    final _EditedModeration page = _EditedModeration(tester);
    await page.show(_warned(verificationLevel: 1, text: 'Old'));
    await tester.enterText(find.byType(EditableText), 'New');
    await pumpFluxerFramesQuick(tester);
    await tester.tap(
      find.widgetWithText(
        FluxerSettingsSwitchItem,
        testL10n.guildSettingsContentWarningToggle,
      ),
    );
    await pumpFluxerFramesQuick(tester);
    await page.save();
    expect(page.sentFields, <String, Object?>{
      'content_warning_level': 0,
      'content_warning_text': '',
    });

    await page.show(_details(verificationLevel: 1));
    expect(page.saveBar.visible, isFalse);
  });
}
