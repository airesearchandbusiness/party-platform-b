import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/voice_channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_dialog.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Opens the picker for the call the player is in. Does nothing outside a
/// call, without an account, or when [context] is gone: the control bar may
/// have left the screen while its menu was open.
void partyOpenTeamPicker(BuildContext context, WidgetRef ref) {
  if (!context.mounted) {
    return;
  }
  final VoiceSessionState session = ref.read(voiceSessionProvider);
  final String? channelId = session.channelId;
  final String? accountUserId = accountUserIdOrNull(ref);
  if (!session.isInVoice || channelId == null || accountUserId == null) {
    return;
  }
  unawaited(
    showPartyTeamPicker(
      context,
      call: TeamPickerCall(
        accountUserId: accountUserId,
        guildId: session.guildId,
        channelId: channelId,
      ),
    ),
  );
}

/// Puts "Teams and random picks" above the More options menu of a desktop
/// call. The menu itself is [child], unchanged.
class PartyTeamPickerMenu extends StatelessWidget {
  const PartyTeamPickerMenu({
    required this.onClose,
    required this.onOpen,
    required this.child,
    super.key,
  });

  final VoidCallback onClose;
  final VoidCallback onOpen;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      FluxerMenuItem(
        label: FluxerLocalizations.of(context).partyTeamPickerTitle,
        icon: PhosphorIconsFill.shuffle,
        onPressed: () {
          onClose();
          onOpen();
        },
      ),
      const FluxerMenuDivider(),
      child,
    ],
  );
}

/// The same entry in the call panel on a phone, with the space below it.
/// Takes no room unless the player is in the call the panel is about.
class PartyTeamPickerPanelRow extends ConsumerWidget {
  const PartyTeamPickerPanelRow({required this.channelId, super.key});

  /// Null when the panel is about whichever call is active.
  final String? channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? channelId = this.channelId;
    final bool inCall = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState session) =>
            session.isInVoice &&
            (channelId == null || session.channelId == channelId),
      ),
    );
    if (!inCall) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: context.layout.s4),
      child: FluxerListSection(
        children: <Widget>[
          FluxerListRow(
            leading: const VoicePanelListIcon(icon: PhosphorIconsFill.shuffle),
            title: l10n.partyTeamPickerTitle,
            subtitle: l10n.partyTeamPickerEntryHint,
            onTap: () => partyOpenTeamPicker(context, ref),
          ),
        ],
      ),
    );
  }
}
