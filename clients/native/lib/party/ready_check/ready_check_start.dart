// The ways to start a ready check: a button by the voice controls, an item
// in the call menu, a row in the phone's call settings, and a key.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/voice_channel_control_panel_settings.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_decision.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_seams.dart';
import 'package:fluxer_app/party/ready_check/ready_check_text.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const PhosphorIconData kReadyCheckIcon = PhosphorIconsFill.listChecks;

/// The reason the start controls are disabled, null when they work. Only
/// what can be read at once; anything else is a toast after the click.
/// "Offline" is left to the toast too: the connection comes and goes in a
/// second, and a button that flickers with it is worse.
final Provider<ReadyCheckStartBlockKind?> readyCheckStartDisabledProvider =
    Provider.autoDispose<ReadyCheckStartBlockKind?>((Ref ref) {
      final bool connected = ref.watch(readyCheckConnectedProvider);
      if (!connected || ref.watch(readyCheckCallProvider) == null) {
        return ReadyCheckStartBlockKind.notInCall;
      }
      final (bool running, bool starting) = ref.watch(
        readyCheckActivityProvider.select(
          (ReadyCheckActivityState s) => (s.running, s.starting),
        ),
      );
      return decideReadyCheckVisibleBlock(
        connected: true,
        online: true,
        checkRunning: running,
        starting: starting,
        othersInCall: ref.watch(readyCheckOthersInCallProvider),
      );
    }, name: 'readyCheckStartDisabledProvider');

String? _disabledReason(BuildContext context, WidgetRef ref) {
  final ReadyCheckStartBlockKind? kind = ref.watch(
    readyCheckStartDisabledProvider,
  );
  return kind == null
      ? null
      : readyCheckBlockText(
          FluxerLocalizations.of(context),
          ReadyCheckStartBlock(kind),
        );
}

/// Starts a ready check in the current call, or says in a toast why not.
/// [close] closes the menu or sheet the click came from first.
void partyStartReadyCheck(WidgetRef ref, {VoidCallback? close}) {
  // Read before closing: the ref goes away with the menu.
  final ReadyCheckController controller = ref.read(
    readyCheckControllerProvider.notifier,
  );
  close?.call();
  unawaited(controller.start());
}

/// The one ready check key: starts a check, or answers Ready to someone
/// else's. False outside a call, so the key stays free for others there.
bool partyReadyCheckKeyPressed(WidgetRef ref) {
  final ReadyCheckCall? call = ref.read(readyCheckCallProvider);
  if (call == null) {
    return false;
  }
  final ReadyCheckController controller = ref.read(
    readyCheckControllerProvider.notifier,
  );
  switch (readyCheckKeyAction(
    ref.read(readyCheckControllerProvider),
    call.accountId,
    hiddenRunning: controller.hiddenCheckRunning,
  )) {
    case ReadyCheckKeyAction.start:
      unawaited(controller.start());
    case ReadyCheckKeyAction.answerReady:
      unawaited(controller.answer(ReadyAnswer.ready));
    case ReadyCheckKeyAction.explainHidden:
      controller.explainHiddenCheck();
    case ReadyCheckKeyAction.none:
      break;
  }
  return true;
}

/// The button beside camera and screen share in the voice status area.
class PartyReadyCheckButton extends ConsumerWidget {
  const PartyReadyCheckButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? reason = _disabledReason(context, ref);
    return UserPanelMediaButton(
      icon: const PhosphorIcon(kReadyCheckIcon),
      enabled: reason == null,
      // Also the button's label for a screen reader, so a disabled button
      // says why there too.
      tooltip: reason == null
          ? l10n.partyReadyCheckStartLabel
          : l10n.partyReadyCheckStartBlocked(reason),
      onPressed: reason == null ? () => partyStartReadyCheck(ref) : null,
    );
  }
}

/// The item in the call's More options menu.
class PartyReadyCheckMenuItem extends ConsumerWidget {
  const PartyReadyCheckMenuItem({required this.onClose, super.key});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? reason = _disabledReason(context, ref);
    return FluxerMenuItem(
      label: FluxerLocalizations.of(context).partyReadyCheckStartLabel,
      hint: reason,
      icon: kReadyCheckIcon,
      enabled: reason == null,
      onPressed: () => partyStartReadyCheck(ref, close: onClose),
    );
  }
}

/// The row in the phone's call settings.
///
/// It leaves the settings open: they are a part of the call page, not a
/// sheet on top of it, so there is nothing to pop but the call itself. The
/// bar appears above them either way.
class PartyReadyCheckListRow extends ConsumerWidget {
  const PartyReadyCheckListRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String title = l10n.partyReadyCheckStartLabel;
    final String? reason = _disabledReason(context, ref);
    const Widget icon = VoicePanelListIcon(icon: kReadyCheckIcon);
    if (reason == null) {
      return FluxerListRow(
        leading: icon,
        title: title,
        subtitle: l10n.partyReadyCheckStartDescription,
        onTap: () => partyStartReadyCheck(ref),
      );
    }
    return Semantics(
      container: true,
      button: true,
      enabled: false,
      label: l10n.partyReadyCheckStartBlocked(reason),
      child: ExcludeSemantics(
        child: FluxerListRow(
          leading: icon,
          title: title,
          // Not the one-line subtitle: a reason must be readable in full.
          subtitleWidget: Text(
            reason,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
