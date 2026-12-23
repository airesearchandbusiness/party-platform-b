import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isHandheldVoiceOverlay;
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/call_time/break_reminder_controller.dart';
import 'package:fluxer_app/party/call_time/call_time_format.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// The widest the card gets, and the least room beside it.
const double kBreakCardMaxWidth = 420;
const double kBreakCardSideGap = 16;

/// Places the break suggestion over the shell; empty while there is none.
/// A child of the shell's Stack. Clicks beside the card reach the page.
class PartyBreakReminderLayer extends ConsumerWidget {
  const PartyBreakReminderLayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final BreakReminderView view = ref.watch(breakReminderProvider);
    // The phone's full-screen call. The provider alone is also true on
    // desktop whenever the call's own page is open, so the check of the
    // context must stay.
    final bool phoneCallPage =
        isHandheldVoiceOverlay(context) &&
        ref.watch(handheldVoiceImmersiveProvider);
    // The ready check bar takes the same place and has two minutes to be
    // answered. The suggestion stays due and comes back after it.
    final bool readyCheck =
        view.visible &&
        ref.watch(
          readyCheckControllerProvider.select(
            (ReadyCheckState s) => s.check != null,
          ),
        );
    return Positioned.fill(
      child: view.visible && !phoneCallPage && !readyCheck
          ? _Placement(child: _BreakCard(played: view.played))
          : const SizedBox.shrink(),
    );
  }
}

/// Top centre, under the channel header and above the message box.
class _Placement extends StatelessWidget {
  const _Placement({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final FluxerLayoutTheme layout = context.layout;
    final EdgeInsets safe = MediaQuery.paddingOf(context);
    final double keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(
        top: safe.top + layout.headerHeight + layout.s2,
        left: safe.left + kBreakCardSideGap,
        right: safe.right + kBreakCardSideGap,
        bottom: math.max(safe.bottom, keyboard) + layout.s2,
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kBreakCardMaxWidth),
          child: child,
        ),
      ),
    );
  }
}

class _BreakCard extends ConsumerStatefulWidget {
  const _BreakCard({required this.played});

  final Duration played;

  @override
  ConsumerState<_BreakCard> createState() => _BreakCardState();
}

class _BreakCardState extends ConsumerState<_BreakCard> {
  final FocusNode _focus = FocusNode(
    debugLabel: 'BreakReminderCard',
    canRequestFocus: false,
    skipTraversal: true,
  );
  bool _focusInside = false;

  /// What had focus before the player tabbed or clicked into the card.
  /// Kept here because Tab past the end of a page clears the page's own
  /// memory of it. Never the root scope: that holds focus only while Party's
  /// window has none, so switching to the game and back must not count.
  FocusNode? _returnFocus;

  @override
  void initState() {
    super.initState();
    _rememberFocus();
    FocusManager.instance.addListener(_rememberFocus);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_rememberFocus);
    _focus.dispose();
    super.dispose();
  }

  void _rememberFocus() {
    final FocusNode? current = FocusManager.instance.primaryFocus;
    if (current != null &&
        current != FocusManager.instance.rootScope &&
        !_focus.hasFocus) {
      _returnFocus = current;
    }
  }

  void _onFocusChange(bool inside) {
    if (mounted && inside != _focusInside) {
      setState(() => _focusInside = inside);
    }
  }

  /// Runs [answer] after handing focus back to where it was before it came
  /// into the card. When that is gone, focus only leaves the card: the setter
  /// cannot pick another of its buttons.
  void _leave(void Function(BreakReminderController controller) answer) {
    if (_focus.hasFocus) {
      _focus.descendantsAreFocusable = false;
      final FocusNode? target = _returnFocus;
      if (target != null && target.context != null && target.canRequestFocus) {
        target.requestFocus();
      }
    }
    answer(ref.read(breakReminderProvider.notifier));
  }

  void _gotIt() =>
      _leave((BreakReminderController controller) => controller.gotIt());

  void _snooze() =>
      _leave((BreakReminderController controller) => controller.snooze());

  void _turnOff() {
    final String message = FluxerLocalizations.of(
      context,
    ).partyBreakTurnedOffToast;
    _leave((BreakReminderController controller) => controller.turnOff());
    ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(message: message, duration: const Duration(seconds: 5)),
        );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerLayoutTheme layout = context.layout;
    final FluxerButtonSize size = usesDesktopPointerUi(context)
        ? FluxerButtonSize.compact
        : FluxerButtonSize.regular;
    final Duration rounded = Duration(
      minutes: widget.played.inMinutes ~/ 5 * 5,
    );
    // Escape is "Got it" only while focus is inside. Elsewhere the layer is
    // off the stack and Escape keeps its normal meaning.
    return FluxerLayer(
      active: _focusInside,
      onClose: _gotIt,
      child: Focus(
        focusNode: _focus,
        onFocusChange: _onFocusChange,
        child: FocusTraversalGroup(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.colors.backgroundPrimary,
              borderRadius: layout.radiusLg,
              border: Border.all(color: context.colors.borderColor),
            ),
            child: Material(
              type: MaterialType.transparency,
              child: SingleChildScrollView(
                padding: EdgeInsets.all(layout.s4),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Semantics(
                      container: true,
                      liveRegion: true,
                      child: Text(
                        l10n.partyBreakCardText(callTimeWords(l10n, rounded)),
                        style: context.textStyles.bodySmall.copyWith(
                          color: context.colors.textPrimary,
                        ),
                      ),
                    ),
                    SizedBox(height: layout.s3),
                    Wrap(
                      spacing: layout.s2,
                      runSpacing: layout.s2,
                      children: <Widget>[
                        FluxerButton.secondary(
                          label: l10n.partyBreakGotIt,
                          size: size,
                          fitContent: true,
                          onPressed: _gotIt,
                        ),
                        FluxerButton.secondary(
                          label: l10n.partyBreakSnooze,
                          size: size,
                          fitContent: true,
                          onPressed: _snooze,
                        ),
                        FluxerButton.secondary(
                          label: l10n.partyBreakTurnOff,
                          size: size,
                          fitContent: true,
                          onPressed: _turnOff,
                        ),
                      ],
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
}
