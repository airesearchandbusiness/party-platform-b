import 'dart:ui' show Tristate;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_settings.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeGatewayReady;
import 'support/squad_alert_fakes.dart';

Friend _friend(
  String id,
  String name, {
  FriendStatus status = FriendStatus.accepted,
}) => Friend(
  id: id,
  globalName: name,
  username: name.toLowerCase(),
  friendStatus: status,
);

final List<Friend> _friends = <Friend>[
  _friend(kAda, 'Ada'),
  _friend(kSam, 'Sam'),
  _friend('blocked', 'Mallory', status: FriendStatus.blocked),
];

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  Stream<List<Friend>> Function()? friends,
  SquadWatchList watch = SquadWatchList.empty,
  Channel? channel,
  bool ready = true,
  Size size = const Size(1400, 1600),
  double textScale = 1,
}) async {
  useExampleGamingSections(
    entries: const <PartySettingsEntry>[kSquadAlertsSettingsEntry],
  );
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      retry: (_, _) => null,
      overrides: <Override>[
        inputModalityOverride(touch: false),
        gatewayReadyProvider.overrideWith(
          () => FakeGatewayReady(initial: ready),
        ),
        friendsListProvider.overrideWith(
          (Ref ref) => friends?.call() ?? Stream<List<Friend>>.value(_friends),
        ),
        channelByIdProvider(
          kSquadId,
        ).overrideWith((Ref ref) => Stream<Channel?>.value(channel)),
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(size: size, textScaler: TextScaler.linear(textScale)),
          child: const Scaffold(body: PartyGamingSettingsPage()),
        ),
      ),
    ),
  );
  final ProviderContainer c = ProviderScope.containerOf(
    tester.element(find.byType(PartyGamingSettingsPage)),
  );
  final SquadWatchListNotifier notifier = c.read(
    squadWatchListProvider.notifier,
  );
  for (final SquadWatchedPerson p in watch.people) {
    notifier.edit(SquadWatchAddPerson(p));
  }
  for (final SquadWatchedChannel ch in watch.channels) {
    notifier.edit(SquadWatchAddChannel(ch));
  }
  await tester.pumpAndSettle();
  return c;
}

Finder _add(String id) => find.byKey(ValueKey<String>('squad-add-$id'));
Finder _remove(String name) =>
    find.bySemanticsLabel(testL10n.partySquadAlertRemoveLabel(name));

List<String> _people(ProviderContainer c) => <String>[
  for (final SquadWatchedPerson p in c.read(squadWatchListProvider).people)
    p.userId,
];

/// Whether focus is on what [finder] finds.
bool _focusIn(Finder finder) {
  final BuildContext? context = FocusManager.instance.primaryFocus?.context;
  final Element wanted = finder.evaluate().first;
  bool found = context == wanted;
  context?.visitAncestorElements((Element e) {
    found = found || e == wanted;
    return !found;
  });
  return found;
}

void main() {
  const SquadWatchList all = SquadWatchList(
    people: <SquadWatchedPerson>[kAdaPerson, kSamPerson],
    channels: <SquadWatchedChannel>[kSquadChannel],
  );
  const Channel squad = Channel(
    id: kSquadId,
    guildId: kGuildId,
    name: 'raid-room',
    type: ChannelType.guildVoice,
  );

  test('registered after the quick messages, on desktop only', () {
    final int quickMessages = partyGamingSettingsRegistry.indexOf(
      kQuickMessagesSettingsEntry,
    );
    expect(
      partyGamingSettingsRegistry.indexOf(kSquadAlertsSettingsEntry),
      quickMessages + 1,
    );
    expect(kSquadAlertsSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kSquadAlertsSettingsEntry.settings, <PartySetting<Object?>>[
      kSquadAlertsEnabled,
      kSquadAlertsInGameMode,
    ]);
  });

  testWidgets('adds a friend from the filtered list', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester);
    expect(_add(kAda), findsOneWidget);
    expect(_add('blocked'), findsNothing);
    expect(
      find.text(testL10n.partySquadAlertCounts(0, 25, 0, 10)),
      findsOneWidget,
    );

    await tester.enterText(find.byType(EditableText), 'sa');
    await tester.pump();
    expect(_add(kAda), findsNothing);
    await tester.tap(_add(kSam));
    await tester.pumpAndSettle();
    expect(_people(c), <String>[kSam]);
    expect(_add(kSam), findsNothing);
    expect(_add(kAda), findsOneWidget, reason: 'the field is empty again');
    expect(_focusIn(find.byType(FluxerInput)), isTrue);

    await tester.enterText(find.byType(EditableText), 'nobody');
    await tester.pump();
    expect(find.text(testL10n.partySquadAlertFriendsNoMatch), findsOneWidget);
  });

  testWidgets('adding while the alerts are off turns them on and says so', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester);
    c.read(partySettingProvider(kSquadAlertsEnabled).notifier).set(false);
    await tester.pumpAndSettle();
    await tester.tap(_add(kAda));
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kSquadAlertsEnabled)), isTrue);
    expect(
      find.text(testL10n.partySquadAlertAddedPersonSwitchedOn('Ada')),
      findsOneWidget,
    );

    await tester.tap(_add(kSam));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partySquadAlertListAdded('Sam')), findsOneWidget);
  });

  testWidgets('offers eight friends at most', (WidgetTester tester) async {
    await _pump(
      tester,
      friends: () => Stream<List<Friend>>.value(<Friend>[
        for (int i = 0; i < 20; i++) _friend('f$i', 'Friend $i'),
      ]),
    );
    expect(
      find.byWidgetPredicate(
        (Widget w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('squad-add-'),
      ),
      findsNWidgets(kSquadFriendSuggestionsMax),
    );
  });

  testWidgets('a full list says so in a live region', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(
      tester,
      watch: SquadWatchList(
        people: <SquadWatchedPerson>[
          for (int i = 0; i < kSquadWatchPeopleMax; i++)
            SquadWatchedPerson(userId: 'u$i', name: 'U$i'),
        ],
      ),
    );
    await tester.tap(_add(kAda));
    await tester.pumpAndSettle();
    final Finder reason = find.text(testL10n.partySquadAlertPeopleFull(25));
    expect(reason, findsOneWidget);
    expect(
      find.ancestor(
        of: reason,
        matching: find.byWidgetPredicate(
          (Widget w) => w is Semantics && (w.properties.liveRegion ?? false),
        ),
      ),
      findsOneWidget,
    );
    expect(_people(c), hasLength(kSquadWatchPeopleMax));
  });

  testWidgets('loading, error with retry, and no friends', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      ready: false,
      friends: () => Stream<List<Friend>>.value(const <Friend>[]),
    );
    expect(find.text(testL10n.partySquadAlertFriendsLoading), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    int reads = 0;
    await _pump(
      tester,
      friends: () => ++reads == 1
          ? Stream<List<Friend>>.error(StateError('disk'))
          : Stream<List<Friend>>.value(const <Friend>[]),
    );
    expect(find.text(testL10n.partySquadAlertFriendsError), findsOneWidget);
    await tester.tap(find.widgetWithText(FluxerButton, testL10n.retry));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partySquadAlertFriendsNone), findsOneWidget);
  });

  testWidgets('says who is no longer a friend and which channel is gone', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      watch: all,
      friends: () => Stream<List<Friend>>.value(<Friend>[_friends.first]),
    );
    expect(find.text(testL10n.partySquadAlertNoLongerFriend), findsOneWidget);
    expect(find.text(testL10n.partySquadAlertChannelMissing), findsOneWidget);
    expect(find.text('#squad'), findsOneWidget);
    expect(find.text(testL10n.partySquadAlertFriendsAllAdded), findsOneWidget);
  });

  testWidgets('keyboard: Remove works and focus moves on', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer c = await _pump(tester, watch: all, channel: squad);
    expect(find.text('#raid-room'), findsOneWidget);
    expect(
      tester.getSemantics(_remove('Ada')).flagsCollection.isButton,
      isTrue,
    );

    // The first one in the row: the button's tooltip has the same label.
    Tristate focusedForReaders(String id, String name) => tester
        .getSemantics(
          find
              .descendant(
                of: find.byKey(ValueKey<String>('squad-watch-$id')),
                matching: _remove(name),
              )
              .first,
        )
        .flagsCollection
        .isFocused;

    // Tab from the field to the first Remove button.
    await tester.tap(find.byType(EditableText));
    await tester.pump();
    for (int i = 0; i < 20 && !_focusIn(_remove('Ada')); i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(_focusIn(_remove('Ada')), isTrue);
    expect(focusedForReaders(kAda, 'Ada'), Tristate.isTrue);
    expect(focusedForReaders(kSam, 'Sam'), Tristate.isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_people(c), <String>[kSam]);
    expect(_focusIn(_remove('Sam')), isTrue);
    expect(focusedForReaders(kSam, 'Sam'), Tristate.isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_focusIn(_remove('#raid-room')), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(c.read(squadWatchListProvider).isEmpty, isTrue);
    expect(_focusIn(find.byType(FluxerInput)), isTrue);
    semantics.dispose();
  });

  testWidgets('fits 400 px with 150% text', (WidgetTester tester) async {
    await _pump(
      tester,
      size: const Size(400, 3000),
      textScale: 1.5,
      watch: SquadWatchList(
        people: <SquadWatchedPerson>[
          SquadWatchedPerson(userId: 'w', name: 'W' * 60),
          kSamPerson,
        ],
        channels: const <SquadWatchedChannel>[
          SquadWatchedChannel(
            guildId: kGuildId,
            channelId: kSquadId,
            name: 'a-really-long-channel-name-for-the-whole-friday-raid-squad',
            guildName: 'A server with a name that needs more than one line',
          ),
        ],
      ),
      friends: () => Stream<List<Friend>>.value(<Friend>[
        _friend('x', 'M' * 60),
        for (int i = 0; i < 10; i++) _friend('f$i', 'Friend number $i'),
      ]),
    );
    expect(tester.takeException(), isNull);
    expect(_remove('Sam'), findsOneWidget);
  });

  testWidgets('reset turns the switches back and keeps the list', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, watch: all, channel: squad);
    c.read(partySettingProvider(kSquadAlertsEnabled).notifier).set(false);
    c.read(partySettingProvider(kSquadAlertsInGameMode).notifier).set(true);
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(FluxerButton, testL10n.partySettingsResetButton),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(
        FluxerButton,
        testL10n.partySettingsResetConfirmAction,
      ),
    );
    await tester.pumpAndSettle();
    expect(c.read(partySettingProvider(kSquadAlertsEnabled)), isTrue);
    expect(c.read(partySettingProvider(kSquadAlertsInGameMode)), isFalse);
    expect(c.read(squadWatchListProvider), all);
  });
}
