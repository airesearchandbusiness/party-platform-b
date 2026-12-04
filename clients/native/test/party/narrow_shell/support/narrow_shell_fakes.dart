import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/badge/app_icon_badge.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_provider.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/shell/providers/drawer/reveal_side_provider.dart';

/// A route the test moves by hand.
class FakeRoute extends RouteStateNotifier {
  FakeRoute(this._value);

  RouteState _value;

  @override
  RouteState build() => _value;

  void goTo(String location) {
    _value = routeAt(location);
    state = _value;
  }
}

RouteState routeAt(String location) => RouteState(
  location: location,
  activeBranchLocation: location,
  activeBranchIndex: 0,
  kind: classifyRoute(location),
  guildId: extractGuildId(location),
  channelId: extractChannelId(location),
);

/// Upstream's drawer reveal intent, set by the test.
class FakeRevealSide extends CurrentRevealSide {
  @override
  RevealSide build() => RevealSide.main;

  @override
  void set(RevealSide side) => state = side;
}

class FakeAppIconBadge extends AppIconBadge {
  FakeAppIconBadge(this._count);

  final int _count;

  @override
  AppIconBadgeValue? build() => AppIconBadgeValue(count: _count);

  void setCount(int count) => state = AppIconBadgeValue(count: count);
}

class FakeKeybindPreferences extends KeybindPreferences {
  FakeKeybindPreferences([this._value = const KeybindPreferencesState()]);

  final KeybindPreferencesState _value;

  @override
  KeybindPreferencesState build() => _value;
}

/// What the narrow shell reads from outside Party: a route at
/// [location], a drawer reveal intent, a taskbar badge of [badge].
List<Override> narrowShellOverrides({
  String location = '/channels/g1/c1',
  int badge = 0,
  KeybindPreferencesState keybinds = const KeybindPreferencesState(),
}) => <Override>[
  routeStateProvider.overrideWith(() => FakeRoute(routeAt(location))),
  currentRevealSideProvider.overrideWith(FakeRevealSide.new),
  appIconBadgeProvider.overrideWith(() => FakeAppIconBadge(badge)),
  keybindPreferencesProvider.overrideWith(
    () => FakeKeybindPreferences(keybinds),
  ),
];
