import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/features/members/presentation/widgets/member_list_member_row.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/names/legible_name_color.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_readability_scope.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';

const Color _navy = Color(0xFF1F2A6B);

const db.Role _navyRole = db.Role(
  id: 'r1',
  guildId: 'g1',
  name: 'Navy',
  color: 0x1F2A6B,
  position: 1,
  hoist: false,
  mentionable: false,
  permissions: '0',
);

GuildMemberResponse _member() => GuildMemberResponse(
  user: const UserPartialResponse(
    id: 'u1',
    username: 'navy_player',
    discriminator: '0001',
    globalName: null,
    avatar: null,
    avatarColor: null,
    flags: 0,
  ),
  roles: const <String>['r1'],
  joinedAt: DateTime.utc(2024),
  mute: false,
  deaf: false,
);

Widget _detailsRow() => MemberListDetailsMemberRow(
  guildId: 'g1',
  userId: 'u1',
  rolesById: const <String, db.Role>{'r1': _navyRole},
  dimmed: false,
  listMember: MemberListMember(member: _member(), status: 'online'),
);

Widget _sidebarRow() => MemberListSidebarMemberRow(
  guildId: 'g1',
  channelId: 'c1',
  userId: 'u1',
  rolesById: const <String, db.Role>{'r1': _navyRole},
  listMember: MemberListMember(member: _member(), status: 'online'),
);

Widget _app(Widget row, {bool touch = false}) {
  final colorTheme = buildCoalColorTheme();
  return ProviderScope(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      inputModalityOverride(touch: touch),
    ],
    child: MaterialApp(
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: PartyReadabilityScope(child: row)),
    ),
  );
}

Color _nameColor(WidgetTester tester) =>
    tester.widget<widgets.Text>(find.text('navy_player')).style!.color!;

Future<void> _expectLiftedThenRaw(WidgetTester tester, Widget app) async {
  await tester.pumpWidget(app);
  await tester.pump();
  final Color surface = buildCoalColorTheme().chatBackground;

  final Color lifted = _nameColor(tester);
  expect(lifted, isNot(_navy));
  expect(contrastRatio(lifted, surface), greaterThanOrEqualTo(4.5));

  ProviderScope.containerOf(
    tester.element(find.text('navy_player')),
  ).read(partySettingProvider(kPartyLegibleNameColours).notifier).set(false);
  await tester.pump();

  expect(_nameColor(tester), _navy);
  await releaseTestWidgetTree(tester);
}

void main() {
  testWidgets(
    'details row: a dark role name is lifted on coal, raw when off',
    (WidgetTester tester) => _expectLiftedThenRaw(tester, _app(_detailsRow())),
  );

  testWidgets(
    'sidebar row, desktop: lifted on coal, raw when off',
    (WidgetTester tester) => _expectLiftedThenRaw(tester, _app(_sidebarRow())),
  );

  testWidgets(
    'sidebar row, touch: lifted on coal, raw when off',
    (WidgetTester tester) =>
        _expectLiftedThenRaw(tester, _app(_sidebarRow(), touch: true)),
  );
}
