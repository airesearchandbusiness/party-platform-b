import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/presentation/widgets/friends_list.dart';
import 'package:fluxer_app/features/guilds/providers/add_guild_enabled_provider.dart';
import 'package:fluxer_app/features/guilds/services/join_community_service.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/first_run/first_run_landing.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_decision.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_provider.dart';
import 'package:fluxer_app/party/first_run/invite_input.dart';
import 'package:fluxer_app/party/first_run/party_invite_hosts.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/message_item_test_overrides.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';

const Friend _bob = Friend(
  id: '300',
  username: 'bob',
  globalName: 'Bob',
  discriminator: '0002',
  status: 'online',
  friendStatus: FriendStatus.pendingIncoming,
);

class _StaticDmViewModel extends DmViewModel {
  _StaticDmViewModel(this._state);

  final DmViewState _state;

  @override
  DmViewState build() => _state;
}

final PartyInviteHosts _here = PartyInviteHosts(
  inviteBases: <Uri>[Uri.parse('https://chat.example.com/invite')],
  webApp: Uri.parse('https://chat.example.com'),
  api: Uri.parse('https://chat.example.com/api'),
);

const Key _fallbackKey = ValueKey<String>('fallback');

class _FakeJoin {
  final List<String> calls = <String>[];
  Exception? error;

  Future<void> call(WidgetRef ref, String raw, FluxerLocalizations l10n) async {
    calls.add(raw);
    final Exception? pending = error;
    if (pending != null) {
      throw pending;
    }
  }
}

Widget _app({
  required Widget child,
  bool shown = true,
  bool addGuildEnabled = true,
  double textScale = 1,
  List<Override> extra = const <Override>[],
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: mergeProviderOverrides(<Override>[
      ...extra,
      instanceRuntimeConfigOverride(),
      ...messageItemTestProviderOverrides(),
      firstRunLandingProvider.overrideWith(
        (Ref ref) => shown && !ref.watch(firstRunLandingDismissedProvider)
            ? FirstRunLanding.show
            : FirstRunLanding.hidden,
      ),
      partyInviteHostsProvider.overrideWithValue(_here),
      instanceInviteBaseUrlProvider.overrideWithValue(
        'https://chat.example.com/invite',
      ),
      addGuildEnabledProvider.overrideWithValue(addGuildEnabled),
    ]),
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      builder: (BuildContext context, Widget? app) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: app!,
      ),
      home: Scaffold(body: child),
    ),
  );
}

/// A desktop home pane. The test font draws every glyph as a full square,
/// so text runs far taller than with the real font; the panel is capped at
/// 60% of the pane and scrolls, and a pane this size keeps every control in
/// view without scrolling.
void _useDesktopPane(WidgetTester tester) {
  tester.view.physicalSize = const Size(1280, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Finder get _joinButton =>
    find.widgetWithText(FluxerButton, testL10n.partyFirstRunJoin);

bool _joinEnabled(WidgetTester tester) {
  final FluxerButton button = tester.widget<FluxerButton>(_joinButton);
  return button.onPressed != null || button.onPressedAsync != null;
}

void main() {
  testWidgets('hidden: the fallback renders', (WidgetTester tester) async {
    _useDesktopPane(tester);
    await tester.pumpWidget(
      _app(
        shown: false,
        child: const PartyFirstRunLanding(
          fallback: SizedBox(key: _fallbackKey),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(_fallbackKey), findsOneWidget);
    expect(find.text(testL10n.partyFirstRunTitle), findsNothing);
  });

  testWidgets('shown: the example uses this server invite address', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    await tester.pumpWidget(
      _app(
        child: const PartyFirstRunLanding(
          fallback: SizedBox(key: _fallbackKey),
        ),
      ),
    );
    await tester.pump();

    // The panel sits above the fallback (the friends list), not over it.
    expect(find.byKey(_fallbackKey), findsOneWidget);
    expect(find.text(testL10n.partyFirstRunTitle), findsOneWidget);
    expect(
      find.text(
        testL10n.partyFirstRunBody('https://chat.example.com/invite/abc123'),
      ),
      findsOneWidget,
    );
    expect(find.text(testL10n.partyFirstRunAddFriend), findsOneWidget);
    expect(find.text(testL10n.partyFirstRunCreate), findsOneWidget);
  });

  testWidgets('party://invite/abc enables Join, which sends the raw text', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    final _FakeJoin join = _FakeJoin();
    await tester.pumpWidget(
      _app(
        child: PartyFirstRunLanding(
          fallback: const SizedBox(key: _fallbackKey),
          joinInvite: join.call,
        ),
      ),
    );
    await tester.pump();
    expect(_joinEnabled(tester), isFalse);

    await tester.enterText(find.byType(TextField), 'party://invite/abc');
    await tester.pump();
    expect(_joinEnabled(tester), isTrue);

    await tester.tap(_joinButton);
    await tester.pump();
    await tester.pump();
    expect(join.calls, <String>['party://invite/abc']);
  });

  testWidgets('Enter submits once, even when pressed twice', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    final _FakeJoin join = _FakeJoin();
    await tester.pumpWidget(
      _app(
        child: PartyFirstRunLanding(
          fallback: const SizedBox(key: _fallbackKey),
          joinInvite: (WidgetRef ref, String raw, FluxerLocalizations l10n) {
            join.calls.add(raw);
            return Future<void>.delayed(const Duration(seconds: 1));
          },
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'abc123');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pump();
    expect(join.calls, <String>['abc123']);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('Join tapped twice before a rebuild submits once', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    final List<String> calls = <String>[];
    final Completer<void> pending = Completer<void>();
    await tester.pumpWidget(
      _app(
        child: PartyFirstRunLanding(
          fallback: const SizedBox(key: _fallbackKey),
          joinInvite: (WidgetRef ref, String raw, FluxerLocalizations l10n) {
            calls.add(raw);
            return pending.future;
          },
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'abc123');
    await tester.pump();

    // No pump between the taps: the button still holds the enabled
    // onPressed from the last build, so only the _submitting guard stops
    // the second submit.
    await tester.tap(_joinButton);
    await tester.tap(_joinButton);
    expect(calls, <String>['abc123']);

    pending.complete();
    await tester.pump();
  });

  testWidgets('a caret move or click into the field keeps the join error', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    final _FakeJoin join = _FakeJoin()
      ..error = const JoinCommunityException(message: 'Invite expired');
    await tester.pumpWidget(
      _app(
        child: PartyFirstRunLanding(
          fallback: const SizedBox(key: _fallbackKey),
          joinInvite: join.call,
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'abc123');
    await tester.pump();
    await tester.tap(_joinButton);
    await tester.pump();
    await tester.pump();
    expect(find.text('Invite expired'), findsOneWidget);

    final TextField field = tester.widget<TextField>(find.byType(TextField));
    field.controller!.selection = const TextSelection.collapsed(offset: 2);
    await tester.pump();
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(find.text('Invite expired'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'abc12');
    await tester.pump();
    expect(find.text('Invite expired'), findsNothing);
  });

  testWidgets('Enter on unreadable text says the invite is invalid', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _FakeJoin join = _FakeJoin();
    await tester.pumpWidget(
      _app(
        child: PartyFirstRunLanding(
          fallback: const SizedBox(key: _fallbackKey),
          joinInvite: join.call,
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(
      find.byType(TextField),
      'https://chat.example.com/channels/1/2',
    );
    await tester.pump();
    expect(find.text(testL10n.addGuildInviteInvalid), findsNothing);

    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pump();

    expect(join.calls, isEmpty);
    expect(
      tester.getSemantics(find.text(testL10n.addGuildInviteInvalid)),
      isSemantics(isLiveRegion: true, label: testL10n.addGuildInviteInvalid),
    );
    semantics.dispose();
  });

  testWidgets('a pending friend request stays visible under the panel', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final FluxerDatabase db = openTestDatabase();
    await tester.pumpWidget(
      _app(
        extra: coreTestProviderOverrides(
          database: db,
          extra: <Override>[
            dmViewModelProvider.overrideWith(
              () => _StaticDmViewModel(
                const DmViewState(
                  conversations: <DmConversation>[],
                  friendsList: <Friend>[_bob],
                  activeTab: FriendsTab.pending,
                  searchQuery: '',
                ),
              ),
            ),
          ],
        ),
        child: const PartyFirstRunLanding(fallback: FriendsList()),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text(testL10n.partyFirstRunTitle), findsOneWidget);
    expect(find.text('Bob'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await releaseTestWidgetTree(tester);
  });

  testWidgets(
    'an other-server invite names that server and keeps Join disabled',
    (WidgetTester tester) async {
      _useDesktopPane(tester);
      final _FakeJoin join = _FakeJoin();
      await tester.pumpWidget(
        _app(
          child: PartyFirstRunLanding(
            fallback: const SizedBox(key: _fallbackKey),
            joinInvite: join.call,
          ),
        ),
      );
      await tester.pump();

      await tester.enterText(
        find.byType(TextField),
        'https://friends.example.org/invite/abc',
      );
      await tester.pump();

      expect(
        find.text(
          testL10n.partyInviteOtherServer(
            'friends.example.org',
            'chat.example.com',
          ),
        ),
        findsOneWidget,
      );
      expect(_joinEnabled(tester), isFalse);
      await tester.testTextInput.receiveAction(TextInputAction.go);
      await tester.pump();
      expect(join.calls, isEmpty);
    },
  );

  testWidgets('a JoinCommunityException shows its text in a live region', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _FakeJoin join = _FakeJoin()
      ..error = const JoinCommunityException(message: 'Invite expired');
    await tester.pumpWidget(
      _app(
        child: PartyFirstRunLanding(
          fallback: const SizedBox(key: _fallbackKey),
          joinInvite: join.call,
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'abc123');
    await tester.pump();
    await tester.tap(_joinButton);
    await tester.pump();
    await tester.pump();

    expect(find.text('Invite expired'), findsOneWidget);
    final Finder liveRegion = find.ancestor(
      of: find.text('Invite expired'),
      matching: find.byWidgetPredicate(
        (Widget w) => w is Semantics && (w.properties.liveRegion ?? false),
      ),
    );
    expect(liveRegion, findsOneWidget);
    expect(
      tester.getSemantics(find.text('Invite expired')),
      isSemantics(isLiveRegion: true, label: 'Invite expired'),
    );
    expect(
      tester.getSemantics(find.text(testL10n.partyFirstRunTitle)),
      isSemantics(isHeader: true),
    );
    semantics.dispose();
  });

  testWidgets('Not now hides the panel', (WidgetTester tester) async {
    _useDesktopPane(tester);
    await tester.pumpWidget(
      _app(
        child: const PartyFirstRunLanding(
          fallback: SizedBox(key: _fallbackKey),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.text(testL10n.partyFirstRunNotNow));
    await tester.pump();

    expect(find.text(testL10n.partyFirstRunTitle), findsNothing);
    expect(find.byKey(_fallbackKey), findsOneWidget);
  });

  testWidgets('Create is absent when communities cannot be added', (
    WidgetTester tester,
  ) async {
    _useDesktopPane(tester);
    await tester.pumpWidget(
      _app(
        addGuildEnabled: false,
        child: const PartyFirstRunLanding(
          fallback: SizedBox(key: _fallbackKey),
        ),
      ),
    );
    await tester.pump();

    expect(find.text(testL10n.partyFirstRunTitle), findsOneWidget);
    expect(find.text(testL10n.partyFirstRunCreate), findsNothing);
  });

  testWidgets('buttons are at least 44 px tall', (WidgetTester tester) async {
    _useDesktopPane(tester);
    await tester.pumpWidget(
      _app(
        child: const PartyFirstRunLanding(
          fallback: SizedBox(key: _fallbackKey),
        ),
      ),
    );
    await tester.pump();

    for (final Element button in find.byType(FluxerButton).evaluate()) {
      expect(
        tester.getSize(find.byWidget(button.widget)).height,
        greaterThanOrEqualTo(44),
      );
    }
  });

  testWidgets('compact card fits 360x640 at text scale 1.5', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(
        textScale: 1.5,
        child: Column(
          children: <Widget>[
            const PartyFirstRunCard(),
            Expanded(child: Container(key: _fallbackKey)),
          ],
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(
      find.byType(TextField),
      'https://friends.example.org/invite/abc',
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text(testL10n.partyFirstRunTitle), findsOneWidget);
    expect(tester.getSize(find.byKey(_fallbackKey)).height, greaterThan(0));
  });

  testWidgets('compact card is empty when hidden', (WidgetTester tester) async {
    await tester.pumpWidget(
      _app(shown: false, child: const PartyFirstRunCard()),
    );
    await tester.pump();

    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('Party does not take focus', (WidgetTester tester) async {
    _useDesktopPane(tester);
    await tester.pumpWidget(
      _app(
        child: const PartyFirstRunLanding(
          fallback: SizedBox(key: _fallbackKey),
        ),
      ),
    );
    final FocusNode? before = FocusManager.instance.primaryFocus;
    await tester.pump();
    await tester.pump();

    for (final TextField field in tester.widgetList<TextField>(
      find.byType(TextField),
    )) {
      expect(field.autofocus, isFalse);
    }
    for (final EditableText editable in tester.widgetList<EditableText>(
      find.byType(EditableText),
    )) {
      expect(editable.focusNode.hasFocus, isFalse);
    }
    expect(FocusManager.instance.primaryFocus, before);
  });

  test('the classifier accepts what Join sends', () {
    expect(
      classifyInviteInput('party://invite/abc', here: _here),
      const InviteCodeHere('abc'),
    );
  });
}
