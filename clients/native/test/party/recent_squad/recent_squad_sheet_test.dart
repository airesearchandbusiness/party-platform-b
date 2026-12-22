import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/dm/data/dm_repository.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/guilds/data/guild_user_settings_repository.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_actions.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_binding.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_call.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_sheet.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_view.dart';
import 'package:go_router/go_router.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import '../voice_rejoin/support/rejoin_fakes.dart'
    show FakeGatewayReady, FakeVoiceSession;
import 'support/recent_squad_fakes.dart';

const Size _desktop = Size(1280, 800);
const Size _phone = Size(400, 800);
const String _dmPage = 'conversation dm-1';

/// Who the player shares a call with, for the "In your call now" text.
final NotifierProvider<_CallRoster, RecentSquadRoster?> _callRosterProvider =
    NotifierProvider<_CallRoster, RecentSquadRoster?>(_CallRoster.new);

class _CallRoster extends Notifier<RecentSquadRoster?> {
  @override
  RecentSquadRoster? build() => null;

  // ignore: use_setters_to_change_properties, a call reads better here
  void set(RecentSquadRoster? roster) => state = roster;
}

class _DmRepository extends DmRepository {
  _DmRepository(super._client, super._db, super._guildUserSettingsRepository);

  @override
  Future<String> ensureDmChannel(String userId) async => 'dm-1';
}

class _Harness {
  _Harness(this.tester);

  final WidgetTester tester;
  final FakeFriendRepository friends = FakeFriendRepository();
  final RecordingToast toasts = RecordingToast();
  final FakeInviteSender sender = FakeInviteSender();
  final FakeClock clock = FakeClock();
  late final ProviderContainer container;

  Future<void> open({
    List<String> people = const <String>['Kestrel', 'Bram', 'Cleo'],
    List<Friend> relationships = const <Friend>[],
    Size size = _desktop,
    double textScale = 1,
    TextDirection direction = TextDirection.ltr,
    bool ready = true,
    StateError? listError,
    RecentSquadInviteTarget? target,
    bool openList = true,
    String? channelName,
    String? guildName,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    friends.listError = listError;
    final FluxerDatabase database = openTestDatabase();
    final GoRouter router = GoRouter(
      navigatorKey: rootNavigatorKey,
      routes: <RouteBase>[
        // Like the app's shell: it stays when the page inside it changes,
        // and so does whatever is open above it.
        ShellRoute(
          builder: (BuildContext context, GoRouterState state, Widget child) =>
              child,
          routes: <RouteBase>[
            GoRoute(
              path: '/',
              builder: (BuildContext context, GoRouterState state) => Scaffold(
                body: Center(
                  child: TextButton(
                    onPressed: () => unawaited(showPartyRecentSquad(context)),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
            GoRoute(
              path: '/channels/@me/:channelId',
              builder: (BuildContext context, GoRouterState state) => Scaffold(
                body: Text('conversation ${state.pathParameters['channelId']}'),
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: coreTestProviderOverrides(
          database: database,
          extra: <Override>[
            inputModalityOverride(touch: size.width < 600),
            recentSquadClockProvider.overrideWithValue(clock.call),
            fluxerRouterProvider.overrideWithValue(router),
            friendRepositoryProvider.overrideWithValue(friends),
            toastProvider.overrideWith(() => toasts),
            voiceSessionProvider.overrideWith(
              () => FakeVoiceSession(
                target == null
                    ? const VoiceSessionState()
                    : VoiceSessionState(
                        isConnected: true,
                        guildId: target.guildId,
                        channelId: target.channelId,
                      ),
              ),
            ),
            gatewayReadyProvider.overrideWith(
              () => FakeGatewayReady(initial: ready),
            ),
            recentSquadRosterProvider.overrideWith(
              (Ref ref) => ref.watch(_callRosterProvider),
            ),
            recentSquadInviteTargetProvider.overrideWith((Ref ref) => target),
            recentSquadInviteSenderProvider.overrideWithValue(sender),
            dmRepositoryProvider.overrideWith(
              (Ref ref) => _DmRepository(
                ref.watch(fluxerClientProvider),
                database,
                ref.watch(guildUserSettingsRepositoryProvider),
              ),
            ),
            matureContentGateReasonProvider('dm-1').overrideWith(
              (Ref ref) => Future<MatureContentGateReason>.value(
                MatureContentGateReason.none,
              ),
            ),
          ],
        ),
        child: MaterialApp.router(
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          routerConfig: router,
          builder: (BuildContext context, Widget? child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              disableAnimations: true,
              textScaler: TextScaler.linear(textScale),
            ),
            child: Directionality(textDirection: direction, child: child!),
          ),
        ),
      ),
    );
    container = ProviderScope.containerOf(tester.element(find.text('open')));
    storeEntries(container, <RecentSquadEntry>[
      for (final (int index, String name) in people.indexed)
        entryOf(
          'id-$index',
          name: name,
          lastAtMs: kStart - (index + 1) * kHour,
          togetherMs: 42 * kMinute,
        ),
    ], userId: kTestAccountUserId);
    if (channelName != null && guildName != null) {
      await database.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: kChannel,
          guildId: kGuild,
          name: channelName,
          type: const Value<int>(2),
        ),
      );
      await database.guildDao.upsertServer(
        ServersCompanion.insert(id: kGuild, name: guildName),
      );
    }
    if (openList) {
      await tester.tap(find.text('open'));
      await settleList();
    }
    if (relationships.isNotEmpty) {
      friends.updates.add(relationships);
      await settleList();
    }
  }

  /// A spinner never settles, so a fixed number of frames.
  Future<void> settleList() async {
    for (int i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  /// What the binding does when the roster changes.
  void inCall(List<String> userIds) {
    final RecentSquadRoster roster = rosterOf(
      userIds,
      accountId: kTestAccountUserId,
      names: const <String, String>{'id-1': 'Bram', 'id-2': 'Cleo'},
    );
    container.read(_callRosterProvider.notifier).set(roster);
    controllerOf(container).observe(roster);
  }

  Future<void> press(LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await settleList();
  }

  Future<void> close() async {
    await releaseTestWidgetTree(tester);
    await tester.pump(const Duration(seconds: 1));
  }

  /// The person whose row holds focus.
  String? get focusedRow {
    String? id;
    primaryFocus?.context?.visitAncestorElements((Element element) {
      if (element.widget.key case ValueKey<String>(
        :final String value,
      ) when value.startsWith('id-')) {
        id = value;
        return false;
      }
      return true;
    });
    return id;
  }

  bool get focusIsOnRow => primaryFocus?.debugLabel == 'RecentSquadRow';

  FocusNode rowNode(String name) =>
      Focus.of(tester.element(find.text(name)), scopeOk: true);

  Future<void> openMenu(String name) async {
    await tester.tap(button(testL10n.partyRecentSquadMoreLabel(name)));
    await settleList();
  }
}

Finder button(String semanticLabel) => find.byWidgetPredicate(
  (Widget w) => w is FluxerButton && w.semanticLabel == semanticLabel,
);

/// The app's own font: the letters of the test font are about twice as wide,
/// which says nothing about what fits.
Future<void> _loadAppFont() async {
  final FontLoader loader = FontLoader(FluxerFonts.sans);
  for (final String style in <String>['Regular', 'Medium', 'SemiBold']) {
    final Uint8List bytes = File(
      'assets/fonts/IBMPlexSans-$style.ttf',
    ).readAsBytesSync();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

List<Rect> _buttonsOf(_Harness h, List<String> names) => <Rect>[
  for (final String name in names)
    h.tester.getRect(button('Add $name as a friend')),
];

void main() {
  testWidgets('lists people with when, how long and where', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _Harness h = _Harness(tester);
    await h.open();
    expect(find.text(testL10n.partyRecentSquadTitle), findsOneWidget);
    expect(find.text('Kestrel'), findsOneWidget);
    expect(
      find.textContaining(', 42 min in a voice channel'),
      findsNWidgets(3),
    );
    expect(find.text('Only on this device. Kept for 30 days.'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        RegExp(r'^Kestrel, .+ ago, 42 min in a voice channel$'),
      ),
      findsOneWidget,
    );
    for (final String label in <String>[
      'Add Kestrel as a friend',
      'Message Kestrel',
      'More actions for Kestrel',
      'Clear the Recent squad list',
    ]) {
      expect(find.bySemanticsLabel(label), findsOneWidget, reason: label);
    }
    await h.close();
    semantics.dispose();
  });

  testWidgets('opening it counts the running call up to now', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open(people: const <String>[], openList: false);
    controllerOf(
      h.container,
    ).observe(rosterOf(<String>['now'], accountId: kTestAccountUserId));
    h.clock.advance(2 * kMinute);
    await tester.tap(find.text('open'));
    await h.settleList();
    expect(find.text('name-now'), findsOneWidget);
    expect(find.textContaining('2 min in '), findsOneWidget);
    await h.close();
  });

  testWidgets('on a phone the rows and the footer keep clear of the edges', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open(size: _phone);
    final Rect note = tester.getRect(
      find.text('Only on this device. Kept for 30 days.'),
    );
    final Rect clear = tester.getRect(button('Clear the Recent squad list'));
    final Rect avatar = tester.getRect(find.byType(FluxerAvatar).first);
    expect(note.left, 16);
    expect(avatar.left, 16);
    for (final Rect rect in <Rect>[note, clear]) {
      expect(rect.left, greaterThanOrEqualTo(16));
      expect(rect.right, lessThanOrEqualTo(_phone.width - 16));
    }
    await h.close();
  });

  for (final (:String name, :String label, :String title, :Friend? friend)
      in <({String name, String label, String title, Friend? friend})>[
        (
          name: 'friend request',
          label: 'Add Kestrel as a friend',
          title: testL10n.addFriendSendFailedTitle,
          friend: null,
        ),
        (
          name: 'accept',
          label: "Accept Kestrel's friend request",
          title: testL10n.friendAcceptFailedTitle,
          friend: friendOf('id-0', FriendStatus.pendingIncoming),
        ),
      ]) {
    testWidgets('a refused $name is shown and can be tried again', (
      WidgetTester tester,
    ) async {
      final _Harness h = _Harness(tester);
      await h.open(relationships: <Friend>[?friend]);
      h.friends.error = StateError('refused');
      await tester.tap(button(label));
      await h.settleList();
      expect(find.text(title), findsOneWidget);
      expect(h.toasts.messages, isEmpty);
      await tester.tap(find.text(testL10n.uiUnderstood));
      await h.settleList();
      expect(find.text(title), findsNothing);
      await tester.tap(button(label));
      await h.settleList();
      expect(
        <String>[...h.friends.requested, ...h.friends.accepted],
        <String>['id-0', 'id-0'],
      );
      expect(find.text(title), findsOneWidget);
      await h.close();
    });
  }

  testWidgets('a request refused after the list closed is still shown', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open();
    h.friends
      ..gate = Completer<void>()
      ..error = StateError('refused');
    await tester.tap(button('Add Kestrel as a friend'));
    await h.settleList();
    await h.press(LogicalKeyboardKey.escape);
    expect(find.byType(RecentSquadList), findsNothing);
    h.friends.gate!.complete();
    await h.settleList();
    expect(find.text(testL10n.addFriendSendFailedTitle), findsOneWidget);
    await h.close();
  });

  testWidgets('says so when there is nobody', (WidgetTester tester) async {
    final _Harness h = _Harness(tester);
    await h.open(people: const <String>[]);
    expect(find.text('Nobody yet'), findsOneWidget);
    expect(find.text(testL10n.partyRecentSquadEmptyBody), findsOneWidget);
    expect(find.text(testL10n.partyRecentSquadClear), findsNothing);
    await h.close();
  });

  testWidgets('shows nobody until the blocks are known', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open(ready: false);
    expect(find.byType(FluxerLoadingSpinner), findsOneWidget);
    expect(find.text('Kestrel'), findsNothing);
    h.friends.updates.add(<Friend>[friendOf('id-0', FriendStatus.blocked)]);
    await h.settleList();
    expect(find.text('Kestrel'), findsNothing);
    expect(find.text('Bram'), findsOneWidget);
    await h.close();
  });

  testWidgets('an error can be retried', (WidgetTester tester) async {
    final _Harness h = _Harness(tester);
    await h.open(listError: StateError('broken'));
    expect(find.text(testL10n.partyRecentSquadError), findsOneWidget);
    expect(find.text('Kestrel'), findsNothing);
    h.friends.listError = null;
    await tester.tap(find.text(testL10n.retry));
    await h.settleList();
    expect(find.text('Kestrel'), findsOneWidget);
    await h.close();
  });

  testWidgets('buttons follow the relationship', (WidgetTester tester) async {
    final _Harness h = _Harness(tester);
    await h.open(
      relationships: <Friend>[
        friendOf('id-0', FriendStatus.accepted),
        friendOf('id-1', FriendStatus.pendingIncoming),
        friendOf('id-2', FriendStatus.pendingOutgoing),
      ],
    );
    expect(find.text(testL10n.userMenuAddFriend), findsNothing);
    expect(button("Accept user-id-1's friend request"), findsNothing);
    await tester.tap(button("Accept Bram's friend request"));
    await h.settleList();
    expect(h.friends.accepted, <String>['id-1']);
    expect(
      tester
          .widget<FluxerButton>(button('Friend request sent to Cleo'))
          .onPressed,
      isNull,
    );
    await h.close();
  });

  for (final (:String name, :Size size, :double scale, :TextDirection dir)
      in <({String name, Size size, double scale, TextDirection dir})>[
        (
          name: 'a phone at 150% text',
          size: _phone,
          scale: 1.5,
          dir: TextDirection.ltr,
        ),
        (
          name: 'a phone, right to left',
          size: _phone,
          scale: 1.5,
          dir: TextDirection.rtl,
        ),
        (
          name: 'a small phone at 200% text',
          size: const Size(320, 568),
          scale: 2,
          dir: TextDirection.ltr,
        ),
        (
          name: 'a narrow window',
          size: const Size(400, 500),
          scale: 1.5,
          dir: TextDirection.ltr,
        ),
        (
          name: 'a wide window at 150% text',
          size: _desktop,
          scale: 1.5,
          dir: TextDirection.rtl,
        ),
      ]) {
    testWidgets('long names fit $name', (WidgetTester tester) async {
      final _Harness h = _Harness(tester);
      await h.open(
        people: <String>['Kestrel ' * 10, 'W' * 64, 'Bram'],
        relationships: <Friend>[friendOf('id-1', FriendStatus.pendingIncoming)],
        size: size,
        textScale: scale,
        direction: dir,
      );
      expect(tester.takeException(), isNull);
      expect(find.text('W' * 64), findsOneWidget);
      final Rect screen = Offset.zero & size;
      for (final Element e in find.byType(FluxerButton).evaluate()) {
        final Rect rect = tester.getRect(find.byWidget(e.widget));
        expect(rect.left, greaterThanOrEqualTo(screen.left));
        expect(rect.right, lessThanOrEqualTo(screen.right));
      }
      await h.close();
    });
  }

  testWidgets('buttons sit beside the name when wide, below when narrow', (
    WidgetTester tester,
  ) async {
    final _Harness wide = _Harness(tester);
    await wide.open();
    expect(
      tester.getCenter(button('Message Kestrel')).dx,
      greaterThan(tester.getRect(find.text('Kestrel')).right),
    );
    expect(
      tester.getTopLeft(button('Message Kestrel')).dy,
      lessThan(tester.getBottomLeft(find.textContaining('42 min').first).dy),
    );
    await wide.close();
  });

  testWidgets('on a phone the buttons are finger-sized and below the name', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open(size: _phone);
    final Rect message = tester.getRect(button('Message Kestrel'));
    expect(
      message.top,
      greaterThanOrEqualTo(
        tester.getRect(find.textContaining('42 min').first).bottom,
      ),
    );
    expect(message.height, greaterThanOrEqualTo(44));
    await h.close();
  });

  testWidgets('arrow keys move between people, Tab reaches the buttons', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open();
    h.rowNode('Kestrel').requestFocus();
    await h.settleList();
    expect(h.focusedRow, 'id-0');
    await h.press(LogicalKeyboardKey.arrowDown);
    expect(h.focusedRow, 'id-1');
    expect(h.focusIsOnRow, isTrue);
    await h.press(LogicalKeyboardKey.arrowUp);
    expect(h.focusedRow, 'id-0');
    await h.press(LogicalKeyboardKey.tab);
    expect(h.focusedRow, 'id-0');
    expect(h.focusIsOnRow, isFalse);
    await h.press(LogicalKeyboardKey.enter);
    expect(h.friends.requested, <String>['id-0']);
    await h.press(LogicalKeyboardKey.escape);
    expect(find.text('Kestrel'), findsNothing);
    await h.close();
  });

  testWidgets('focus goes to the row while a request runs', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open();
    h.friends.gate = Completer<void>();
    // Someone else had focus before, so that merely falling back to the
    // previous focus is not enough.
    h.rowNode('Bram').requestFocus();
    await h.settleList();
    Focus.of(
      tester.element(
        find.descendant(
          of: button('Add Kestrel as a friend'),
          matching: find.text(testL10n.userMenuAddFriend),
        ),
      ),
    ).requestFocus();
    await h.settleList();
    expect(h.focusedRow, 'id-0');
    expect(h.focusIsOnRow, isFalse);
    await h.press(LogicalKeyboardKey.enter);
    expect(h.friends.requested, <String>['id-0']);
    expect(h.focusedRow, 'id-0');
    expect(h.focusIsOnRow, isTrue);
    h.friends.gate!.complete();
    await h.settleList();
    expect(h.toasts.messages, <String>[testL10n.dmFriendRequestSentToast]);
    await h.close();
  });

  testWidgets('removing moves focus to the next row, the last, then Close', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open();
    Future<void> remove(String name) async {
      await h.openMenu(name);
      await tester.tap(find.text(testL10n.partyRecentSquadRemove));
      await h.settleList();
      expect(find.text(name), findsNothing);
    }

    await remove('Bram');
    expect(h.focusedRow, 'id-2');
    expect(h.focusIsOnRow, isTrue);
    await remove('Cleo');
    expect(h.focusedRow, 'id-0');
    await remove('Kestrel');
    expect(find.text('Nobody yet'), findsOneWidget);
    expect(h.focusedRow, isNull);
    expect(
      primaryFocus?.context?.findAncestorWidgetOfExactType<RecentSquadList>(),
      isNull,
    );
    await h.press(LogicalKeyboardKey.enter);
    expect(
      find.text('Nobody yet'),
      findsNothing,
      reason: 'focus is on the Close button',
    );
    await h.close();
  });

  testWidgets('Clear list asks first', (WidgetTester tester) async {
    final _Harness h = _Harness(tester);
    await h.open();
    await tester.tap(find.text(testL10n.partyRecentSquadClear));
    await h.settleList();
    expect(
      find.text(testL10n.partyRecentSquadClearConfirmTitle),
      findsOneWidget,
    );
    expect(find.text('Kestrel'), findsOneWidget);
    await tester.tap(find.text(testL10n.partyRecentSquadClear).last);
    await h.settleList();
    expect(find.text('Nobody yet'), findsOneWidget);
    expect(storedIds(h.container, userId: kTestAccountUserId), isEmpty);
    await h.close();
  });

  testWidgets('inviting is offered in a call and marked once sent', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open(target: (guildId: kGuild, channelId: kChannel));
    await h.openMenu('Kestrel');
    await tester.tap(find.text(testL10n.partyRecentSquadInvite));
    h.sender.allowAll();
    await h.settleList();
    expect(h.sender.calls.first, 'dm id-0');
    expect(h.sender.calls, hasLength(3));
    expect(h.toasts.messages, <String>['Invited Kestrel to your call']);
    await h.openMenu('Kestrel');
    expect(
      tester
          .widget<FluxerMenuItem>(
            find.widgetWithText(
              FluxerMenuItem,
              testL10n.partyRecentSquadInvited,
            ),
          )
          .enabled,
      isFalse,
    );
    await h.close();
  });

  testWidgets('outside a call there is no invite', (WidgetTester tester) async {
    final _Harness h = _Harness(tester);
    await h.open();
    await h.openMenu('Kestrel');
    expect(find.text(testL10n.partyRecentSquadRemove), findsOneWidget);
    expect(find.text(testL10n.partyRecentSquadInvite), findsNothing);
    await h.close();
  });

  for (final Size size in <Size>[_desktop, _phone]) {
    testWidgets('Message closes the list and a page below it at '
        '${size.width.toInt()} px', (WidgetTester tester) async {
      final _Harness h = _Harness(tester);
      await h.open(size: size, openList: false);
      // Stands in for the Add friend page, which is pushed the same way.
      rootNavigatorKey.currentState!.push<void>(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => Scaffold(
            body: TextButton(
              onPressed: () => unawaited(showPartyRecentSquad(context)),
              child: const Text('open from page'),
            ),
          ),
        ),
      );
      await h.settleList();
      await tester.tap(find.text('open from page'));
      await h.settleList();
      expect(find.text('Kestrel'), findsOneWidget);
      await tester.tap(button('Message Kestrel'));
      await h.settleList();
      expect(find.text(_dmPage), findsOneWidget);
      expect(find.text('Kestrel'), findsNothing);
      expect(find.text('open from page'), findsNothing);
      expect(rootNavigatorKey.currentState!.canPop(), isFalse);
      await h.close();
    });
  }

  testWidgets('Enter on a person closes the list and opens the profile', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(tester);
    await h.open();
    h.rowNode('Kestrel').requestFocus();
    await h.settleList();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.byType(RecentSquadList), findsNothing);
    expect(
      rootNavigatorKey.currentState!.canPop(),
      isTrue,
      reason: 'the profile is open over the app',
    );
    await h.close();
  });

  // Real letters from here on: a loaded font stays for the tests after it.
  testWidgets('rows stay where they are while people join and leave', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(_loadAppFont);
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _Harness h = _Harness(tester);
    await h.open(
      openList: false,
      channelName: 'tournament-lobby-1',
      guildName: 'Competitive Raiders EU',
    );
    // Not in the call long enough yet to be on the list when it opens.
    h.inCall(<String>['new']);
    h.clock.advance(30 * kSecond);
    await tester.tap(find.text('open'));
    await h.settleList();
    expect(find.text('name-new'), findsNothing);
    const List<String> names = <String>['Kestrel', 'Bram', 'Cleo'];
    final List<Rect> before = _buttonsOf(h, names);

    // The first change after opening brings someone new, and Bram's text
    // becomes shorter.
    h.clock.advance(40 * kSecond);
    h.inCall(<String>['new', 'id-1']);
    await h.settleList();
    expect(find.text('name-new'), findsOneWidget);
    expect(find.text('In your call now'), findsNWidgets(2));
    expect(find.bySemanticsLabel('Bram, In your call now'), findsOneWidget);
    expect(_buttonsOf(h, names), before);

    h.clock.advance(2 * kMinute);
    h.inCall(<String>['id-1']);
    await h.settleList();
    expect(idsOf(h.container.read(partyRecentSquadProvider).entries), <String>[
      'new',
      'id-1',
      'id-0',
      'id-2',
    ], reason: 'the stored order did change');
    expect(_buttonsOf(h, names), before);
    expect(
      tester.getTopLeft(find.text('name-new')).dy,
      greaterThan(tester.getBottomLeft(find.text('Cleo')).dy),
    );
    await h.close();
    semantics.dispose();
  });

  for (final double scale in <double>[1, 1.25, 1.5]) {
    testWidgets('the time always shows, at ${scale}x text', (
      WidgetTester tester,
    ) async {
      await tester.runAsync(_loadAppFont);
      final _Harness h = _Harness(tester);
      await h.open(
        relationships: <Friend>[
          friendOf('id-0', FriendStatus.pendingIncoming),
          friendOf('id-1', FriendStatus.pendingOutgoing),
        ],
        textScale: scale,
        channelName: 'tournament-lobby-1',
        guildName: 'Competitive Raiders EU',
      );
      final Finder details = find.textContaining('#tournament-lobby-1');
      expect(details, findsNWidgets(3));
      for (final Element e in details.evaluate()) {
        final RenderParagraph text = e.renderObject! as RenderParagraph;
        final String plain = text.text.toPlainText();
        final int end = plain.indexOf(' in #');
        expect(plain.substring(0, end), matches(r'^\d hours? ago, 42 min$'));
        // The last letter of the duration is inside the visible lines.
        final TextBox last = text
            .getBoxesForSelection(
              TextSelection(baseOffset: end - 1, extentOffset: end),
            )
            .single;
        expect(last.bottom, lessThanOrEqualTo(text.size.height));
        expect(last.right, lessThanOrEqualTo(text.size.width));
      }
      await h.close();
    });
  }
}
