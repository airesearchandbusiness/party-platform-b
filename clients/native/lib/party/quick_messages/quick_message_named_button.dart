import 'package:fluxer_app/material_ui.dart';

/// Gives the icon button [child] one name and a focus state screen readers
/// can follow.
///
/// The shared desktop icon button is read twice when it has a tooltip, and
/// the shared buttons never report that they hold the keyboard focus. So
/// their semantics are left out, and this node says the name and the focus.
class QuickMessageNamedButton extends StatefulWidget {
  const QuickMessageNamedButton({
    required this.label,
    required this.onPressed,
    required this.child,
    super.key,
  });

  final String label;

  /// What [child] does when pressed; null when it is off.
  final VoidCallback? onPressed;
  final Widget child;

  @override
  State<QuickMessageNamedButton> createState() =>
      _QuickMessageNamedButtonState();
}

class _QuickMessageNamedButtonState extends State<QuickMessageNamedButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final bool enabled = widget.onPressed != null;
    return Semantics(
      container: true,
      excludeSemantics: true,
      button: true,
      enabled: enabled,
      focusable: enabled,
      focused: enabled && _focused,
      label: widget.label,
      onTap: widget.onPressed,
      // Only watches: the button inside takes the focus.
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        includeSemantics: false,
        onFocusChange: (bool focused) => setState(() => _focused = focused),
        child: widget.child,
      ),
    );
  }
}
