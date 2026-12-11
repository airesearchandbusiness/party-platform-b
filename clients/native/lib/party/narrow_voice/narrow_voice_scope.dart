import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_layout.dart';

/// Marks the subtree of the narrow voice page.
///
/// The participant grid reads it to lay people out in a column, the HUD's
/// fade wrapper reads it to keep names and controls in view, and the
/// desktop tile reads it (through [partyNarrowVoiceAvatarLift]) to keep the
/// avatar clear of the name. The wide stage and the touch layout never
/// have it.
class PartyNarrowVoiceScope extends InheritedWidget {
  const PartyNarrowVoiceScope({
    required this.narrow,
    required super.child,
    super.key,
  });

  /// Whether the subtree is the narrow voice page.
  final bool narrow;

  /// Whether [context] is inside a narrow voice page; false without a scope.
  static bool isNarrow(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<PartyNarrowVoiceScope>()
          ?.narrow ??
      false;

  @override
  bool updateShouldNotify(PartyNarrowVoiceScope oldWidget) =>
      narrow != oldWidget.narrow;
}

/// How far a desktop tile at [context] lifts its avatar and speaking ring
/// off the bottom edge: the name band at the current text scale inside a
/// narrow voice page when the tile [showsAvatar], else 0.
///
/// On the narrow page the name never fades, so without this the plate
/// would cover the lower part of the avatar and its talking ring in every
/// audio row. Camera and screen-share tiles keep upstream's layout.
double partyNarrowVoiceAvatarLift(
  BuildContext context, {
  required bool showsAvatar,
}) {
  if (!showsAvatar || !PartyNarrowVoiceScope.isNarrow(context)) {
    return 0;
  }
  return partyNarrowVoiceNameplateBand(
    MediaQuery.textScalerOf(context).scale(14) / 14,
  );
}
