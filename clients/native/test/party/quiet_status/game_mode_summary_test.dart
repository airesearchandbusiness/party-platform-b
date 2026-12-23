import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary_settings_section.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_l10n.dart';
import '../os_quiet/os_quiet_test_support.dart';
import '../triage/support/triage_test_support.dart';

class _Harness {
  _Harness(this.container, this.router, this.announced, this.opened);

  final ProviderContainer container;
  final GoRouter router;
  final List<String> announced;
  final List<String> opened;

  void turnOnByHand() {
    setPartySetting(container, kGameModeManual, true);
    container.read(gameModeStateProvider);
  }

  void turnOnByGame() {
    container
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    container.read(gameModeStateProvider);
  }

  void turnOff() {
    container.read(gameModeControllerProvider).turnOffForNow();
    container
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: false);
    container.read(gameModeStateProvider);
  }

  void hold({
    int dms = 0,
    int mentions = 0,
    int others = 0,
    int highlights = 0,
  }) {
    final GameModeHeldNotifier held = container.read(
      heldSinceGameModeOnProvider.notifier,
    );
    for (int i = 0; i < dms; i++) {
      held.recordHeld(channelId: 'dm', isDm: true, isMention: false);
    }
    for (int i = 0; i < mentions; i++) {
      held.recordHeld(channelId: 'c', isDm: false, isMention: true);
    }
    for (int i = 0; i < others; i++) {
      held.recordHeld(channelId: 'c', isDm: false, isMention: false);
    }
    for (int i = 0; i < highlights; i++) {
      held.recordHeld(
        channelId: 'h',
        isDm: false,
        isMention: true,
        isHighlight: true,
        guildId: 'g1',
        messageId: 'm$i',
      );
    }
  }

  void attention(WindowAttention value) => fakeAttention(container).set(value);

  List<FluxerToast> get toasts => <FluxerToast>[
    for (final ToastEntry e in container.read(toastProvider))
      if (e.isVisible) e.toast,
  ];
}

Future<_Harness> _start({
  WindowAttention attention = WindowAttention.focused,
}) async {
  final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const SizedBox.shrink(),
      ),
    ],
  );
  addTearDown(router.dispose);
  final List<String> announced = <String>[];
  final List<String> opened = <String>[];
  final ProviderContainer c = await startTriageContainer(
    overrides: [
      windowAttentionProvider.overrideWith(
        () => FakeWindowAttention(attention),
      ),
      fluxerRouterProvider.overrideWithValue(router),
      gameModeAnnouncerProvider.overrideWithValue(announced.add),
      gameModeOpenPathProvider.overrideWithValue(opened.add),
    ],
  );
  c.listen<void>(gameModeSummaryBindingProvider, (_, _) {});
  return _Harness(c, router, announced, opened);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  group('gameModeSummaryText', () {
    test('DMs, then mentions, then the rest; empty parts left out', () {
      expect(
        gameModeSummaryText(
          testL10n,
          const GameModeHeldCounts(dms: 2, mentions: 1, others: 14),
        ),
        'While in Game mode: 2 DMs · 1 mention · 14 other messages',
      );
      expect(
        gameModeSummaryText(
          testL10n,
          const GameModeHeldCounts(dms: 1, others: 1),
        ),
        'While in Game mode: 1 DM · 1 other message',
      );
      expect(
        gameModeSummaryText(testL10n, const GameModeHeldCounts(mentions: 3)),
        'While in Game mode: 3 mentions',
      );
      expect(gameModeSummaryText(testL10n, GameModeHeldCounts.empty), isNull);
    });
  });

  test('nothing held, no line', () async {
    final _Harness h = await _start();
    h
      ..turnOnByHand()
      ..turnOff();
    expect(h.toasts, isEmpty);
  });

  test('one quiet line when Game mode ends while Party is in front', () async {
    final _Harness h = await _start();
    h
      ..turnOnByHand()
      ..hold(dms: 2, mentions: 1, others: 14)
      ..turnOff();
    final FluxerToast toast = h.toasts.single;
    expect(
      toast.message,
      'While in Game mode: 2 DMs · 1 mention · 14 other messages',
    );
    expect(toast.displayDuration, kGameModeSummaryDuration);
    expect(toast.variant, FluxerToastVariant.info);
    expect(toast.action!.label, testL10n.partyGameModeSummaryShowMentions);
  });

  test('waits for another line to go instead of replacing it', () async {
    final _Harness h = await _start();
    final Toast toasts = h.container.read(toastProvider.notifier)
      ..show(const FluxerToast(message: 'A reminder'));
    h
      ..turnOnByHand()
      ..hold(dms: 1)
      ..turnOff();
    expect(h.toasts.single.message, 'A reminder');
    toasts.dismiss(h.container.read(toastProvider).single.id);
    await Future<void>.delayed(
      fluxerToastAnimationDuration +
          kGameModeSummaryNoticeGap +
          const Duration(milliseconds: 200),
    );
    expect(h.toasts.single.message, 'While in Game mode: 1 DM');
  });

  test('waits for the next look at Party', () async {
    final _Harness h = await _start(
      attention: WindowAttention.visibleUnfocused,
    );
    h
      ..turnOnByGame()
      ..hold(others: 3)
      ..turnOff();
    expect(h.toasts, isEmpty);
    h.attention(WindowAttention.hidden);
    expect(h.toasts, isEmpty);
    h.attention(WindowAttention.focused);
    expect(h.toasts.single.message, 'While in Game mode: 3 other messages');
    // Without mentions there is nothing to show in the Mentions tab.
    expect(h.toasts.single.action, isNull);
    // Once only.
    h
      ..attention(WindowAttention.hidden)
      ..attention(WindowAttention.focused);
    expect(h.toasts, hasLength(1));
  });

  test(
    'counts carry over when Game mode returns before the player looks',
    () async {
      final _Harness h = await _start(attention: WindowAttention.hidden);
      h
        ..turnOnByGame()
        ..hold(dms: 1)
        ..turnOff()
        ..turnOnByGame()
        ..hold(dms: 1, mentions: 2)
        ..turnOff()
        ..attention(WindowAttention.focused);
      expect(h.toasts.single.message, 'While in Game mode: 2 DMs · 2 mentions');
    },
  );

  test('counts held for one account are not told to the next one', () async {
    final _Harness h = await _start();
    h.container.read(currentUserIdProvider.notifier).set('a');
    h
      ..turnOnByGame()
      ..hold(dms: 2, highlights: 1);
    expect(h.container.read(heldSinceGameModeOnProvider).total, 3);

    // The player switches account while the game keeps Game mode on.
    h.container.read(currentUserIdProvider.notifier).set('b');
    await h.container.pump();
    expect(
      h.container.read(heldSinceGameModeOnProvider),
      GameModeHeldCounts.empty,
    );
    h
      ..hold(others: 1)
      ..turnOff();
    expect(h.toasts.single.message, 'While in Game mode: 1 other message');
    expect(h.toasts.single.action, isNull);
  });

  test('a line still waiting is dropped when the account changes', () async {
    final _Harness h = await _start(attention: WindowAttention.hidden);
    h.container.read(currentUserIdProvider.notifier).set('a');
    await h.container.pump();
    h
      ..turnOnByGame()
      ..hold(dms: 1)
      ..turnOff();
    h.container.read(currentUserIdProvider.notifier).set('b');
    await h.container.pump();
    h.attention(WindowAttention.focused);
    expect(h.toasts, isEmpty);
  });

  test('Show mentions opens the inbox on its Mentions tab', () async {
    final _Harness h = await _start();
    h.container
        .read(notificationsInboxSegmentProvider.notifier)
        .select(NotificationsInboxTab.unreads);
    h
      ..turnOnByHand()
      ..hold(mentions: 1)
      ..turnOff();
    h.toasts.single.action!.onPressed();
    expect(
      h.container.read(notificationsInboxSegmentProvider),
      NotificationsInboxTab.mentions,
    );
    expect(h.router.routeInformationProvider.value.uri.path, '/notifications');
  });

  test('only highlight words waited: no Show mentions, Show message opens the '
      'first one', () async {
    final _Harness h = await _start();
    h
      ..turnOnByHand()
      ..hold(highlights: 2)
      ..turnOff();
    final FluxerToast toast = h.toasts.single;
    // They still count as mentions in the line.
    expect(toast.message, 'While in Game mode: 2 mentions');
    // The server's Mentions inbox would be empty: not offered.
    expect(toast.action!.label, testL10n.partyGameModeSummaryShowHighlight);
    toast.action!.onPressed();
    expect(h.opened, <String>['/channels/g1/h/m0']);
    expect(
      h.router.routeInformationProvider.value.uri.path,
      isNot('/notifications'),
    );
  });

  test('a server mention alongside highlights keeps Show mentions', () async {
    final _Harness h = await _start();
    h
      ..turnOnByHand()
      ..hold(mentions: 1, highlights: 1)
      ..turnOff();
    expect(
      h.toasts.single.action!.label,
      testL10n.partyGameModeSummaryShowMentions,
    );
  });

  test('highlights carry over with their first message', () {
    expect(
      addHeldCounts(
        const GameModeHeldCounts(
          mentions: 1,
          highlights: 1,
          firstHighlightPath: '/a',
        ),
        const GameModeHeldCounts(
          mentions: 2,
          highlights: 1,
          firstHighlightPath: '/b',
        ),
      ),
      const GameModeHeldCounts(
        mentions: 3,
        highlights: 2,
        firstHighlightPath: '/a',
      ),
    );
  });

  test('with the setting off nothing shows', () async {
    final _Harness h = await _start();
    setPartySetting(h.container, kGameModeSummary, false);
    h
      ..turnOnByHand()
      ..hold(dms: 1)
      ..turnOff();
    expect(h.toasts, isEmpty);
  });

  test(
    'a screen reader hears once when Game mode turns on by itself',
    () async {
      final _Harness h = await _start();
      h.turnOnByHand();
      expect(h.announced, isEmpty);
      h
        ..turnOff()
        ..turnOnByGame();
      expect(h.announced, <String>[
        testL10n.partyQuietAnnounceGameModeOn(
          testL10n.partyQuietReasonFullScreen,
        ),
      ]);
      // Already on: a second source does not announce again.
      fakeVoice(h.container).connect('v1');
      expect(h.announced, hasLength(1));
    },
  );

  test('the section lists its setting', () {
    expect(kGameModeSummarySettingsEntry.id, 'party-game-mode-summary');
    expect(kGameModeSummarySettingsEntry.settings, <Object>[kGameModeSummary]);
    expect(kGameModeSummary.name, 'party_game_mode_summary');
    expect(kGameModeSummary.defaultValue, isTrue);
  });

  test('the section is desktop only, like Game mode', () {
    expect(kGameModeSummarySettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(
      kGameModeSummarySettingsEntry.isAvailableOn(PartySettingsPlatform.mobile),
      isFalse,
    );
  });
}
