import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/badge/app_icon_badge.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_provider.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/shell/providers/drawer/drawer_providers.dart';
import 'package:fluxer_app/features/shell/providers/drawer/reveal_side_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Where communities and channels sit in the desktop shell.
enum ChannelPanelMode {
  /// Beside the content, as upstream lays it out.
  docked,

  /// Folded into a drawer; the content fills the window and the voice
  /// controls stay pinned at the bottom.
  drawer,
}

/// Below this width the channel list folds into a drawer.
const double kChannelPanelDrawerBelowWidth = 720;

/// From this width a folded channel list docks again. The 40 px gap keeps a
/// window dragged around 720 px from flipping layout on every frame.
const double kChannelPanelDockFromWidth = 760;

/// The player folded the channel list away in a window wide enough to show
/// it (Ctrl+\ or the Gaming page). Device-local; off by default.
const PartyBoolSetting kPartyChannelPanelHidden = PartyBoolSetting(
  'party_channel_panel_hidden',
  defaultValue: false,
);

/// The channel panel's mode at [width] logical pixels: a drawer below
/// [kChannelPanelDrawerBelowWidth], docked from [kChannelPanelDockFromWidth],
/// and [previous] in between, so a resize across the boundary changes the
/// layout once. Always a drawer when [manuallyHidden].
ChannelPanelMode resolveChannelPanelMode({
  required double width,
  required bool manuallyHidden,
  ChannelPanelMode previous = ChannelPanelMode.docked,
}) {
  if (manuallyHidden || width < kChannelPanelDrawerBelowWidth) {
    return ChannelPanelMode.drawer;
  }
  if (width >= kChannelPanelDockFromWidth) {
    return ChannelPanelMode.docked;
  }
  return previous;
}

/// Whether the channel panel can fold on this platform: desktops only.
/// Phones and tablets keep their own shells unchanged.
bool partyChannelPanelFoldsOn(TargetPlatform platform) => switch (platform) {
  TargetPlatform.windows ||
  TargetPlatform.linux ||
  TargetPlatform.macOS => true,
  _ => false,
};

/// Whether navigation to [location] should close the open drawer: it shows
/// content (a channel, a DM, a call, the member list, discovery) and the
/// navigation did not ask to keep the channel list revealed ([revealSide]
/// left, as picking a community does).
///
/// Decided from the destination, because upstream syncs the reveal side for
/// a route only after the frame: read during the route change, it can still
/// describe the previous route. A community or the DM list
/// ([RouteKind.channelsRoot]) keeps the drawer open whatever that stale
/// value says, so the player can pick a channel there.
bool partyRouteClosesChannelDrawer(String location, RevealSide revealSide) {
  if (revealSide == RevealSide.left) {
    return false;
  }
  return switch (classifyRoute(location)) {
    RouteKind.chat ||
    RouteKind.dmCall ||
    RouteKind.guildMembers ||
    RouteKind.discover => true,
    RouteKind.channelsRoot || RouteKind.nonChannel => false,
  };
}

/// Whether the drawer is open. Not persisted: every launch starts closed.
///
/// Closes after navigation to content (see [partyRouteClosesChannelDrawer]),
/// the same rule the phone drawer follows: browsing to another community
/// keeps it open so the player can pick a channel there. Picking what is
/// already open closes it too.
final class PartyChannelDrawerController extends Notifier<bool> {
  ChannelPanelMode? _shellMode;
  bool _foldedOnlyByPlayer = false;
  Object? _shellOwner;

  @override
  bool build() {
    ref
      ..listen<String>(shellLocationProvider, (String? previous, String next) {
        if (previous != next) {
          _closeForContent(next);
        }
      })
      // Picking the channel or DM that is already open changes no route.
      // Upstream still asks for its content to be revealed and nudges.
      ..listen<int>(drawerRevealSyncTriggerProvider, (_, _) {
        _closeForContent(ref.read(shellLocationProvider));
      });
    return false;
  }

  void _closeForContent(String location) {
    if (state &&
        partyRouteClosesChannelDrawer(
          location,
          ref.read(currentRevealSideProvider),
        )) {
      state = false;
    }
  }

  /// The mode of the mounted desktop shell; null when none is mounted (a
  /// phone or tablet layout) or the panel is collapsed for a full-screen
  /// stream.
  ChannelPanelMode? get shellMode => _shellMode;

  /// Whether the drawer exists only because the player hid the list: the
  /// window alone is wide enough to dock it.
  bool get foldedOnlyByPlayer => _foldedOnlyByPlayer;

  /// Called by the shell [owner] when it resolves its mode, with whether
  /// only the player's hide flag folds it ([foldedOnlyByPlayer]). Does not
  /// notify: it runs during layout, and nothing rebuilds from it.
  void reportShellMode(
    ChannelPanelMode? mode, {
    required Object owner,
    bool foldedOnlyByPlayer = false,
  }) {
    _shellOwner = owner;
    _shellMode = mode;
    _foldedOnlyByPlayer = mode == ChannelPanelMode.drawer && foldedOnlyByPlayer;
  }

  /// Called when the shell [owner] goes away; a newer shell's report stays.
  void detachShell(Object owner) {
    if (identical(owner, _shellOwner)) {
      _shellOwner = null;
      _shellMode = null;
      _foldedOnlyByPlayer = false;
    }
  }

  void open() {
    if (_shellMode == ChannelPanelMode.drawer) {
      state = true;
    }
  }

  void close() {
    state = false;
  }

  void toggle() {
    if (state) {
      close();
    } else {
      open();
    }
  }

  /// The channel-panel shortcut, its own inverse at every width. Docked, it
  /// hides the panel (remembered on this device); folded only by that flag
  /// in a wide window, with the drawer closed, it docks the panel again. In
  /// a narrow window it opens and closes the drawer. False when there is no
  /// desktop shell to act on, so the key reaches whatever else wants it.
  bool toggleFromShortcut() {
    switch (_shellMode) {
      case null:
        return false;
      case ChannelPanelMode.docked:
        _setHidden(hidden: true);
        return true;
      case ChannelPanelMode.drawer:
        if (!state && _foldedOnlyByPlayer) {
          _setHidden(hidden: false);
        } else {
          toggle();
        }
        return true;
    }
  }

  void _setHidden({required bool hidden}) {
    ref
        .read(partySettingProvider(kPartyChannelPanelHidden).notifier)
        .set(hidden);
  }

  /// The drawer header's "Show channels permanently": docks the panel again
  /// where the window is wide enough.
  void showPermanently() {
    _setHidden(hidden: false);
    close();
  }
}

final NotifierProvider<PartyChannelDrawerController, bool>
partyChannelDrawerProvider =
    NotifierProvider<PartyChannelDrawerController, bool>(
      PartyChannelDrawerController.new,
      name: 'partyChannelDrawer',
    );

/// The count on the taskbar badge (mentions, unread DMs and friend
/// requests), shown on the channels button while the list is folded away.
final Provider<int> partyChannelPanelMentionCountProvider = Provider<int>(
  (Ref ref) => ref.watch(
    appIconBadgeProvider.select((AppIconBadgeValue? badge) {
      final int count = badge?.count ?? 0;
      return count > 0 ? count : 0;
    }),
  ),
  name: 'partyChannelPanelMentionCount',
);

/// The label of the shortcut bound to the channel panel (for example
/// "Ctrl+\"), following the player's own bindings; null when unbound.
final Provider<String?> partyChannelPanelBindingLabelProvider =
    Provider<String?>((Ref ref) {
      final KeybindPreferencesState preferences = ref.watch(
        keybindPreferencesProvider,
      );
      for (final DefaultKeybind entry in resolveEffectiveKeybinds(
        defaults: buildDefaultKeybinds(),
        customKeybinds: preferences.customKeybinds,
        disableBuiltinKeybinds: preferences.disableBuiltinKeybinds,
      )) {
        if (entry.action == KeybindAction.partyToggleChannelPanel &&
            entry.combo.hasTrigger) {
          return formatKeybindComboLabel(entry.combo);
        }
      }
      return null;
    }, name: 'partyChannelPanelBindingLabel');
