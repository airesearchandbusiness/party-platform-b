import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/connection_history_dialog.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// How long to wait for the popout to go: well over its fade.
const Duration _kPopoutGoneLimit = Duration(seconds: 1);

/// Opens the connection history from the voice connection details. Brings
/// its own gap, and is empty while the setting is off, so that the popout is
/// then as it was.
class PartyConnectionHistoryLink extends ConsumerStatefulWidget {
  const PartyConnectionHistoryLink({
    required this.onClose,
    required this.desktop,
    super.key,
  });

  /// Closes the popout.
  final VoidCallback onClose;

  /// Whether to use the desktop popout's spacing.
  final bool desktop;

  @override
  ConsumerState<PartyConnectionHistoryLink> createState() =>
      _PartyConnectionHistoryLinkState();
}

class _PartyConnectionHistoryLinkState
    extends ConsumerState<PartyConnectionHistoryLink> {
  bool _opening = false;

  Future<void> _open() async {
    if (_opening) {
      // A second click while the popout fades.
      return;
    }
    _opening = true;
    // Taken before the popout goes.
    final BuildContext navigator = Navigator.of(
      context,
      rootNavigator: true,
    ).context;
    widget.onClose();
    // The popout is an overlay that traps focus: it must not stay above the
    // dialog, and when it is gone it gives the focus back to the page below.
    // Opened before that, the dialog would lose the focus and not hear
    // Escape. This link goes with it.
    final DateTime latest = clock.now().add(_kPopoutGoneLimit);
    while (mounted && clock.now().isBefore(latest)) {
      await WidgetsBinding.instance.endOfFrame;
    }
    _opening = false;
    if (navigator.mounted) {
      await showConnectionHistory(navigator);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool desktop = widget.desktop;
    if (!ref.watch(partySettingProvider(kPartyConnectionHistory))) {
      return const SizedBox.shrink();
    }
    final Widget button = FluxerButton.secondary(
      // A full touch target on a phone, pressed with one thumb.
      size: desktop ? FluxerButtonSize.compact : FluxerButtonSize.regular,
      icon: PhosphorIconsBold.clockCounterClockwise,
      label: FluxerLocalizations.of(context).partyConnectionHistoryTitle,
      onPressed: () => unawaited(_open()),
    );
    final double gap = desktop ? 12 : context.layout.s3;
    return Padding(
      padding: desktop
          ? EdgeInsets.only(top: gap)
          : EdgeInsets.only(bottom: gap),
      child: button,
    );
  }
}
