import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/window/always_on_top.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Width and height of the button; the same hit area as the title bar's
/// window buttons.
const double kPartyPinButtonWidth = 48;
const double kPartyPinButtonHeight = 32;

const double _kIconSize = 16;
const double _kUnderlineThickness = 2;
const double _kUnderlineWidth = 18;

/// Title-bar button that keeps Party's window on top of other windows.
///
/// The state is shown three ways, not by colour alone: an outline pushpin
/// when off; a filled pushpin with an accent underline when on; and the
/// tooltip and screen reader state ("toggled"). It changes the same setting
/// as the Gaming page's Window switch, and keeps the binding that applies it
/// alive, so the pin works on the sign-in screen too.
class PartyPinButton extends ConsumerStatefulWidget {
  const PartyPinButton({super.key});

  @override
  ConsumerState<PartyPinButton> createState() => _PartyPinButtonState();
}

class _PartyPinButtonState extends ConsumerState<PartyPinButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    ref.watch(partyAlwaysOnTopBindingProvider);
    final bool pinned = ref.watch(partySettingProvider(kPartyAlwaysOnTop));
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String tooltip = pinned
        ? l10n.partyWindowPinTooltipUnpin(productName)
        : l10n.partyWindowPinTooltipPin(productName);
    final Color iconColor = pinned || _hovered
        ? context.colors.textPrimary
        : context.colors.textSecondary;

    return Semantics(
      button: true,
      toggled: pinned,
      label: l10n.partyWindowPinTooltipPin(productName),
      excludeSemantics: true,
      onTap: _toggle,
      child: FluxerTooltip(
        message: tooltip,
        position: FluxerTooltipPosition.below,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: FluxerGestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _toggle,
            child: ColoredBox(
              color: _hovered
                  ? context.colors.backgroundModifierHover
                  : Colors.transparent,
              child: SizedBox(
                width: kPartyPinButtonWidth,
                height: kPartyPinButtonHeight,
                child: Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    Icon(
                      pinned
                          ? PhosphorIconsFill.pushPin
                          : PhosphorIconsRegular.pushPin,
                      size: _kIconSize,
                      color: iconColor,
                    ),
                    if (pinned)
                      Positioned(
                        bottom: 4,
                        child: SizedBox(
                          key: const ValueKey<String>('party-pin-underline'),
                          width: _kUnderlineWidth,
                          height: _kUnderlineThickness,
                          child: ColoredBox(color: context.colors.brandPrimary),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _toggle() {
    final bool pinned = ref.read(partySettingProvider(kPartyAlwaysOnTop));
    ref.read(partySettingProvider(kPartyAlwaysOnTop).notifier).set(!pinned);
  }
}
