import 'package:fluxer_app/material_ui.dart';

/// Marks the subtree of the narrow voice page.
///
/// The participant grid reads it to lay people out in a column, and the
/// HUD's fade wrapper reads it to keep names and controls in view. The wide
/// stage and the touch layout never have it.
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
