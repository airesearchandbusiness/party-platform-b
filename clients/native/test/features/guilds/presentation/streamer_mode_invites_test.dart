import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/channel_settings/tabs/channel_invites_widget.dart';
import 'package:fluxer_app/features/channels/providers/channel_invites_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_invite.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/providers/messages/invite_embed_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/add_friends_to_group_body.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/group_dm_invites_content.dart';
import 'package:fluxer_app/features/dm/providers/add_friends_to_group_controller.dart';
import 'package:fluxer_app/features/dm/providers/group_dm_invites_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_audit_log_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_invite_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/guild_invites_state.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/audit_log/guild_audit_log_entry_card.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/invites/guild_invites_list_item.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/vanity_url/vanity_url_section.dart';
import 'package:fluxer_app/features/settings/providers/guild/guild_settings_tab_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/widgets/custom_status_display.dart';
import 'package:fluxer_dart/export.dart'
    show AuditLogActionType, FluxerClient, GuildVanityUrlResponse, GuildsApi;

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/rendered_text_test_helpers.dart';
import '../../../helpers/test_account_user_id.dart';
import '../../../helpers/test_l10n.dart';

const String _code = 'sEcReT42';
const GuildInviteEntry _entry = GuildInviteEntry(
  code: _code,
  channelId: 'c1',
  channelName: 'general',
  channelType: 0,
  uses: 0,
  maxUses: 0,
);
const GuildInvitesState _invites = GuildInvitesState(
  loadStatus: GuildInvitesLoadStatus.success,
  invites: <GuildInviteEntry>[_entry],
);

class _Streamer extends StreamerMode {
  _Streamer(this.initial);

  final StreamerModeState initial;

  @override
  StreamerModeState build() => initial;
}

class _ChannelInvites extends ChannelInvites {
  @override
  Future<GuildInvitesState> build(String channelId) async => _invites;
}

class _GroupDmInvites extends GroupDmInvites {
  @override
  Future<GuildInvitesState> build(String channelId) async => _invites;
}

class _VanityClient extends FluxerClient {
  _VanityClient() : super(Dio());

  @override
  GuildsApi get guilds => _VanityGuildsApi();
}

class _VanityGuildsApi implements GuildsApi {
  @override
  Future<GuildVanityUrlResponse> getGuildVanityUrl({
    required String guildId,
  }) async => const GuildVanityUrlResponse(code: _code, uses: 3);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Modality extends InputModalityNotifier {
  _Modality({required this.touch});

  final bool touch;

  @override
  bool build() => touch;
}

Widget _app(
  Widget child, {
  bool streaming = true,
  bool hideInviteLinks = true,
  List<Override> overrides = const <Override>[],
}) => pumpFluxerApp(
  overrides: <Override>[
    streamerModeProvider.overrideWith(
      () => _Streamer(
        StreamerModeState(
          manualEnabled: streaming,
          hideInviteLinks: hideInviteLinks,
        ),
      ),
    ),
    ...overrides,
  ],
  child: Scaffold(body: child),
);

/// Everything a viewer could read: drawn text, fields, tooltips and the words a
/// screen reader speaks.
String _visible(WidgetTester tester) => <String>[
  ...renderedTextContents(tester),
  for (final Tooltip tooltip in tester.widgetList<Tooltip>(
    find.byType(Tooltip, skipOffstage: false),
  ))
    tooltip.message ?? '',
  for (final EditableText field in tester.widgetList<EditableText>(
    find.byType(EditableText),
  ))
    if (!field.obscureText) field.controller.text,
  tester.binding.rootPipelineOwner.semanticsOwner?.rootSemanticsNode
          ?.toStringDeep() ??
      '',
].join('\n');

Future<List<String>> _recordCopies(WidgetTester tester) async {
  final List<String> copied = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (MethodCall call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add(
          (call.arguments as Map<Object?, Object?>)['text']! as String,
        );
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  return copied;
}

void main() {
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);

  group('the invite list', () {
    for (final (String, bool, bool) c in <(String, bool, bool)>[
      ('phone', true, true),
      ('wide touch', false, true),
      ('desktop pointer', false, false),
    ]) {
      testWidgets('hides the code and still copies it: ${c.$1}', (
        WidgetTester tester,
      ) async {
        tester.view.physicalSize = const Size(1400, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        int copies = 0;
        Future<void> pump({
          required bool streaming,
          bool hideInviteLinks = true,
        }) async {
          await tester.pumpWidget(
            _app(
              GuildInvitesListItem(
                entry: _entry,
                l10n: testL10n,
                showCreatedDate: false,
                isMobile: c.$2,
                categoryName: null,
                onCopy: () => copies++,
                onRevoke: () {},
              ),
              streaming: streaming,
              hideInviteLinks: hideInviteLinks,
              overrides: <Override>[
                inputModalityProvider.overrideWith(
                  () => _Modality(touch: c.$3),
                ),
              ],
            ),
          );
          await tester.pump();
        }

        await pump(streaming: false);
        expect(_visible(tester), contains(_code));
        await tester.pumpWidget(const SizedBox.shrink());
        await pump(streaming: true, hideInviteLinks: false);
        expect(_visible(tester), contains(_code));
        await tester.pumpWidget(const SizedBox.shrink());
        await pump(streaming: true);
        expect(_visible(tester), isNot(contains(_code)));

        if (!c.$2) {
          await tester.tap(
            find.bySemanticsLabel(testL10n.guildSettingsInvitesCopyLink).first,
            warnIfMissed: false,
          );
          expect(copies, 1);
        }
      });
    }
  });

  testWidgets('the channel invite sheet is not titled with the code', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final List<String> copied = await _recordCopies(tester);
    await tester.pumpWidget(
      _app(
        ChannelInvitesWidget(
          channel: const Channel(id: 'c1', guildId: 'g1', name: 'general'),
          permissions: Permission.createInstantInvite.value,
        ),
        overrides: <Override>[
          channelInvitesProvider('c1').overrideWith(_ChannelInvites.new),
        ],
      ),
    );
    await pumpFluxerFrames(tester);
    await tester.tap(find.byType(GuildInvitesListItem));
    await pumpFluxerFrames(tester);
    expect(find.text(testL10n.channelSettingsCopyInviteCode), findsOneWidget);
    expect(_visible(tester), isNot(contains(_code)));

    await tester.tap(find.text(testL10n.channelSettingsCopyInviteCode));
    await pumpFluxerFrames(tester);
    expect(copied, <String>[_code]);
  });

  testWidgets('the group invite list hides the link and still copies it', (
    WidgetTester tester,
  ) async {
    final List<String> copied = await _recordCopies(tester);
    await tester.pumpWidget(
      _app(
        GroupDmInvitesContent(
          dm: DmConversation(
            id: 'dm1',
            type: 3,
            recipientId: '',
            recipientName: 'Squad',
            lastMessage: '',
            lastMessageTime: DateTime(2026),
            ownerId: kTestAccountUserId,
          ),
        ),
        overrides: <Override>[
          groupDmInvitesProvider('dm1').overrideWith(_GroupDmInvites.new),
        ],
      ),
    );
    await pumpFluxerFrames(tester);
    expect(find.text(testL10n.guildSettingsInvitesCopyLink), findsOneWidget);
    expect(_visible(tester), isNot(contains(_code)));

    await tester.tap(find.text(testL10n.guildSettingsInvitesCopyLink));
    await tester.pump();
    expect(copied.single, endsWith('/$_code'));
  });

  group('a message', () {
    final Map<String, String> messages = <String, String>{
      'a link': 'join https://fluxer.gg/$_code now',
      'a labelled link': 'join [here](https://fluxer.gg/$_code) now',
      'a link to this server': 'join ${InstanceEndpoints.invite}/$_code now',
      'a link to any server': 'join https://party.example/invite/$_code now',
      'an app link': 'join fluxer://invite/$_code now',
      'a link in code': 'join `https://fluxer.gg/$_code` now',
      'a link without https': 'join fluxer.gg/$_code now',
      'a label that is the link':
          'join [https://fluxer.gg/$_code](https://fluxer.gg/$_code) now',
      // Drawn as its source, since the label names another address.
      'a misleading label':
          'join [https://example.com](https://fluxer.gg/$_code) now',
    };
    for (final MapEntry<String, String> message in messages.entries) {
      testWidgets('hides ${message.key}', (WidgetTester tester) async {
        await tester.pumpWidget(
          _app(
            MessageMarkdown(data: message.value, baseStyle: const TextStyle()),
          ),
        );
        await tester.pump();
        final String visible = _visible(tester);
        expect(visible, contains('join '));
        expect(visible, contains(' now'));
        expect(visible, isNot(contains(_code)));
        expect(visible, contains('Invite link hidden'));
      });
    }

    testWidgets('shows other links', (WidgetTester tester) async {
      await tester.pumpWidget(
        _app(
          const MessageMarkdown(
            data: 'see https://example.com/page',
            baseStyle: TextStyle(),
          ),
        ),
      );
      await tester.pump();
      expect(_visible(tester), contains('https://example.com/page'));
    });

    testWidgets('shows invites while not streaming', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const MessageMarkdown(
            data: 'https://fluxer.gg/$_code',
            baseStyle: TextStyle(),
          ),
          streaming: false,
        ),
      );
      await tester.pump();
      expect(_visible(tester), contains(_code));
    });
  });

  testWidgets('an invite card does not show where it leads', (
    WidgetTester tester,
  ) async {
    int asked = 0;
    await tester.pumpWidget(
      _app(
        const EmbedInvite(code: _code),
        overrides: <Override>[
          inviteEmbedProvider(_code).overrideWith((_) {
            asked++;
            return Future<InviteEmbedState>.value(InviteEmbedNotFound());
          }),
        ],
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(asked, 0);
    expect(find.text(testL10n.embedInviteUnknownTitle), findsNothing);
    expect(find.text('Invite hidden'), findsOneWidget);
  });

  testWidgets('the add friends window hides the link and still copies it', (
    WidgetTester tester,
  ) async {
    final List<String> copied = await _recordCopies(tester);
    final ScrollController scrollController = ScrollController();
    addTearDown(scrollController.dispose);
    for (final bool streaming in <bool>[false, true]) {
      final ProviderContainer container = ProviderContainer();
      addTearDown(container.dispose);
      final AddFriendsToGroupController controller =
          AddFriendsToGroupController(
            container: container,
            channelId: 'dm1',
            dm: DmConversation(
              id: 'dm1',
              type: 3,
              recipientId: '',
              recipientName: 'Squad',
              lastMessage: '',
              lastMessageTime: DateTime(2026),
            ),
          )..inviteLink = 'https://fluxer.gg/$_code';
      addTearDown(controller.dispose);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        _app(
          AddFriendsToGroupBody(
            controller: controller,
            scrollController: scrollController,
          ),
          streaming: streaming,
          overrides: <Override>[
            friendsListProvider.overrideWith(
              (_) => Stream<List<Friend>>.value(const <Friend>[]),
            ),
          ],
        ),
      );
      await pumpFluxerFrames(tester);
      expect(_visible(tester).contains(_code), !streaming);
    }

    await tester.tap(find.text(testL10n.channelDetailsCopyLink));
    await pumpFluxerFrames(tester);
    expect(copied, <String>['https://fluxer.gg/$_code']);
  });

  testWidgets('the custom invite link is hidden in the settings', (
    WidgetTester tester,
  ) async {
    for (final bool streaming in <bool>[false, true]) {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        _app(
          const GuildVanityUrlSection(guildId: 'g1'),
          streaming: streaming,
          overrides: <Override>[
            fluxerClientProvider.overrideWithValue(_VanityClient()),
            guildSettingsPermissionsProvider(
              'g1',
            ).overrideWithValue(Permission.manageGuild.value),
            guildByIdProvider('g1').overrideWith(
              (_) => Future<Guild?>.value(
                const Guild(
                  id: 'g1',
                  name: 'Guild',
                  features: <String>[GuildFeatures.vanityUrl],
                ),
              ),
            ),
          ],
        ),
      );
      await pumpFluxerFrames(tester);
      final String visible = _visible(tester);
      expect(visible, contains(testL10n.guildVanityUrlUses(3)));
      expect(visible.contains(_code), !streaming);
    }
  });

  testWidgets('the activity log hides invites', (WidgetTester tester) async {
    for (final GuildAuditLogEntry entry in const <GuildAuditLogEntry>[
      GuildAuditLogEntry(
        id: 'created',
        actionType: AuditLogActionType.inviteCreate,
        userId: 'u1',
        changes: <GuildAuditLogChange>[
          GuildAuditLogChange(key: 'code', newValue: _code),
        ],
      ),
      GuildAuditLogEntry(
        id: 'deleted',
        actionType: AuditLogActionType.inviteDelete,
        userId: 'u1',
        targetId: _code,
        reason: 'leaked https://fluxer.gg/$_code',
      ),
      GuildAuditLogEntry(
        id: 'updated',
        actionType: AuditLogActionType.guildUpdate,
        userId: 'u1',
        changes: <GuildAuditLogChange>[
          GuildAuditLogChange(key: 'vanity_url_code', newValue: _code),
        ],
      ),
      GuildAuditLogEntry(
        id: 'topic',
        actionType: AuditLogActionType.channelUpdate,
        userId: 'u1',
        changes: <GuildAuditLogChange>[
          GuildAuditLogChange(
            key: 'topic',
            newValue: 'join https://fluxer.gg/$_code',
          ),
        ],
      ),
    ]) {
      for (final bool streaming in <bool>[false, true]) {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpWidget(
          _app(
            SingleChildScrollView(
              child: GuildAuditLogEntryCard(
                entry: entry,
                actorName: 'Ana',
                actorAvatarUrl: null,
                isExpanded: true,
                onToggle: () {},
                l10n: testL10n,
                locale: 'en',
                use12Hour: false,
                channelNames: const <String, String>{},
                channelsById: const <String, Channel>{},
                roleNames: const <String, String>{},
                userNames: const <String, String>{'u1': 'Ana'},
              ),
            ),
            streaming: streaming,
          ),
        );
        await tester.pump();
        final String visible = _visible(tester);
        expect(visible, contains('Ana'), reason: entry.id);
        expect(visible.contains(_code), !streaming, reason: entry.id);
      }
    }
  });

  testWidgets('a custom status hides its invite', (WidgetTester tester) async {
    for (final bool streaming in <bool>[false, true]) {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        _app(
          CustomStatusDisplay(
            stored: jsonEncode(<String, Object?>{
              'text': 'join https://fluxer.gg/$_code',
            }),
          ),
          streaming: streaming,
        ),
      );
      await tester.pump();
      final String visible = _visible(tester);
      expect(visible, contains('join '));
      expect(visible.contains(_code), !streaming);
    }
  });
}
