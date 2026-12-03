import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';
import 'package:fluxer_app/party/window/pin_button.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/fake_window_manager.dart';

final String _productName = InstanceRuntimeConfig.defaults.productName;

Future<ProviderContainer> _pump(WidgetTester tester) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      child: const Scaffold(body: Center(child: PartyPinButton())),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(tester.element(find.byType(PartyPinButton)));
}

IconData _icon(WidgetTester tester) => tester
    .widget<Icon>(
      find.descendant(
        of: find.byType(PartyPinButton),
        matching: find.byType(Icon),
      ),
    )
    .icon!;

Finder _underline() =>
    find.byKey(const ValueKey<String>('party-pin-underline'));

String _tooltip(WidgetTester tester) =>
    tester.widget<FluxerTooltip>(find.byType(FluxerTooltip)).message!;

void main() {
  testWidgets(
    'off: outline pushpin, no underline, not toggled, offers to pin',
    (WidgetTester tester) async {
      fakeAlwaysOnTopChannel();
      final SemanticsHandle semantics = tester.ensureSemantics();
      await _pump(tester);

      expect(_icon(tester), PhosphorIconsRegular.pushPin);
      expect(_underline(), findsNothing);
      expect(_tooltip(tester), testL10n.partyWindowPinTooltipPin(_productName));
      expect(
        tester.getSemantics(find.byType(PartyPinButton)),
        isSemantics(
          label: testL10n.partyWindowPinTooltipPin(_productName),
          isButton: true,
          hasToggledState: true,
          isToggled: false,
          hasTapAction: true,
        ),
      );
      semantics.dispose();
    },
  );

  testWidgets('a tap pins: filled pushpin with underline, toggled, offers to '
      'unpin, and the window is kept on top; a second tap unpins', (
    WidgetTester tester,
  ) async {
    final List<bool> pins = fakeAlwaysOnTopChannel();
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = await _pump(tester);
    expect(pins, <bool>[false]);

    await tester.tap(find.byType(PartyPinButton));
    await tester.pump();

    expect(container.read(partySettingProvider(kPartyAlwaysOnTop)), isTrue);
    expect(_icon(tester), PhosphorIconsFill.pushPin);
    expect(_underline(), findsOneWidget);
    expect(_tooltip(tester), testL10n.partyWindowPinTooltipUnpin(_productName));
    expect(
      tester.getSemantics(find.byType(PartyPinButton)),
      isSemantics(hasToggledState: true, isToggled: true, isButton: true),
    );
    expect(pins, <bool>[false, true]);

    await tester.tap(find.byType(PartyPinButton));
    await tester.pump();

    expect(container.read(partySettingProvider(kPartyAlwaysOnTop)), isFalse);
    expect(_icon(tester), PhosphorIconsRegular.pushPin);
    expect(_underline(), findsNothing);
    expect(
      tester.getSemantics(find.byType(PartyPinButton)),
      isSemantics(hasToggledState: true, isToggled: false, isButton: true),
    );
    expect(pins, <bool>[false, true, false]);
    semantics.dispose();
  });

  testWidgets('the screen reader tap action toggles too', (
    WidgetTester tester,
  ) async {
    fakeAlwaysOnTopChannel();
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = await _pump(tester);

    tester.semantics.tap(
      find.semantics.byLabel(testL10n.partyWindowPinTooltipPin(_productName)),
    );
    await tester.pump();

    expect(container.read(partySettingProvider(kPartyAlwaysOnTop)), isTrue);
    semantics.dispose();
  });

  testWidgets('the hit area matches the title bar window buttons', (
    WidgetTester tester,
  ) async {
    fakeAlwaysOnTopChannel();
    await _pump(tester);

    expect(
      tester.getSize(find.byType(PartyPinButton)),
      const Size(kPartyPinButtonWidth, kPartyPinButtonHeight),
    );
  });
}
