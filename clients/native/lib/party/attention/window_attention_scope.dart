import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';

/// Carries [contentAnimationActiveProvider] down the tree, so leaf widgets
/// such as avatars and emoji can follow it without a [ProviderScope] and
/// only the widgets that read it rebuild when it changes.
class WindowAttentionScope extends InheritedWidget {
  const WindowAttentionScope({
    required this.contentAnimationActive,
    required super.child,
    super.key,
  });

  final bool contentAnimationActive;

  /// True without a scope (tests, previews, other entry points), which keeps
  /// the upstream behaviour.
  static bool contentAnimationActiveOf(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<WindowAttentionScope>()
            ?.contentAnimationActive ??
        true;
  }

  @override
  bool updateShouldNotify(WindowAttentionScope oldWidget) =>
      oldWidget.contentAnimationActive != contentAnimationActive;
}

/// Publishes [contentAnimationActiveProvider] as a [WindowAttentionScope].
/// Mounted once, inside the app's root builder.
class WindowAttentionBinding extends ConsumerWidget {
  const WindowAttentionBinding({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return WindowAttentionScope(
      contentAnimationActive: ref.watch(contentAnimationActiveProvider),
      child: child,
    );
  }
}

/// Holds animated images in [child] on their current frame while
/// [WindowAttentionScope] says content should not animate, and lets them play
/// again as soon as it may.
///
/// Uses [TickerMode], which Flutter's [Image] honours by keeping its last
/// frame and stopping the decoder, so the user sees a still frame, never a
/// blank. Wrap only the animated image itself: every ticker below this widget
/// stops while it is paused.
class PauseWhenUnfocused extends StatelessWidget {
  const PauseWhenUnfocused({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TickerMode(
      enabled: WindowAttentionScope.contentAnimationActiveOf(context),
      child: child,
    );
  }
}
