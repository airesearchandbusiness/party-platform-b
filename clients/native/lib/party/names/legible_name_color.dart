import 'dart:collection';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/contrast.dart';

/// Device-local: lift role colours that are too dark (or too light) to read
/// on the current theme. On by default.
const PartyBoolSetting kPartyLegibleNameColours = PartyBoolSetting(
  'party_legible_name_colours',
  defaultValue: true,
);

/// How many role colour and surface pairs [partyLegibleNameColor] remembers.
const int kPartyLegibleNameMemoSize = 512;

/// [role] with its HCT tone moved until it reaches [minimum] on [surface]
/// (WCAG 1.4.3 text by default), keeping its hue so a role stays
/// recognisable. A colour that already passes comes back unchanged.
///
/// Results are memoised (least recently used, [kPartyLegibleNameMemoSize]
/// entries), so calling it per message build is cheap: a server has a
/// handful of role colours and a session a handful of themes.
Color partyLegibleNameColor(
  Color role,
  Color surface, {
  double minimum = kWcagMinimumTextContrast,
}) {
  final _NameKey key = (
    role: role.toARGB32(),
    surface: surface.toARGB32(),
    minimum: minimum,
  );
  final Color? hit = _memo.remove(key);
  if (hit != null) {
    _memo[key] = hit;
    return hit;
  }
  final Color result = surface.a < 1
      ? role
      : ensureContrast(role, surface, minimum);
  _memo[key] = result;
  if (_memo.length > kPartyLegibleNameMemoSize) {
    _memo.remove(_memo.keys.first);
  }
  return result;
}

typedef _NameKey = ({int role, int surface, double minimum});

// Insertion-ordered; a hit is moved to the end, so the first key is the
// least recently used.
final LinkedHashMap<_NameKey, Color> _memo = LinkedHashMap<_NameKey, Color>();

/// Whether [partyLegibleNameColor] currently remembers the pair.
@visibleForTesting
bool debugPartyLegibleNameMemoContains(
  Color role,
  Color surface, {
  double minimum = kWcagMinimumTextContrast,
}) => _memo.containsKey((
  role: role.toARGB32(),
  surface: surface.toARGB32(),
  minimum: minimum,
));

/// Empties the memo of [partyLegibleNameColor].
@visibleForTesting
void debugClearPartyLegibleNameMemo() => _memo.clear();

/// Publishes [kPartyLegibleNameColours] to the widgets below it, so
/// [PartyNameColorX.partyNameColor] can read it from a [BuildContext].
///
/// The app puts one above every route (app.dart). Reading it is one
/// inherited-widget lookup, and only the name sites rebuild when the switch
/// changes. Without a scope above them (isolated widget tests), names use
/// the setting's default.
class PartyLegibleNamesScope extends ConsumerWidget {
  const PartyLegibleNamesScope({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) => _PartyLegibleNames(
    enabled: ref.watch(partySettingProvider(kPartyLegibleNameColours)),
    child: child,
  );
}

class _PartyLegibleNames extends InheritedWidget {
  const _PartyLegibleNames({required this.enabled, required super.child});

  final bool enabled;

  @override
  bool updateShouldNotify(_PartyLegibleNames oldWidget) =>
      enabled != oldWidget.enabled;
}

/// Name colours that stay readable on the current theme.
extension PartyNameColorX on BuildContext {
  /// The colour to draw a name in [role]'s colour with: [role] lifted to
  /// 4.5:1 on the chat surface (which the member, channel and DM lists
  /// share) while "Make dark name colours readable" is on, else [role]
  /// itself.
  Color partyNameColor(Color role) {
    final bool enabled =
        dependOnInheritedWidgetOfExactType<_PartyLegibleNames>()?.enabled ??
        kPartyLegibleNameColours.defaultValue;
    return enabled ? partyLegibleNameColor(role, colors.chatBackground) : role;
  }

  /// [partyNameColor] for a role colour that may be missing; null stays
  /// null, so call sites keep their own fallback.
  Color? partyNameColorOrNull(Color? role) =>
      role == null ? null : partyNameColor(role);
}
