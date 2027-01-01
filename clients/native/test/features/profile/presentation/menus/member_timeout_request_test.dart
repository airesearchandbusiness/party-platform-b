import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/profile/presentation/menus/guild_member_moderation_menu_items.dart';
import 'package:fluxer_app/features/profile/utils/profile_menu_capabilities.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_guild_moderation_entries.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_menu_data.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

/// What a role with Moderate Members but not Manage Nicknames may do.
const ProfileMenuCapabilities _timeoutOnly = ProfileMenuCapabilities(
  canChangeNickname: false,
  canTransfer: false,
  showTimeout: true,
  showRemoveTimeout: false,
  canKick: false,
  canBan: false,
  showManageRoles: false,
  showCommunityMute: false,
  showCommunityDeafen: false,
  showDisconnectFromVoice: false,
);

class _FakeGuildsApi implements GuildsApi {
  final List<GuildMemberUpdateRequest> requests = <GuildMemberUpdateRequest>[];

  @override
  Future<GuildMemberResponse> updateGuildMember({
    required String guildId,
    required String userId,
    GuildMemberUpdateRequest? body,
  }) {
    requests.add(body!);
    return Future<GuildMemberResponse>.error(StateError('recorded'));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeClient extends FluxerClient {
  _FakeClient(this._guilds) : super(Dio());

  final GuildsApi _guilds;

  @override
  GuildsApi get guilds => _guilds;
}

void main() {
  Future<void> expectOnlyTimeoutSent(
    WidgetTester tester,
    Widget Function(BuildContext context, WidgetRef ref) menu,
  ) async {
    final _FakeGuildsApi api = _FakeGuildsApi();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [fluxerClientProvider.overrideWithValue(_FakeClient(api))],
        child: Scaffold(
          body: Consumer(
            builder: (BuildContext context, WidgetRef ref, _) =>
                menu(context, ref),
          ),
        ),
      ),
    );
    await tester.tap(find.text(testL10n.userProfileTimeout));
    await pumpFluxerFrames(tester);
    await tester.tap(find.text(testL10n.userProfileTimeoutSubmit));
    await pumpFluxerFrames(tester);

    expect(api.requests, hasLength(1));
    expect(api.requests.single.toJson().keys, <String>[
      'communication_disabled_until',
    ]);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 10));
  }

  testWidgets(
    'the member menu times out without sending the nickname',
    (WidgetTester tester) =>
        expectOnlyTimeoutSent(tester, (BuildContext context, WidgetRef ref) {
          final List<Widget> items = <Widget>[];
          appendGuildMemberModerationMenuItems(
            items: items,
            context: context,
            ref: ref,
            close: () {},
            l10n: testL10n,
            guildId: 'g1',
            userId: 'u1',
            username: 'ace',
            capabilities: _timeoutOnly,
            currentNick: 'Ace',
          );
          return Column(children: items);
        }),
  );

  testWidgets(
    'the call menu times out without sending the nickname',
    (WidgetTester tester) => expectOnlyTimeoutSent(tester, (
      BuildContext context,
      WidgetRef ref,
    ) {
      final List<VoiceParticipantMenuEntry> entries =
          buildVoiceParticipantGuildModerationEntries(
            context: context,
            ref: ref,
            l10n: testL10n,
            guildId: 'g1',
            userId: 'u1',
            username: 'ace',
            capabilities: _timeoutOnly,
            close: () {},
          );
      final VoiceParticipantMenuActionEntry entry =
          entries.single as VoiceParticipantMenuActionEntry;
      return GestureDetector(onTap: entry.onPressed, child: Text(entry.label));
    }),
  );
}
