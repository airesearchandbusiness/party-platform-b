import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_audit_log_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_audit_log_state.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/audit_log/guild_audit_log_filter_row.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/audit_log/guild_audit_log_widget.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_audit_log_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_settings_tab_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/export.dart' show AuditLogActionType;

import '../../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../../helpers/test_l10n.dart';

const String _guildId = 'g1';

class _CountingAuditLog extends GuildAuditLog {
  _CountingAuditLog(this._shown, this._loads);

  final GuildAuditLogState _shown;
  final List<void> _loads;

  @override
  Future<GuildAuditLogState> build(String guildId) async => _shown;

  @override
  Future<void> loadMore() async => _loads.add(null);
}

GuildAuditLogState _state({
  bool filterFailed = false,
  bool loadMoreFailed = false,
}) => GuildAuditLogState(
  entries: <GuildAuditLogEntry>[
    for (int id = 0; id < 30; id++)
      GuildAuditLogEntry(id: '$id', actionType: AuditLogActionType.roleCreate),
  ],
  users: const <String, GuildAuditLogUser>{},
  userDisplays: const <String, GuildUserDisplay>{},
  filterMembers: const <Member>[],
  hasMore: true,
  filterFailed: filterFailed,
  loadMoreFailed: loadMoreFailed,
);

Future<List<void>> _pump(WidgetTester tester, GuildAuditLogState state) async {
  final List<void> loads = <void>[];
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: coreTestProviderOverrides(
        extra: [
          use12HourTimeFormatProvider.overrideWithValue(false),
          guildSettingsChannelsProvider(
            _guildId,
          ).overrideWith((Ref ref) => const <Channel>[]),
          guildRolesByIdProvider(_guildId).overrideWith(
            (Ref ref) =>
                Stream<Map<String, db.Role>>.value(const <String, db.Role>{}),
          ),
          guildAuditLogProvider(
            _guildId,
          ).overrideWith(() => _CountingAuditLog(state, loads)),
        ],
      ),
      child: Scaffold(
        body: GuildAuditLogWidget(guildId: _guildId, state: state),
      ),
    ),
  );
  await pumpFluxerFramesQuick(tester);
  return loads;
}

Future<void> _scrollToEnd(WidgetTester tester) async {
  for (int i = 0; i < 12; i++) {
    await tester.drag(
      find.byType(Scrollable).first,
      const Offset(0, -500),
      warnIfMissed: false,
    );
    await pumpFluxerFramesQuick(tester);
  }
}

void main() {
  testWidgets('a failed filter says so and keeps the filters on screen', (
    WidgetTester tester,
  ) async {
    await _pump(tester, _state(filterFailed: true));
    expect(find.byType(GuildAuditLogFilterRow), findsOneWidget);
    expect(
      find.text(testL10n.guildSettingsAuditLogFilterFailed),
      findsOneWidget,
    );
  });

  testWidgets('failed older entries wait for the retry button', (
    WidgetTester tester,
  ) async {
    final List<void> loads = await _pump(tester, _state(loadMoreFailed: true));
    await _scrollToEnd(tester);
    expect(loads, isEmpty);
    expect(
      find.text(testL10n.guildSettingsAuditLogLoadMoreFailed),
      findsOneWidget,
    );
    await tester.tap(find.text(testL10n.retry));
    await pumpFluxerFramesQuick(tester);
    expect(loads, hasLength(1));
  });

  testWidgets('older entries load on scroll when nothing failed', (
    WidgetTester tester,
  ) async {
    final List<void> loads = await _pump(tester, _state());
    await _scrollToEnd(tester);
    expect(loads, isNotEmpty);
  });
}
