import 'dart:collection';

import 'package:fluxer_app/core/theme/fluxer_color_override_scope.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_readability_scope.dart';

export 'package:fluxer_app/party/theme/party_comfort_settings.dart'
    show kPartyLegibleNameColours;

/// How many role colour and surface pairs [partyLegibleNameColor] remembers.
const int kPartyLegibleNameMemoSize = 512;

/// [role] with its HCT tone moved until it reaches [minimum] on [surface]
/// (WCAG 1.4.3 text by default), keeping its hue so a role stays
/// recognisable. A colour that already passes comes back unchanged. A
/// translucent [role] keeps its alpha and is measured as drawn, composited
/// over [surface].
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

/// Name colours that stay readable on the current theme.
extension PartyNameColorX on BuildContext {
  /// The colour to draw a name in [role]'s colour with, at [opacity]: while
  /// "Make dark name colours readable" is on (PartyReadabilityScope), [role]
  /// with its tone moved until the name as drawn (at [opacity], composited)
  /// reaches 4.5:1 on the chat surface, which the member, channel and DM
  /// lists share. Otherwise [role] at [opacity], exactly as upstream draws it.
  ///
  /// Inside a colour override scope (a chat wallpaper of the opposite tone,
  /// the theme editor preview) the name is not lifted: the override keeps
  /// the outer theme's chat surface, which is not what the name is drawn
  /// on, so lifting against it could make the name worse.
  Color partyNameColor(Color role, {double opacity = 1}) {
    final Color drawn = opacity == 1 ? role : role.withValues(alpha: opacity);
    if (!PartyReadabilityScope.legibleNamesOf(this) ||
        FluxerColorOverrideScope.isActiveOf(this)) {
      return drawn;
    }
    return partyLegibleNameColor(drawn, colors.chatBackground);
  }

  /// [partyNameColor] for a role colour that may be missing; null stays
  /// null, so call sites keep their own fallback.
  Color? partyNameColorOrNull(Color? role, {double opacity = 1}) =>
      role == null ? null : partyNameColor(role, opacity: opacity);
}
