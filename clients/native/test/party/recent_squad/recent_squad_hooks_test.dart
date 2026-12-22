import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/data/friend_repository.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/presentation/widgets/friends_list.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry_points.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_settings.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_sheet.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/shared/pages/add_friend_page.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import 'support/recent_squad_fakes.dart';

class _StaticDmViewModel extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: <DmConversation>[],
    friendsList: <Friend>[],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

Future<ProviderContainer> _pump(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(1280, 800),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final FriendRepository friends = FakeFriendRepository();
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: size.width < 600),
        friendRepositoryProvider.overrideWithValue(friends),
        dmViewModelProvider.overrideWith(_StaticDmViewModel.new),
        recentSquadClockProvider.overrideWithValue(() => kStart),
      ],
      child: Builder(
        // The test app's MediaQuery has no size.
        builder: (BuildContext context) => MediaQuery(
          data: MediaQueryData.fromView(
            View.of(context),
          ).copyWith(disableAnimations: true),
          child: child,
        ),
      ),
    ),
  );
  await _frames(tester);
  return ProviderScope.containerOf(tester.element(find.byType(Builder).first));
}

Future<void> _frames(WidgetTester tester) async {
  for (int i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _close(WidgetTester tester) async {
  await releaseTestWidgetTree(tester);
  await tester.pump(const Duration(seconds: 1));
}

void _setEnabled(ProviderContainer container, {required bool value}) =>
    container
        .read(partySettingProvider(kPartyRecentSquadEnabled).notifier)
        .set(value);

void main() {
  test('is a section of the Gaming settings', () {
    expect(kPartyRecentSquadEnabled.defaultValue, isTrue);
    expect(
      partyGamingSettingsRegistry,
      contains(kPartyRecentSquadSettingsEntry),
    );
  });

  testWidgets('the Friends page has the button while the switch is on', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = await _pump(
      tester,
      const Scaffold(body: FriendsList()),
    );
    expect(
      tester.getSize(find.byType(PartyRecentSquadButton)).width,
      greaterThanOrEqualTo(40),
    );
    expect(
      find.bySemanticsLabel(testL10n.partyRecentSquadTooltip),
      findsOneWidget,
    );
    await tester.tap(find.byType(PartyRecentSquadButton));
    await _frames(tester);
    expect(find.byType(RecentSquadList), findsOneWidget);
    Navigator.of(tester.element(find.byType(RecentSquadList))).pop();
    await _frames(tester);

    _setEnabled(container, value: false);
    await _frames(tester);
    expect(tester.getSize(find.byType(PartyRecentSquadButton)), Size.zero);
    await _close(tester);
    semantics.dispose();
  });

  testWidgets('the Add friend page has the row while the switch is on', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      Scaffold(
        body: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => unawaited(AddFriendPage.show(context)),
            child: const Text('open'),
          ),
        ),
      ),
      size: const Size(400, 800),
    );
    await tester.tap(find.text('open'));
    await _frames(tester);
    expect(find.text('Recent squad'), findsOneWidget);
    expect(find.text('People you were in a call with'), findsOneWidget);
    await tester.tap(find.text('Recent squad'));
    await _frames(tester);
    expect(find.byType(RecentSquadList), findsOneWidget);
    Navigator.of(tester.element(find.byType(RecentSquadList))).pop();
    await _frames(tester);

    _setEnabled(container, value: false);
    await _frames(tester);
    expect(tester.getSize(find.byType(PartyRecentSquadLink)).height, 0);
    expect(find.text('Recent squad'), findsNothing);
    await _close(tester);
  });

  testWidgets('Clear list in the settings works while switched off', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      Scaffold(
        body: Consumer(
          builder: (BuildContext context, WidgetRef ref, _) =>
              Column(children: recentSquadSettingsRows(context, ref)),
        ),
      ),
    );
    final Finder clear = find.widgetWithText(
      FluxerButton,
      testL10n.partyRecentSquadClear,
    );
    expect(tester.widget<FluxerButton>(clear).onPressed, isNull);
    storeEntries(container, <RecentSquadEntry>[
      entryOf('a'),
    ], userId: kTestAccountUserId);
    container.invalidate(partyRecentSquadProvider);
    _setEnabled(container, value: false);
    await _frames(tester);
    await tester.tap(clear);
    await _frames(tester);
    await tester.tap(clear.last);
    await _frames(tester);
    expect(storedIds(container, userId: kTestAccountUserId), isEmpty);
    expect(tester.widget<FluxerButton>(clear).onPressed, isNull);
    await _close(tester);
  });
}
