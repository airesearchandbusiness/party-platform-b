import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/shell/providers/drawer/reveal_side_provider.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import 'support/narrow_shell_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  Future<ProviderContainer> start({
    int badge = 0,
    KeybindPreferencesState keybinds = const KeybindPreferencesState(),
  }) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ...narrowShellOverrides(badge: badge, keybinds: keybinds),
      ],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
    return container;
  }

  group('resolveChannelPanelMode', () {
    const ChannelPanelMode docked = ChannelPanelMode.docked;
    const ChannelPanelMode drawer = ChannelPanelMode.drawer;
    // (width, after docked, after drawer)
    const List<(double, ChannelPanelMode, ChannelPanelMode)> table =
        <(double, ChannelPanelMode, ChannelPanelMode)>[
          (400, drawer, drawer),
          (719, drawer, drawer),
          (720, docked, drawer),
          (740, docked, drawer),
          (759, docked, drawer),
          (760, docked, docked),
          (1920, docked, docked),
        ];
    for (final (
          double width,
          ChannelPanelMode afterDocked,
          ChannelPanelMode afterDrawer,
        )
        in table) {
      test('at $width px', () {
        expect(
          resolveChannelPanelMode(width: width, manuallyHidden: false),
          afterDocked,
          reason: 'after docked',
        );
        expect(
          resolveChannelPanelMode(
            width: width,
            manuallyHidden: false,
            previous: drawer,
          ),
          afterDrawer,
          reason: 'after drawer',
        );
        for (final ChannelPanelMode previous in ChannelPanelMode.values) {
          expect(
            resolveChannelPanelMode(
              width: width,
              manuallyHidden: true,
              previous: previous,
            ),
            drawer,
            reason: 'hidden by the player',
          );
        }
      });
    }

    test('starts docked inside the hysteresis band', () {
      expect(
        resolveChannelPanelMode(width: 740, manuallyHidden: false),
        docked,
      );
    });
  });

  test('folds on desktops only', () {
    expect(partyChannelPanelFoldsOn(TargetPlatform.windows), isTrue);
    expect(partyChannelPanelFoldsOn(TargetPlatform.linux), isTrue);
    expect(partyChannelPanelFoldsOn(TargetPlatform.macOS), isTrue);
    expect(partyChannelPanelFoldsOn(TargetPlatform.android), isFalse);
    expect(partyChannelPanelFoldsOn(TargetPlatform.iOS), isFalse);
  });

  test('the hide setting is device-local, Party-prefixed and off', () {
    expect(kPartyChannelPanelHidden.name, 'party_channel_panel_hidden');
    expect(kPartyChannelPanelHidden.defaultValue, isFalse);
  });

  group('drawer controller', () {
    test('opens only when a shell is in drawer mode', () async {
      final ProviderContainer c = await start();
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      )..open();
      expect(c.read(partyChannelDrawerProvider), isFalse);

      final Object shell = Object();
      drawer
        ..reportShellMode(ChannelPanelMode.docked, owner: shell)
        ..open();
      expect(c.read(partyChannelDrawerProvider), isFalse);

      drawer
        ..reportShellMode(ChannelPanelMode.drawer, owner: shell)
        ..toggle();
      expect(c.read(partyChannelDrawerProvider), isTrue);
      drawer.toggle();
      expect(c.read(partyChannelDrawerProvider), isFalse);
    });

    test('the shortcut hides the docked list and toggles the drawer', () async {
      final ProviderContainer c = await start();
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      );
      expect(drawer.toggleFromShortcut(), isFalse, reason: 'no shell');

      final Object shell = Object();
      drawer.reportShellMode(ChannelPanelMode.docked, owner: shell);
      expect(drawer.toggleFromShortcut(), isTrue);
      expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isTrue);
      expect(c.read(partyChannelDrawerProvider), isFalse);

      drawer.reportShellMode(ChannelPanelMode.drawer, owner: shell);
      expect(drawer.toggleFromShortcut(), isTrue);
      expect(c.read(partyChannelDrawerProvider), isTrue);
      expect(drawer.toggleFromShortcut(), isTrue);
      expect(c.read(partyChannelDrawerProvider), isFalse);

      drawer.reportShellMode(null, owner: shell);
      expect(drawer.toggleFromShortcut(), isFalse, reason: 'collapsed');
    });

    test('an old shell going away keeps the newer shell report', () async {
      final ProviderContainer c = await start();
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      );
      final Object old = Object();
      final Object current = Object();
      drawer
        ..reportShellMode(ChannelPanelMode.docked, owner: old)
        ..reportShellMode(ChannelPanelMode.drawer, owner: current)
        ..detachShell(old);
      expect(drawer.shellMode, ChannelPanelMode.drawer);
      drawer.detachShell(current);
      expect(drawer.shellMode, isNull);
    });

    test('"Show channels permanently" clears the flag and closes', () async {
      final ProviderContainer c = await start();
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      );
      c.read(partySettingProvider(kPartyChannelPanelHidden).notifier).set(true);
      drawer
        ..reportShellMode(ChannelPanelMode.drawer, owner: Object())
        ..open()
        ..showPermanently();
      expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isFalse);
      expect(c.read(partyChannelDrawerProvider), isFalse);
    });

    test('closes when navigation goes to content, as the phone drawer '
        'does, and stays open while browsing communities', () async {
      final ProviderContainer c = await start();
      c.listen(partyChannelDrawerProvider, (_, _) {});
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      );
      final FakeRoute route = c.read(routeStateProvider.notifier) as FakeRoute;
      final FakeRevealSide reveal =
          c.read(currentRevealSideProvider.notifier) as FakeRevealSide;
      drawer
        ..reportShellMode(ChannelPanelMode.drawer, owner: Object())
        ..open();

      // Picking another community reveals its channel list.
      reveal.set(RevealSide.left);
      route.goTo('/channels/g2/c9');
      expect(c.read(partyChannelDrawerProvider), isTrue);

      // Picking a channel goes to content.
      reveal.set(RevealSide.main);
      route.goTo('/channels/g2/c10');
      expect(c.read(partyChannelDrawerProvider), isFalse);

      // A DM, too.
      drawer.open();
      route.goTo('/channels/@me/dm1');
      expect(c.read(partyChannelDrawerProvider), isFalse);
    });

    test('closes when the open channel or DM is picked again, and stays '
        'open while browsing communities', () async {
      final ProviderContainer c = await start();
      c.listen(partyChannelDrawerProvider, (_, _) {});
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      )..reportShellMode(ChannelPanelMode.drawer, owner: Object());
      final FakeRoute route = c.read(routeStateProvider.notifier) as FakeRoute;
      drawer.open();

      // Picking another community opens its remembered channel and keeps
      // the list revealed.
      DrawerNavigationCoordinator.revealDrawer(c);
      route.goTo('/channels/g2/c9');
      await c.pump();
      expect(c.read(partyChannelDrawerProvider), isTrue);

      for (final String open in const <String>[
        '/channels/g2/c9',
        '/channels/@me/dm1',
      ]) {
        route.goTo(open);
        await c.pump();
        drawer.open();
        DrawerNavigationCoordinator.revealDrawer(c);
        await c.pump();
        expect(c.read(partyChannelDrawerProvider), isTrue, reason: open);

        // Picking it again asks for the same route.
        DrawerNavigationCoordinator.prepareForNavigation(c, open);
        route.goTo(open);
        await c.pump();
        expect(c.read(partyChannelDrawerProvider), isFalse, reason: open);
      }
    });

    test('Home from a chat keeps the drawer open although the reveal side '
        'still describes the chat', () async {
      final ProviderContainer c = await start();
      c.listen(partyChannelDrawerProvider, (_, _) {});
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      );
      final FakeRoute route = c.read(routeStateProvider.notifier) as FakeRoute;
      // Upstream syncs the reveal side only after the frame: during the
      // route change it is still the chat's.
      expect(c.read(currentRevealSideProvider), RevealSide.main);
      drawer
        ..reportShellMode(ChannelPanelMode.drawer, owner: Object())
        ..open();
      route.goTo('/channels/@me');
      expect(c.read(partyChannelDrawerProvider), isTrue);
      route.goTo('/channels/g3');
      expect(c.read(partyChannelDrawerProvider), isTrue);
      route.goTo('/channels/@me/dm1/call');
      expect(c.read(partyChannelDrawerProvider), isFalse);
    });

    test('partyRouteClosesChannelDrawer', () {
      for (final (String location, bool closes) in const <(String, bool)>[
        ('/channels/g1/c1', true),
        ('/channels/@me/dm1', true),
        ('/channels/@me/dm1/call', true),
        ('/channels/g1/members', true),
        ('/channels/@explore', true),
        ('/channels/@me', false),
        ('/channels/g1', false),
        ('/settings', false),
      ]) {
        expect(
          partyRouteClosesChannelDrawer(location, RevealSide.main),
          closes,
          reason: location,
        );
        expect(
          partyRouteClosesChannelDrawer(location, RevealSide.left),
          isFalse,
          reason: '$location, revealed',
        );
      }
    });

    test('in a wide window the shortcut undoes itself', () async {
      final ProviderContainer c = await start();
      final PartyChannelDrawerController drawer = c.read(
        partyChannelDrawerProvider.notifier,
      );
      final Object shell = Object();
      drawer.reportShellMode(ChannelPanelMode.docked, owner: shell);
      expect(drawer.toggleFromShortcut(), isTrue);
      expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isTrue);

      // Folded only by the flag, drawer closed: the shortcut docks again.
      drawer.reportShellMode(
        ChannelPanelMode.drawer,
        owner: shell,
        foldedOnlyByPlayer: true,
      );
      expect(drawer.foldedOnlyByPlayer, isTrue);
      expect(drawer.toggleFromShortcut(), isTrue);
      expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isFalse);
      expect(c.read(partyChannelDrawerProvider), isFalse);

      // With the drawer open, it closes the drawer first.
      c.read(partySettingProvider(kPartyChannelPanelHidden).notifier).set(true);
      drawer.open();
      expect(drawer.toggleFromShortcut(), isTrue);
      expect(c.read(partyChannelDrawerProvider), isFalse);
      expect(c.read(partySettingProvider(kPartyChannelPanelHidden)), isTrue);

      // Docked reports never claim the flag alone folds the list.
      drawer.reportShellMode(
        ChannelPanelMode.docked,
        owner: shell,
        foldedOnlyByPlayer: true,
      );
      expect(drawer.foldedOnlyByPlayer, isFalse);
    });
  });

  test('the mention badge follows the taskbar badge count', () async {
    final ProviderContainer c = await start(badge: 3);
    expect(c.read(partyChannelPanelMentionCountProvider), 3);
  });

  group('binding label', () {
    test(r'is Ctrl+\ by default', () async {
      final ProviderContainer c = await start();
      expect(c.read(partyChannelPanelBindingLabelProvider), r'Ctrl+\');
    });

    test("follows the player's own binding", () async {
      final ProviderContainer c = await start(
        keybinds: KeybindPreferencesState(
          customKeybinds: <CustomKeybindEntry>[
            CustomKeybindEntry(
              id: 'custom-1',
              action: keybindActionId(KeybindAction.partyToggleChannelPanel),
              combo: const StoredKeybindCombo(key: 'F9', code: 'F9'),
            ),
          ],
        ),
      );
      expect(c.read(partyChannelPanelBindingLabelProvider), 'F9');
    });

    test('is null when the player removed it', () async {
      final ProviderContainer c = await start(
        keybinds: KeybindPreferencesState(
          customKeybinds: <CustomKeybindEntry>[
            CustomKeybindEntry(
              id: 'off',
              action: keybindActionId(KeybindAction.partyToggleChannelPanel),
              combo: const StoredKeybindCombo(enabled: false),
            ),
          ],
        ),
      );
      expect(c.read(partyChannelPanelBindingLabelProvider), isNull);
    });
  });
}
