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

/// "Post to chat" and "Copy" for the newest roll, with where the post stands
/// or why it is off.
class TeamPickerPostActions extends ConsumerWidget {
  const TeamPickerPostActions({
    required this.call,
    required this.roll,
    super.key,
  });

  final TeamPickerCall call;
  final TeamPickerRoll roll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final TeamPickerPost post = ref.watch(
      teamPickerControllerProvider(
        call,
      ).select((TeamPickerState state) => state.post),
    );
    final String message = buildTeamPickerMessage(l10n, roll);
    final TeamPickerPostBlocker? blocker = _watchBlocker(ref, post, message);
    final String? blocked = post.sending || blocker == null
        ? null
        : teamPickerPostBlockerText(l10n, blocker);
    // An unsure post stays on screen beside the reason a retry is off.
    final String? status = blocked == null || post.unsure
        ? teamPickerPostText(l10n, post)
        : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          children: <Widget>[
            FluxerButton.primary(
              label: post.outcome == null || post.posted
                  ? l10n.partyTeamPickerPost
                  : l10n.partyTeamPickerPostAgain,
              icon: PhosphorIconsFill.paperPlaneRight,
              fitContent: true,
              isLoading: post.sending,
              onPressed: blocker != null || post.retryExpired
                  ? null
                  : () => unawaited(
                      ref
                          .read(teamPickerControllerProvider(call).notifier)
                          .post(message),
                    ),
            ),
            FluxerButton.secondary(
              label: l10n.partyTeamPickerCopy,
              icon: PhosphorIconsBold.copy,
              fitContent: true,
              onPressed: () =>
                  unawaited(copyToClipboard(context: context, value: message)),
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
            tone: post.sending
                ? TeamPickerNoticeTone.hint
                : post.posted
                ? TeamPickerNoticeTone.success
                : TeamPickerNoticeTone.problem,
          ),
        ],
      ],
    );
  }

  TeamPickerPostBlocker? _watchBlocker(
    WidgetRef ref,
    TeamPickerPost post,
    String message,
  ) {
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
