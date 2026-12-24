import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/domain/user_menu_target.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/identity.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_settings.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/sidebar_harness.dart';
import 'support/squad_alert_fakes.dart';

UserMenuState _state({
  FriendStatus? relationship = FriendStatus.accepted,
  bool bot = false,
  bool system = false,
  bool self = false,
}) => UserMenuState(
  target: UserMenuTarget(
    user: UserPartialResponse(
      id: kAda,
      username: 'ada_1',
      discriminator: '0001',
      globalName: 'Ada',
      avatar: null,
      avatarColor: null,
      flags: 0,
      bot: bot,
      system: system,
    ),
  ),
  isSelf: self,
  relationship: relationship == null
      ? null
      : Friend(
          id: kAda,
          username: 'ada_1',
          globalName: 'Ada',
          friendStatus: relationship,
        ),
  canMention: false,
  developerMode: false,
  directMessagesDisabled: false,
  inviteCandidates: const [],
  // The server nickname of wherever the menu was opened.
  displayName: 'Raid Healer',
  tag: 'ada_1#0001',
  avatarUrl: null,
);

/// The toast on screen, once it has taken over from the one before.
Future<String> _toast(WidgetTester tester, ProviderContainer c) async {
  await tester.pump(const Duration(seconds: 1));
  return c
      .read(toastProvider)
      .singleWhere((ToastEntry e) => e.isVisible)
      .toast
      .message;
}

void _usePlatform(PartySettingsPlatform platform) {
  debugPartySettingsPlatformOverride = platform;
  addTearDown(() => debugPartySettingsPlatformOverride = null);
}

void main() {
  final Finder personItem = find.widgetWithText(
    FluxerMenuCheckboxItem,
    testL10n.partySquadAlertMenuPerson,
  );
  final Finder channelItem = find.widgetWithText(
    FluxerMenuCheckboxItem,
    testL10n.partySquadAlertMenuChannel,
  );

  group('a person', () {
    late int closed;

    Future<ProviderContainer> pump(
      WidgetTester tester,
      UserMenuState state, {
      SquadWatchList watch = SquadWatchList.empty,
    }) async {
      closed = 0;
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          ],
          child: Scaffold(
            body: Consumer(
              builder: (BuildContext context, WidgetRef ref, _) {
                ref.watch(squadWatchListProvider);
                return Column(
                  children: buildUserIdentityItems(
                    UserMenuScope(
                      hostContext: context,
                      ref: ref,
                      close: () => closed++,
                      l10n: testL10n,
                      state: state,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
      final ProviderContainer c = ProviderScope.containerOf(
        tester.element(find.byType(Scaffold)),
      );
      for (final SquadWatchedPerson p in watch.people) {
        c.read(squadWatchListProvider.notifier).edit(SquadWatchAddPerson(p));
      }
      await tester.pump();
      return c;
    }

    testWidgets('a friend is added, then removed', (WidgetTester tester) async {
      _usePlatform(PartySettingsPlatform.desktop);
      final ProviderContainer c = await pump(tester, _state());
      expect(
        tester.widget<FluxerMenuCheckboxItem>(personItem).isChecked,
        false,
      );
      await tester.tap(personItem);
      await tester.pump();
      expect(closed, 1);
      // Their own name, not the nickname of one server.
      expect(c.read(squadWatchListProvider).people, <SquadWatchedPerson>[
        kAdaPerson,
      ]);
      expect(
        await _toast(tester, c),
        testL10n.partySquadAlertAddedPerson('Ada'),
      );

      expect(tester.widget<FluxerMenuCheckboxItem>(personItem).isChecked, true);
      await tester.tap(personItem);
      await tester.pump();
      expect(c.read(squadWatchListProvider).isEmpty, isTrue);
      expect(
        await _toast(tester, c),
        testL10n.partySquadAlertRemovedPerson('Ada'),
      );
      await releaseTestWidgetTree(tester);
    });

    testWidgets('adding turns the switch on and says so; removing does not', (
      WidgetTester tester,
    ) async {
      _usePlatform(PartySettingsPlatform.desktop);
      final ProviderContainer c = await pump(tester, _state());
      final enabled = partySettingProvider(kSquadAlertsEnabled);
      c.read(enabled.notifier).set(false);
      await tester.tap(personItem);
      await tester.pump();
      expect(c.read(enabled), isTrue);
      expect(
        await _toast(tester, c),
        testL10n.partySquadAlertAddedPersonSwitchedOn('Ada'),
      );

      c.read(enabled.notifier).set(false);
      await tester.tap(personItem);
      await tester.pump();
      expect(c.read(squadWatchListProvider).isEmpty, isTrue);
      expect(c.read(enabled), isFalse);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('a full list says why nothing was added', (
      WidgetTester tester,
    ) async {
      _usePlatform(PartySettingsPlatform.desktop);
      final ProviderContainer c = await pump(
        tester,
        _state(),
        watch: SquadWatchList(
          people: <SquadWatchedPerson>[
            for (int i = 0; i < kSquadWatchPeopleMax; i++)
              SquadWatchedPerson(userId: 'u$i', name: 'U$i'),
          ],
        ),
      );
      await tester.tap(personItem);
      await tester.pump();
      expect(c.read(squadWatchListProvider).watchesPerson(kAda), isFalse);
      expect(
        await _toast(tester, c),
        testL10n.partySquadAlertPeopleFull(kSquadWatchPeopleMax),
      );
      await releaseTestWidgetTree(tester);
    });

    final Map<String, UserMenuState> hidden = <String, UserMenuState>{
      'a stranger': _state(relationship: null),
      'a pending request': _state(relationship: FriendStatus.pendingIncoming),
      'a blocked person': _state(relationship: FriendStatus.blocked),
      'a bot': _state(bot: true),
      'the system user': _state(system: true),
      'the player': _state(self: true),
    };
    for (final MapEntry<String, UserMenuState>(key: name, value: state)
        in hidden.entries) {
      testWidgets('$name has no item, unless watched already', (
        WidgetTester tester,
      ) async {
        _usePlatform(PartySettingsPlatform.desktop);
        final ProviderContainer c = await pump(tester, state);
        expect(personItem, findsNothing);

        c
            .read(squadWatchListProvider.notifier)
            .edit(const SquadWatchAddPerson(kAdaPerson));
        await tester.pump();
        await tester.tap(personItem);
        await tester.pump();
        expect(c.read(squadWatchListProvider).isEmpty, isTrue);
        await releaseTestWidgetTree(tester);
      });
    }

    testWidgets('no item on a phone', (WidgetTester tester) async {
      _usePlatform(PartySettingsPlatform.mobile);
      await pump(tester, _state());
      expect(personItem, findsNothing);
      await releaseTestWidgetTree(tester);
    });
  });

  group('a channel, in the real sidebar', () {
    Future<void> rightClick(WidgetTester tester, String name) async {
      await tester.tap(
        find.text(name),
        buttons: kSecondaryMouseButton,
        kind: PointerDeviceKind.mouse,
      );
      await pumpFluxerFrames(tester);
    }

    testWidgets('a voice channel is added and removed', (
      WidgetTester tester,
    ) async {
      _usePlatform(PartySettingsPlatform.desktop);
      final ProviderContainer c = await pumpSquadSidebar(tester);
      await rightClick(tester, kSidebarVoice);
      expect(
        tester.widget<FluxerMenuCheckboxItem>(channelItem).isChecked,
        isFalse,
      );
      await tester.tap(channelItem);
      await pumpFluxerFrames(tester);
      expect(channelItem, findsNothing, reason: 'the menu closed');
      expect(c.read(squadWatchListProvider).channels, <SquadWatchedChannel>[
        const SquadWatchedChannel(
          guildId: kGuildId,
          channelId: kSidebarVoiceId,
          name: kSidebarVoice,
          guildName: 'Night Raid',
        ),
      ]);

      await rightClick(tester, kSidebarVoice);
      expect(
        tester.widget<FluxerMenuCheckboxItem>(channelItem).isChecked,
        isTrue,
      );
      await tester.tap(channelItem);
      await pumpFluxerFrames(tester);
      expect(c.read(squadWatchListProvider).isEmpty, isTrue);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('a text channel has no item', (WidgetTester tester) async {
      _usePlatform(PartySettingsPlatform.desktop);
      await pumpSquadSidebar(tester);
      await rightClick(tester, kSidebarText);
      expect(find.byType(FluxerDesktopMenuPanel), findsOneWidget);
      expect(channelItem, findsNothing);
      await releaseTestWidgetTree(tester);
    });
  });
}
