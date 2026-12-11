import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_connection/voice_reconnect_indicator.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_call_bar_text.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_copy_button.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/server_mute_badge.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class VoiceCallBar extends ConsumerWidget {
  const VoiceCallBar({super.key});

  String _guildName(List<Guild> guilds, String? guildId) {
    if (guildId == null || guildId.isEmpty) {
      return '';
    }
    final Guild? guild = guilds.where((Guild g) => g.id == guildId).firstOrNull;
    return guild?.name ?? '';
  }

  DmConversation? _dmForVoice(
    List<DmConversation> conversations,
    String? channelId,
  ) {
    if (channelId == null || channelId.isEmpty) {
      return null;
    }
    return findDmById(conversations, channelId);
  }

  String _guildPrimaryLine({
    required FluxerLocalizations l10n,
    required VoiceSessionState voice,
    required String guildName,
  }) {
    if (voice.errorMessage != null) {
      return guildName.isEmpty ? l10n.dmVoiceCallBarIssueFallback : guildName;
    }
    if (voice.isConnected) {
      return guildName.isEmpty
          ? l10n.voiceCallBarGuildConnectedFallback
          : guildName;
    }
    return guildName.isEmpty
        ? l10n.dmVoiceCallBarConnecting
        : '$guildName (${l10n.dmVoiceCallBarConnecting})';
  }

  String _privatePrimaryLine({
    required FluxerLocalizations l10n,
    required VoiceSessionState voice,
    required bool isGroup,
  }) {
    if (voice.errorMessage != null) {
      return l10n.dmVoiceCallBarIssueFallback;
    }
    if (!voice.isConnected) {
      return l10n.dmVoiceCallBarConnecting;
    }
    return isGroup
        ? l10n.dmVoiceCallBarGroupPrimary
        : l10n.dmVoiceCallBarDirectPrimary;
  }

  void _onBarNavigate(
    BuildContext context, {
    required VoiceSessionState voice,
  }) {
    navigateToActiveVoiceSession(context, voice: voice);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (
      bool isInVoice,
      bool isConnected,
      String? errorMessage,
      String? guildId,
      String? channelId,
      String? activeConnectionId,
    ) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (
          s.isInVoice,
          s.isConnected,
          s.errorMessage,
          s.guildId,
          s.channelId,
          s.activeConnectionId,
        ),
      ),
    );
    if (!isInVoice && errorMessage == null) {
      return const SizedBox.shrink();
    }
    if (isMobileLayout(context) &&
        errorMessage == null &&
        !ref.watch(voicePipOnSessionCallRouteProvider)) {
      return const SizedBox.shrink();
    }
    // Party: a call being restored is still the player's call (name, Leave),
    // not a new "Connecting..." one; the primary line says the state.
    final bool restoring = ref.watch(
      voiceConnectionPhaseProvider.select((p) => p.isRestoring),
    );
    final VoiceSessionState voice = VoiceSessionState(
      isConnecting: isInVoice && !isConnected && !restoring,
      isConnected: isConnected || restoring,
      errorMessage: errorMessage,
      guildId: guildId,
      channelId: channelId,
      activeConnectionId: activeConnectionId,
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isGuildVoice =
        voice.guildId != null && voice.guildId!.isNotEmpty;
    late final String primaryLine;
    late final String subtitle;
    if (isGuildVoice) {
      final Channel? persistedChannel = voice.channelId == null
          ? null
          : switch (ref.watch(channelByIdProvider(voice.channelId!))) {
              AsyncData(:final value) => value,
              _ => null,
            };
      primaryLine = _guildPrimaryLine(
        l10n: l10n,
        voice: voice,
        guildName: ref.watch(
          guildListViewModelProvider.select(
            (s) => _guildName(s.guilds, voice.guildId),
          ),
        ),
      );
      final String? liveChannelName = voice.channelId == null
          ? null
          : ref.watch(
              channelListViewModelProvider.select(
                (ChannelListState state) =>
                    findChannelById(state, voice.channelId!)?.name,
              ),
            );
      subtitle =
          liveChannelName ??
          (voice.channelId == null || voice.channelId!.isEmpty
              ? ''
              : persistedChannel?.name ?? voice.channelId!);
    } else {
      final (bool isGroup, String? dmName) = ref.watch(
        dmViewModelProvider.select((s) {
          final DmConversation? dm = _dmForVoice(
            s.conversations,
            voice.channelId,
          );
          return (
            dm?.isGroup ?? false,
            dm == null ? null : dmConversationDisplayName(l10n, dm),
          );
        }),
      );
      primaryLine = _privatePrimaryLine(
        l10n: l10n,
        voice: voice,
        isGroup: isGroup,
      );
      subtitle = dmName ?? voice.channelId ?? '';
    }
    final SelfAudioState selfAudio = ref.watch(selfAudioStateProvider);
    final bool isMuted = selfAudio.muted;
    final bool isDeafened = selfAudio.deafened;
    return RepaintBoundary(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Divider(height: 1, color: context.colors.borderColor),
          Material(
            color: context.colors.backgroundSecondary,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
              child: FluxerGestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTap: () {
                  _onBarNavigate(context, voice: voice);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Row(
                      children: <Widget>[
                        _buildStatusIcon(context),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Semantics(
                            button: true,
                            hint: l10n.voiceCallBarOpenCallHint,
                            onTap: () {
                              _onBarNavigate(context, voice: voice);
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  restoring && voice.errorMessage == null
                                      ? voiceReconnectingLabel(
                                          l10n,
                                          attempt: ref.watch(
                                            voiceReconnectAttemptProvider,
                                          ),
                                        )
                                      : primaryLine,
                                  style: context.textStyles.channelName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (subtitle.isNotEmpty) ...<Widget>[
                                  const SizedBox(height: 2),
                                  Text(
                                    subtitle,
                                    style: context.textStyles.categoryName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                                if (voice.errorMessage != null) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    // Party: voice diagnosis. Short,
                                    // cause-first wording that fits the
                                    // bar's two lines on a narrow window.
                                    partyVoiceCallBarErrorText(
                                      voice.errorMessage!,
                                      l10n,
                                    ),
                                    style: context.textStyles.categoryName
                                        .copyWith(
                                          color: context.colors.statusDanger,
                                        ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  // Party: voice diagnosis. Below the
                                  // sentence, not beside Dismiss: a narrow
                                  // bar has no room for a second button.
                                  const VoiceFailureCopyButton(),
                                ],
                                // Party: what the player's own microphone is
                                // doing, on its own line so a narrow window
                                // keeps room for the title.
                                const SizedBox(height: 4),
                                const VoiceSelfStatusChip(),
                              ],
                            ),
                          ),
                        ),
                        if (voice.errorMessage == null &&
                            voice.isInVoice) ...<Widget>[
                          const SizedBox(width: 8),
                          // Party: icon and colour also show a server mute.
                          _ControlIconButton(
                            icon: selfAudio.micOff
                                ? PhosphorIconsFill.microphoneSlash
                                : PhosphorIconsFill.microphone,
                            color: selfAudio.micOff
                                ? context.colors.statusDanger
                                : context.colors.backgroundTertiary,
                            tooltip: selfAudioTooltip(
                              l10n,
                              isMuted
                                  ? l10n.voiceControlUnmute
                                  : l10n.voiceControlMute,
                              selfAudio,
                            ),
                            semanticLabel: selfAudioTooltip(
                              l10n,
                              l10n.voiceControlMute,
                              selfAudio,
                            ),
                            toggled: isMuted,
                            serverMuteLock: true,
                            onPressed: () {
                              unawaited(
                                ref
                                    .read(voiceSessionProvider.notifier)
                                    .toggleSelfMute(),
                              );
                            },
                          ),
                          const SizedBox(width: 8),
                          _ControlIconButton(
                            icon: selfAudio.speakerOff
                                ? PhosphorIconsFill.speakerSlash
                                : PhosphorIconsFill.speakerHigh,
                            color: selfAudio.speakerOff
                                ? context.colors.statusDanger
                                : context.colors.backgroundTertiary,
                            tooltip: selfAudioTooltip(
                              l10n,
                              isDeafened
                                  ? l10n.voiceControlUndeafen
                                  : l10n.voiceControlDeafen,
                              selfAudio,
                              deafen: true,
                            ),
                            semanticLabel: selfAudioTooltip(
                              l10n,
                              l10n.voiceControlDeafen,
                              selfAudio,
                              deafen: true,
                            ),
                            toggled: isDeafened,
                            onPressed: () {
                              unawaited(
                                ref
                                    .read(voiceSessionProvider.notifier)
                                    .toggleSelfDeafen(),
                              );
                            },
                          ),
                        ],
                        const SizedBox(width: 6),
                        if (voice.errorMessage != null)
                          TextButton(
                            onPressed: () {
                              ref
                                  .read(voiceSessionProvider.notifier)
                                  .clearError();
                            },
                            child: Text(l10n.voiceConnectionDismiss),
                          )
                        else if (voice.isConnected)
                          FilledButton.tonal(
                            onPressed: () {
                              unawaited(
                                ref
                                    .read(voiceSessionProvider.notifier)
                                    .leaveVoice(),
                              );
                            },
                            child: Text(l10n.voiceChannelLeave),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIcon(BuildContext context) {
    // Party: the phone becomes the reconnect glyph while the call is dropped.
    return VoiceReconnectAwareIcon(
      size: 22,
      child: PhosphorIcon(
        PhosphorIconsBold.phone,
        color: context.colors.textSecondary,
        size: 22,
      ),
    );
  }
}

class _ControlIconButton extends StatelessWidget {
  const _ControlIconButton({
    required this.icon,
    required this.color,
    required this.onPressed,
    required this.tooltip,
    required this.semanticLabel,
    this.toggled = false,
    this.serverMuteLock = false,
  });

  final PhosphorIconData icon;
  final Color color;
  final VoidCallback onPressed;
  final String tooltip;
  final String semanticLabel;
  final bool toggled;

  /// Party: the mute button; adds the status chip's lock while a moderator
  /// or the server mutes the player.
  final bool serverMuteLock;

  @override
  Widget build(BuildContext context) {
    final Widget glyph = PhosphorIcon(
      icon,
      size: 18,
      color: context.colors.textPrimary,
    );
    return Semantics(
      button: true,
      label: semanticLabel,
      toggled: toggled,
      child: Tooltip(
        message: tooltip,
        excludeFromSemantics: true,
        child: Material(
          color: color,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: SizedBox(
              width: 36,
              height: 36,
              child: Center(
                child: ExcludeSemantics(
                  child: serverMuteLock
                      ? SelfMuteButtonGlyph(
                          glyph: glyph,
                          size: 18,
                          color: context.colors.textPrimary,
                        )
                      : glyph,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
