import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_settings_details.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/overview/guild_overview_widget.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_settings_tab_providers.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_save_bar.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' show GuildUpdateRequest;

import '../../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../../helpers/test_l10n.dart';

const String _guildId = 'guild-1';

class _RecordingActions extends GuildSettingsOverviewActions {
  _RecordingActions(this._requests);

  final List<GuildUpdateRequest> _requests;

  @override
  void build(String guildId) {}

  @override
  Future<void> updateGuild(GuildUpdateRequest body) async {
    _requests.add(body);
  }
}

GuildSettingsDetails _details({
  String name = 'Raiders',
  String? systemChannelId = 'text-1',
  int afkTimeout = 300,
}) => GuildSettingsDetails(
  guild: Guild(id: _guildId, name: name, ownerId: 'owner-1'),
  afkChannelId: 'voice-gone',
  afkTimeout: afkTimeout,
  systemChannelId: systemChannelId,
  systemChannelFlags: 1 << 3,
);

class _Page {
  _Page(this.tester);

  final WidgetTester tester;
  final List<GuildUpdateRequest> requests = <GuildUpdateRequest>[];

  ValueNotifier<GuildSettingsDetails>? _shown;

  Future<void> show(GuildSettingsDetails details) async {
    final ValueNotifier<GuildSettingsDetails>? shown = _shown;
    if (shown != null) {
      shown.value = details;
      await settle();
      return;
    }
    final ValueNotifier<GuildSettingsDetails> first =
        ValueNotifier<GuildSettingsDetails>(details);
    addTearDown(first.dispose);
    _shown = first;
    tester.view.physicalSize = const Size(1000, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: coreTestProviderOverrides(
          extra: [
            guildSettingsChannelsProvider(
              _guildId,
            ).overrideWith((Ref ref) => const <Channel>[]),
            guildSettingsOverviewActionsProvider(
              _guildId,
            ).overrideWith(() => _RecordingActions(requests)),
          ],
        ),
        child: Scaffold(
          body: ValueListenableBuilder<GuildSettingsDetails>(
            valueListenable: first,
            builder: (_, GuildSettingsDetails value, _) =>
                GuildOverviewWidget(guildId: _guildId, details: value),
          ),
        ),
      ),
    );
    await settle();
  }

  Future<void> settle() async {
    await pumpFluxerFramesQuick(tester);
    await pumpFluxerFramesQuick(tester);
  }

  FluxerSelect<int> get afkTimeout => tester
      .widgetList<FluxerSelect<int>>(
        find.byWidgetPredicate((Widget widget) => widget is FluxerSelect<int>),
      )
      .firstWhere(
        (FluxerSelect<int> select) =>
            select.label == testL10n.guildSettingsAfkTimeout,
      );

  Future<void> chooseFifteenMinutes() async {
    await tester.tap(find.text(testL10n.guildSettingsAfkTimeout5Min));
    await settle();
    await tester.tap(find.text(testL10n.guildSettingsAfkTimeout15Min));
    await settle();
  }

  FluxerSaveBar get saveBar =>
      tester.widget<FluxerSaveBar>(find.byType(FluxerSaveBar));

  Future<Map<String, Object?>> save() async {
    saveBar.onSave();
    await settle();
    return jsonDecode(jsonEncode(requests.single)) as Map<String, Object?>;
  }
}

void main() {
  testWidgets('changing the idle timeout sends nothing else', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page(tester);
    await page.show(_details());
    await page.chooseFifteenMinutes();
    expect(await page.save(), <String, Object?>{'afk_timeout': 900});
  });

  testWidgets('changing the name sends nothing else', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page(tester);
    await page.show(_details());
    await tester.enterText(find.byType(EditableText).first, 'Night raiders');
    await page.settle();
    expect(await page.save(), <String, Object?>{'name': 'Night raiders'});
  });

  testWidgets('the join message switch keeps the other system flags', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page(tester);
    await page.show(_details());
    final FluxerSettingsSwitchItem item = tester
        .widgetList<FluxerSettingsSwitchItem>(
          find.byType(FluxerSettingsSwitchItem),
        )
        .firstWhere(
          (FluxerSettingsSwitchItem item) =>
              item.label == testL10n.guildSettingsHideJoinMessages,
        );
    item.onChanged(true);
    await page.settle();
    expect(await page.save(), <String, Object?>{
      'system_channel_flags': (1 << 3) | 1,
    });
  });

  testWidgets('changes of another moderator are taken over after saving', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page(tester);
    await page.show(_details());
    await page.chooseFifteenMinutes();
    await page.show(
      _details(name: 'Renamed', systemChannelId: null, afkTimeout: 900),
    );
    expect(find.text('Renamed'), findsWidgets);
    expect(page.saveBar.visible, isFalse);
  });

  testWidgets('new details leave an edit that is not saved yet alone', (
    WidgetTester tester,
  ) async {
    final _Page page = _Page(tester);
    await page.show(_details());
    await page.chooseFifteenMinutes();
    await page.show(_details(name: 'Renamed'));
    expect(page.afkTimeout.value, 900);
    expect(await page.save(), <String, Object?>{'afk_timeout': 900});
  });
}
