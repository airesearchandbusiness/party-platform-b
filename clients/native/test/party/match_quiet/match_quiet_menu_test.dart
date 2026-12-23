import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_notification_menu_content.dart';
import 'package:fluxer_app/features/channels/providers/channel_notification_menu_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/dm_list.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_context_menu.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_game_reader.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_menu.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_dart/export.dart' show UserNotificationSettings;

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/dm_list_test_support.dart';
import 'support/match_quiet_test_support.dart';

const Channel _channel = Channel(id: 'c1', guildId: 'g1', name: 'general');

/// One database per test, also when it pumps twice.
FluxerDatabase? _database;
FluxerDatabase _testDatabase() {
  final FluxerDatabase? known = _database;
  if (known != null) {
    return known;
  }
  addTearDown(() => _database = null);
  return _database = openTestDatabase();
}

const Key _open = ValueKey<String>('open');

String get _quiet => testL10n.partyMatchQuietTitle;
String get _untilGame => testL10n.partyMatchQuietUntilGameEnds;
String get _hour => testL10n.dmMuteFor1Hour;
String get _again => testL10n.partyMatchQuietAlertAgain;

List<Override> _overrides({bool canDetect = true, bool touch = false}) =>
    <Override>[
      inputModalityOverride(touch: touch),
      matchQuietClockProvider.overrideWithValue(() => kQuietTestStart),
      matchQuietProbeProvider.overrideWithValue(
        canDetect ? FakeGameProbe().probe : null,
      ),
    ];

/// A page with one button that runs [onOpen].
Future<ProviderContainer> _pumpOpener(
  WidgetTester tester,
  void Function(BuildContext context) onOpen, {
  List<Override> overrides = const <Override>[],
  bool canDetect = true,
  bool touch = false,
}) async {
  tester.view
    ..physicalSize = const Size(1400, 900)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(_testDatabase()),
        ..._overrides(canDetect: canDetect, touch: touch),
        ...overrides,
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(size: const Size(1400, 900)),
          child: Scaffold(
            body: Builder(
              builder: (BuildContext context) => Align(
                alignment: Alignment.topLeft,
                child: TextButton(
                  key: _open,
                  onPressed: () => onOpen(context),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(tester.element(find.byKey(_open)));
}

/// Opens a menu of nothing but the entry for [target], after a "Mute" item.
Future<ProviderContainer> _pumpMenu(
  WidgetTester tester, {
  MatchQuietTarget target = kGeneral,
  bool upstreamMuted = false,
  bool canDetect = true,
}) => _pumpOpener(
  tester,
  (BuildContext context) => unawaited(
    pushFluxerDesktopMenu<void>(
      context,
      position: const Offset(200, 200),
      builder: (BuildContext menuContext, VoidCallback close) =>
          FluxerDesktopMenuPanel.fitContent(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                FluxerMenuItem(label: 'Mute', onPressed: () {}),
                ...partyMatchQuietMenuItems(
                  menuContext,
                  target: target,
                  onClose: close,
                  style: MatchQuietMenuStyle.actionMenu,
                  upstreamMuted: upstreamMuted,
                  dividerBefore: true,
                ),
              ],
            ),
          ),
    ),
  ),
  canDetect: canDetect,
);

Future<void> _openMenu(WidgetTester tester) async {
  await tester.tap(find.byKey(_open));
  await tester.pumpAndSettle();
}

MatchQuietState _state(ProviderContainer c) => c.read(matchQuietProvider);

String? _toast(ProviderContainer c) =>
    c.read(toastProvider).firstOrNull?.toast.message;

/// Lets the toast and its timers run out.
Future<void> _finish(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 20));
  await tester.pump(const Duration(seconds: 5));
  await releaseTestWidgetTree(tester);
}

Override _notificationState({bool muted = false}) =>
    channelNotificationMenuStateProvider(_channel).overrideWith(
      (Ref ref) => Stream<ChannelNotificationMenuState>.value(
        ChannelNotificationMenuState(
          isMuted: muted,
          selected: UserNotificationSettings.onlyMentions,
          effectiveDefault: UserNotificationSettings.onlyMentions,
          hasCategory: true,
        ),
      ),
    );

void main() {
  group('the entry', () {
    testWidgets('choosing quiets the place, closes the menu, says so', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pumpMenu(tester);
      await _openMenu(tester);
      expect(find.byType(FluxerMenuDivider), findsOneWidget);
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      expect(_state(c).isEmpty, isTrue, reason: 'the entry itself chooses not');
      expect(find.text(_hour), findsOneWidget);
      expect(find.text(testL10n.dmMuteFor3Hours), findsOneWidget);
      await tester.tap(find.text(_untilGame));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(FluxerDesktopMenuPanel), findsNothing);
      expect(_state(c).quiets[kGeneral.key]!.waitsForGameEnd, isTrue);
      expect(
        _toast(c),
        '#general is quiet until you stop playing. '
        'Mentions of you still come through.',
      );
      await _finish(tester);
    });

    testWidgets('works with the keyboard alone', (WidgetTester tester) async {
      final ProviderContainer c = await _pumpMenu(tester);
      await _openMenu(tester);
      // Past "Mute" to the entry.
      for (int i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.text(_untilGame), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump(const Duration(milliseconds: 500));
      expect(_state(c).quiets.keys, <String>[kGeneral.key]);
      await _finish(tester);
    });

    testWidgets('a quiet place offers to alert again, with the reason', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pumpMenu(tester, upstreamMuted: true);
      c
          .read(matchQuietProvider.notifier)
          .quiet(kGeneral, const MatchQuietChoice.untilGameEnds());
      await _openMenu(tester);
      expect(find.text(_quiet), findsNothing);
      expect(find.textContaining('Waiting for your game'), findsOneWidget);
      await tester.tap(find.text(_again));
      await tester.pumpAndSettle();
      expect(_state(c).isEmpty, isTrue);
      expect(find.byType(FluxerDesktopMenuPanel), findsNothing);
      await _finish(tester);
    });

    testWidgets('muted for good: no entry and no line', (
      WidgetTester tester,
    ) async {
      await _pumpMenu(tester, upstreamMuted: true);
      await _openMenu(tester);
      expect(find.text('Mute'), findsOneWidget);
      expect(find.text(_quiet), findsNothing);
      expect(find.byType(FluxerMenuDivider), findsNothing);
      await _finish(tester);
    });

    testWidgets('on a phone: no entry and no line', (
      WidgetTester tester,
    ) async {
      useQuietTestPhone();
      await _pumpMenu(tester);
      await _openMenu(tester);
      expect(find.text(_quiet), findsNothing);
      expect(find.byType(FluxerMenuDivider), findsNothing);
      await _finish(tester);
    });

    testWidgets('without game detection only lengths of time', (
      WidgetTester tester,
    ) async {
      await _pumpMenu(tester, canDetect: false);
      await _openMenu(tester);
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      expect(find.text(_untilGame), findsNothing);
      expect(find.text(_hour), findsOneWidget);
      await _finish(tester);
    });

    testWidgets('says that the community is quiet already', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pumpMenu(tester);
      c
          .read(matchQuietProvider.notifier)
          .quiet(kGuild, const MatchQuietChoice.lasting(3600));
      await _openMenu(tester);
      expect(
        find.text(testL10n.partyMatchQuietCommunityAlreadyQuiet),
        findsOneWidget,
      );
      await _finish(tester);
    });

    testWidgets('the mention sentence follows the setting and the kind', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pumpMenu(tester);
      c.read(partySettingProvider(kMatchQuietLetMentions).notifier).set(false);
      await _openMenu(tester);
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_untilGame));
      await tester.pump(const Duration(milliseconds: 500));
      expect(_toast(c), '#general is quiet until you stop playing.');
      await _finish(tester);
    });

    testWidgets('says when 25 are quiet already', (WidgetTester tester) async {
      final ProviderContainer c = await _pumpMenu(tester);
      for (int i = 0; i < kMatchQuietMaxTargets; i++) {
        c
            .read(matchQuietProvider.notifier)
            .quiet(
              MatchQuietTarget(kind: MatchQuietKind.dm, id: 'x$i', name: '$i'),
              const MatchQuietChoice.lasting(3600),
            );
      }
      await _openMenu(tester);
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_untilGame));
      await tester.pump(const Duration(milliseconds: 500));
      expect(_toast(c), 'You can quiet up to 25 at once.');
      expect(_state(c).quiets, hasLength(25));
      await _finish(tester);
    });
  });

  group('the header bell', () {
    Future<ProviderContainer> pumpBell(
      WidgetTester tester, {
      required ChannelNotificationMenuLayout layout,
      bool muted = false,
    }) => _pumpOpener(
      tester,
      (BuildContext context) => unawaited(
        layout == ChannelNotificationMenuLayout.actionMenu
            ? pushFluxerDesktopMenu<void>(
                context,
                position: const Offset(200, 100),
                builder: (BuildContext _, VoidCallback close) =>
                    FluxerDesktopMenuPanel.fitContent(
                      child: ChannelNotificationMenuContent(
                        channel: _channel,
                        layout: layout,
                        onClose: close,
                      ),
                    ),
              )
            : FluxerBottomSheet.show<void>(
                context,
                builder: (BuildContext _, VoidCallback close) =>
                    ChannelNotificationMenuContent(
                      channel: _channel,
                      onClose: close,
                    ),
              ),
      ),
      overrides: <Override>[_notificationState(muted: muted)],
      touch: layout == ChannelNotificationMenuLayout.bottomSheet,
    );

    testWidgets('pointer menu', (WidgetTester tester) async {
      final ProviderContainer c = await pumpBell(
        tester,
        layout: ChannelNotificationMenuLayout.actionMenu,
      );
      await _openMenu(tester);
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_untilGame));
      await tester.pump(const Duration(milliseconds: 500));
      expect(_state(c).quiets.keys, <String>[kGeneral.key]);
      expect(find.byType(ChannelNotificationMenuContent), findsNothing);
      await _finish(tester);
    });

    testWidgets('touch sheet: the choices open as a sheet of their own', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await pumpBell(
        tester,
        layout: ChannelNotificationMenuLayout.bottomSheet,
      );
      await _openMenu(tester);
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_hour));
      await tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        const Duration(seconds: 3),
      );
      expect(_state(c).quiets.keys, <String>[kGeneral.key]);
      expect(find.byType(ChannelNotificationMenuContent), findsNothing);
      await _finish(tester);
    });

    testWidgets('muted channel: no entry', (WidgetTester tester) async {
      await pumpBell(
        tester,
        layout: ChannelNotificationMenuLayout.actionMenu,
        muted: true,
      );
      await _openMenu(tester);
      expect(find.text(testL10n.notificationUnmuteChannel), findsOneWidget);
      expect(find.text(_quiet), findsNothing);
      await _finish(tester);
    });
  });

  group('the community menu', () {
    Future<ProviderContainer> pumpGuild(
      WidgetTester tester, {
      bool muted = false,
    }) => _pumpOpener(
      tester,
      (BuildContext context) => unawaited(
        showGuildContextMenu(
          context,
          position: const Offset(200, 100),
          guild: const Guild(id: 'g1', name: 'Raiders'),
          isMuted: muted,
        ),
      ),
    );

    testWidgets('quiets the community', (WidgetTester tester) async {
      final ProviderContainer c = await pumpGuild(tester);
      await _openMenu(tester);
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_untilGame));
      await tester.pump(const Duration(milliseconds: 500));
      expect(_state(c).quiets.values.single.target, kGuild);
      expect(find.byType(FluxerDesktopMenuPanel), findsNothing);
      await _finish(tester);
    });

    testWidgets('muted, or on a phone: no entry, no line', (
      WidgetTester tester,
    ) async {
      await pumpGuild(tester);
      await _openMenu(tester);
      final int lines = find.byType(FluxerMenuDivider).evaluate().length;
      expect(find.text(_quiet), findsOneWidget);
      await _finish(tester);

      await pumpGuild(tester, muted: true);
      await _openMenu(tester);
      expect(find.text(_quiet), findsNothing);
      await _finish(tester);

      useQuietTestPhone();
      await pumpGuild(tester);
      await _openMenu(tester);
      expect(find.text(_quiet), findsNothing);
      expect(find.byType(FluxerMenuDivider).evaluate(), hasLength(lines - 1));
      await _finish(tester);
    });
  });

  group('the DM menu', () {
    Future<ProviderContainer> openDm(
      WidgetTester tester, {
      required DmConversation dm,
      required String name,
      Set<String> muted = const <String>{},
    }) async {
      tester.view
        ..physicalSize = const Size(1400, 900)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        dmListTestApp(
          overrides: <Override>[
            ...dmListTestOverrides(
              conversations: <DmConversation>[dm],
              mutedIds: muted,
            ),
            ..._overrides(),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(name).first,
        buttons: kSecondaryMouseButton,
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      return ProviderScope.containerOf(tester.element(find.byType(DMList)));
    }

    final DmConversation bob = DmConversation(
      id: 'd1',
      type: 1,
      recipientId: 'u2',
      recipientName: 'Bob',
      lastMessage: 'hi',
      lastMessageTime: kQuietTestStart,
    );

    testWidgets('quiets the DM, without the mention sentence', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await openDm(tester, dm: bob, name: 'Bob');
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_untilGame));
      await tester.pump(const Duration(milliseconds: 500));
      expect(_state(c).quiets.values.single.target, kBob);
      expect(_toast(c), 'Bob is quiet until you stop playing.');
      expect(find.text(_quiet), findsNothing);
      await _finish(tester);
    });

    testWidgets('a group DM keeps the mention sentence', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await openDm(
        tester,
        dm: DmConversation(
          id: 'd2',
          type: 3,
          recipientId: 'd2',
          recipientName: 'Squad',
          name: 'Squad',
          lastMessage: 'hi',
          lastMessageTime: kQuietTestStart,
        ),
        name: 'Squad',
      );
      await tester.tap(find.text(_quiet));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_untilGame));
      await tester.pump(const Duration(milliseconds: 500));
      expect(_state(c).quiets.values.single.target, kSquad);
      expect(_toast(c), endsWith(testL10n.partyMatchQuietMentionsThrough));
      await _finish(tester);
    });

    testWidgets('muted DM: no entry', (WidgetTester tester) async {
      await openDm(tester, dm: bob, name: 'Bob', muted: <String>{'d1'});
      expect(find.text(testL10n.dmUnmuteConversation), findsOneWidget);
      expect(find.text(_quiet), findsNothing);
      await _finish(tester);
    });
  });
}
