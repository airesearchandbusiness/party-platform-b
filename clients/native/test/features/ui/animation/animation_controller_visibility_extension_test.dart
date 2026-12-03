import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/animation/animation_controller_visibility_extension.dart';
import 'package:fluxer_app/material_ui.dart';

void main() {
  testWidgets('syncWithVisibility pauses when animations are disabled', (
    WidgetTester tester,
  ) async {
    final AnimationController controller = AnimationController(
      vsync: const TestVSync(),
      duration: const Duration(milliseconds: 400),
    );
    addTearDown(controller.dispose);

    controller.syncWithVisibility(isVisible: true);
    expect(controller.isAnimating, isTrue);

    controller.syncWithVisibility(isVisible: true, animationsEnabled: false);
    expect(controller.isAnimating, isFalse);

    controller.syncWithVisibility(isVisible: true);
    expect(controller.isAnimating, isTrue);

    controller.syncWithVisibility(isVisible: false);
    expect(controller.isAnimating, isFalse);
  });

  testWidgets('syncWithVisibility parks on restingValue when not foreground', (
    WidgetTester tester,
  ) async {
    final AnimationController controller = AnimationController(
      vsync: const TestVSync(),
      duration: const Duration(milliseconds: 400),
    );
    addTearDown(controller.dispose);

    controller
      ..syncWithVisibility(isVisible: true, isForeground: true)
      ..value = 0.8
      ..syncWithVisibility(isVisible: true, isForeground: true);
    expect(controller.isAnimating, isTrue);

    controller.syncWithVisibility(
      isVisible: true,
      isForeground: false,
      restingValue: 0.5,
    );
    expect(controller.isAnimating, isFalse);
    expect(controller.value, 0.5);

    controller.syncWithVisibility(isVisible: true, isForeground: true);
    expect(controller.isAnimating, isTrue);
  });

  testWidgets('syncWithVisibility stops in place when hidden or disabled', (
    WidgetTester tester,
  ) async {
    final AnimationController controller = AnimationController(
      vsync: const TestVSync(),
      duration: const Duration(milliseconds: 400),
    );
    addTearDown(controller.dispose);

    controller
      ..repeat()
      ..value = 0.8
      ..repeat()
      ..syncWithVisibility(
        isVisible: false,
        isForeground: false,
        restingValue: 0.5,
      );
    expect(controller.isAnimating, isFalse);
    expect(controller.value, moreOrLessEquals(0.8));

    controller
      ..repeat()
      ..syncWithVisibility(
        isVisible: true,
        animationsEnabled: false,
        isForeground: false,
        restingValue: 0.5,
      );
    expect(controller.isAnimating, isFalse);
    expect(controller.value, moreOrLessEquals(0.8));
  });
}
