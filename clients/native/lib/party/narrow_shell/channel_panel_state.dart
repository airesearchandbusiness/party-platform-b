import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/badge/app_icon_badge.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/shell/providers/drawer/reveal_side_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Where servers and channels sit in the desktop shell.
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

/// Whether the drawer is open. Not persisted: every launch starts closed.
///
/// Closes after navigation to content (a channel, a DM, a call), the same
/// rule the phone drawer follows: browsing to another server keeps it open
/// so the player can pick a channel there.
final class PartyChannelDrawerController extends Notifier<bool> {
  ChannelPanelMode? _shellMode;
  Object? _shellOwner;

  @override
  bool build() {
    ref.listen<String>(shellLocationProvider, (String? previous, String next) {
      if (state &&
          previous != next &&
          ref.read(currentRevealSideProvider) == RevealSide.main) {
        state = false;
      }
    });
    return false;
  }

  /// The mode of the mounted desktop shell; null when none is mounted (a
  /// phone layout) or the panel is collapsed for a full-screen stream.
  ChannelPanelMode? get shellMode => _shellMode;

  /// Called by the shell [owner] when it resolves its mode. Does not
  /// notify: it runs during layout, and nothing rebuilds from it.
  void reportShellMode(ChannelPanelMode? mode, {required Object owner}) {
    _shellOwner = owner;
    _shellMode = mode;
  }

  /// Called when the shell [owner] goes away; a newer shell's report stays.
  void detachShell(Object owner) {
    if (identical(owner, _shellOwner)) {
      _shellOwner = null;
      _shellMode = null;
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

  /// The channel-panel shortcut: hides the docked panel (remembered on this
  /// device), or opens and closes the drawer. False when there is no
  /// desktop shell to act on.
  bool toggleFromShortcut() {
    switch (_shellMode) {
      case null:
        return false;
      case ChannelPanelMode.docked:
        ref
            .read(partySettingProvider(kPartyChannelPanelHidden).notifier)
            .set(true);
        return true;
      case ChannelPanelMode.drawer:
        toggle();
        return true;
    }
  }

  /// The drawer header's "Show channels permanently": docks the panel again
  /// where the window is wide enough.
  void showPermanently() {
    ref
        .read(partySettingProvider(kPartyChannelPanelHidden).notifier)
        .set(false);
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
