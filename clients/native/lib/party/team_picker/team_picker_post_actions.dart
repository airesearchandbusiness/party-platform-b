import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderFamily;
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_length_limits_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_blocked_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_labels.dart';
import 'package:fluxer_app/party/team_picker/team_picker_message.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roll_ledger.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_widgets.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

/// Whether the player is still in the call. Reconnecting to it counts.
final ProviderFamily<bool, TeamPickerCall> teamPickerInCallProvider = Provider
    .autoDispose
    .family<bool, TeamPickerCall>(
      (Ref ref, TeamPickerCall call) => ref.watch(
        voiceSessionProvider.select((VoiceSessionState session) {
          final String? guildId = session.guildId;
          return session.isInCall(
                channelId: call.channelId,
                guildId: call.guildId,
              ) ||
              (session.isReconnecting &&
                  session.channelId == call.channelId &&
                  (guildId == null || guildId.isEmpty ? null : guildId) ==
                      call.guildId);
        }),
      ),
      name: 'teamPickerInCall',
    );

/// How long "Post to chat" ignores a press after a roll. The result scrolls
/// into view, and the button can land under a finger or pointer that is still
/// double-pressing "Roll".
const Duration kTeamPickerPostDelay = Duration(milliseconds: 500);

/// "Post to chat" and "Copy" for the newest roll, with where the post stands
/// or why it is off.
class TeamPickerPostActions extends ConsumerStatefulWidget {
  const TeamPickerPostActions({
    required this.call,
    required this.roll,
    super.key,
  });

  final TeamPickerCall call;
  final TeamPickerRoll roll;

  @override
  ConsumerState<TeamPickerPostActions> createState() =>
      _TeamPickerPostActionsState();
}

class _TeamPickerPostActionsState extends ConsumerState<TeamPickerPostActions> {
  final FocusNode _copyArea = FocusNode(debugLabel: 'teamPickerCopy');

  /// Whether this roll's last attempt failed. Holds while the next one runs, so
  /// the button keeps its name and width.
  bool _again = false;

  @override
  void dispose() {
    _copyArea.dispose();
    super.dispose();
  }

  void _post(String message) {
    final Duration age = ref
        .read(teamPickerClockProvider)()
        .difference(widget.roll.at);
    if (!age.isNegative && age < kTeamPickerPostDelay) {
      return;
    }
    unawaited(
      ref
          .read(teamPickerControllerProvider(widget.call).notifier)
          .post(message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TeamPickerCall call = widget.call;
    final TeamPickerRoll roll = widget.roll;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final TeamPickerPost post = ref.watch(
      teamPickerControllerProvider(
        call,
      ).select((TeamPickerState state) => state.post),
    );
    final String message = buildTeamPickerMessage(l10n, roll);
    final TeamPickerPostBlocker? blocker = _watchBlocker(post, message);
    final String? blocked = post.sending || blocker == null
        ? null
        : teamPickerPostBlockerText(l10n, blocker);
    // An unsure post stays on screen beside the reason a retry is off.
    final String? status = blocked == null || post.unsure
        ? teamPickerPostStatusText(l10n, post)
        : null;
    if (!post.sending) {
      _again = post.outcome != null && !post.posted;
    }
    // Stays on while sending, so the keyboard focus stays too; the controller
    // ignores a second press.
    final bool canPress =
        post.sending || (blocker == null && !post.retryExpired);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          children: <Widget>[
            TeamPickerFocusHandoff(
              enabled: canPress,
              next: _copyArea,
              child: FluxerButton.primary(
                label: _again
                    ? l10n.partyTeamPickerPostAgain
                    : l10n.partyTeamPickerPost,
                icon: post.sending
                    ? PhosphorIconsBold.hourglass
                    : PhosphorIconsFill.paperPlaneRight,
                fitContent: true,
                onPressed: canPress ? () => _post(message) : null,
              ),
            ),
            TeamPickerFocusArea(
              node: _copyArea,
              child: FluxerButton.secondary(
                label: l10n.partyTeamPickerCopy,
                icon: PhosphorIconsBold.copy,
                fitContent: true,
                onPressed: () => unawaited(
                  copyToClipboard(context: context, value: message),
                ),
              ),
            ),
          ],
        ),
        if (blocked != null) ...<Widget>[
          SizedBox(height: layout.s2),
          TeamPickerNotice(
            blocked,
            tone: blocker == TeamPickerPostBlocker.checkingPermission
                ? TeamPickerNoticeTone.hint
                : TeamPickerNoticeTone.problem,
          ),
        ],
        if (status != null) ...<Widget>[
          SizedBox(height: layout.s2),
          TeamPickerNotice(
            status,
            tone: post.sending || (post.slowedDown && !post.unsure)
                ? TeamPickerNoticeTone.hint
                : post.posted
                ? TeamPickerNoticeTone.success
                : TeamPickerNoticeTone.problem,
          ),
        ],
      ],
    );
  }

  TeamPickerPostBlocker? _watchBlocker(TeamPickerPost post, String message) {
    final TeamPickerCall call = widget.call;
    if (ref.watch(teamPickerAccountProvider) != call.accountUserId) {
      // The dialog is closing; the permission lookup throws when signed out.
      return TeamPickerPostBlocker.leftCall;
    }
    final ChannelMessagePermissions permissions =
        watchChannelMessagePermissionsForComposer(ref, call.channelId);
    final bool? hasTextChat = call.guildId == null
        ? true
        : ref
              .watch(voiceChannelTextChatSupportedProvider(call.channelId))
              .value;
    return postBlocker(
      posted: post.posted,
      inCall: ref.watch(teamPickerInCallProvider(call)),
      online: ref.watch(gatewayReadyProvider),
      permissionResolved: permissions.isResolved || hasTextChat == false,
      canSend: permissions.canSendMessages && (hasTextChat ?? true),
      tooLong: isTeamPickerMessageTooLong(
        message,
        ref.watch(maxMessageLengthProvider),
      ),
      slowmode:
          ref.watch(isSlowmodeBlockedProvider(call.channelId)).value ?? false,
    );
  }
}
