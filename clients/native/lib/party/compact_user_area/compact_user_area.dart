import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_connection_status.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_signal_strength_icon.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_layout.dart';
import 'package:fluxer_app/party/link_quality/link_quality_indicator.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_connection/voice_reconnect_indicator.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/server_mute_badge.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

/// The voice panel folded into one row for a short drawer-mode window in a
/// call: link quality (or the reconnect glyph), the "am I transmitting?"
/// chip (or, while joining or restoring, a one-line status) that jumps to
/// the call, then mute, deafen, disconnect and Expand.
///
/// Mute, deafen and disconnect are the same controls, glyphs, tooltips and
/// keys as the full panel, so nothing new is learned and a moderator's mute
/// still shows. Camera, share, noise suppression, the account row and the
/// gear are one click away behind Expand ([onExpand]). The row adds no
/// animation of its own.
///
/// The box around it matches upstream's desktop user area, so folding and
/// expanding keep the same edges, colours and corner.
class PartyCompactUserArea extends ConsumerWidget {
  const PartyCompactUserArea({
    required this.onExpand,
    this.expandFocusNode,
    super.key,
  });

  /// Shows the full panel.
  final VoidCallback onExpand;

  /// Wraps the Expand button, so the shell can tell whether it had focus
  /// and give focus to it after Show less.
  final FocusNode? expandFocusNode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final double textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
    final SelfAudioState selfAudio = ref.watch(selfAudioStateProvider);
    final VoidCallback onExpand = this.onExpand;

    final Widget expand = UserPanelControlButton(
      icon: const PhosphorIcon(PhosphorIconsBold.caretUp),
      tooltip: l10n.partyCompactUserAreaExpandTooltip,
      onPressed: onExpand,
    );
    final FocusNode? expandFocusNode = this.expandFocusNode;

    return ColoredBox(
      color: colors.backgroundSecondary,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          kUserAreaDesktopBoxInset,
          0,
          kUserAreaDesktopBoxInset,
          kUserAreaDesktopBoxInset + 1,
        ),
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: layout.radiusLg,
            border: Border.all(color: colors.floatingSurfaceRingColor),
          ),
          child: ClipRRect(
            borderRadius: layout.radiusLg,
            child: ColoredBox(
              color: colors.panelControlBg,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: partyCompactUserAreaRowHeight(textScale),
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: kUserAreaDesktopInnerInset,
                  ),
                  child: Row(
                    children: <Widget>[
                      const SizedBox.square(
                        dimension: 24,
                        child: Center(child: _CompactSignalSlot()),
                      ),
                      SizedBox(width: layout.s2),
                      const Expanded(child: _CompactStatusLine()),
                      SizedBox(width: layout.s2),
                      UserPanelControlButton(
                        icon: SelfMuteButtonGlyph(
                          glyph: PhosphorIcon(
                            selfAudio.micOff
                                ? PhosphorIconsFill.microphoneSlash
                                : PhosphorIconsFill.microphone,
                          ),
                        ),
                        isActive: selfAudio.micOff,
                        tooltip: selfAudioTooltip(
                          l10n,
                          selfAudio.muted
                              ? l10n.userAreaUnmuteMicrophone
                              : l10n.userAreaMuteMicrophone,
                          selfAudio,
                        ),
                        tooltipKeybindAction: KeybindAction.voiceToggleMute,
                        onPressed: () {
                          unawaited(
                            ref
                                .read(voiceSessionProvider.notifier)
                                .toggleSelfMute(),
                          );
                        },
                      ),
                      SizedBox(width: layout.s1),
                      UserPanelControlButton(
                        icon: PhosphorIcon(
                          selfAudio.speakerOff
                              ? PhosphorIconsFill.speakerSlash
                              : PhosphorIconsFill.speakerHigh,
                        ),
                        isActive: selfAudio.speakerOff,
                        tooltip: selfAudioTooltip(
                          l10n,
                          selfAudio.deafened
                              ? l10n.voiceControlUndeafen
                              : l10n.voiceControlDeafen,
                          selfAudio,
                          deafen: true,
                        ),
                        tooltipKeybindAction: KeybindAction.voiceToggleDeafen,
                        onPressed: () {
                          unawaited(
                            ref
                                .read(voiceSessionProvider.notifier)
                                .toggleSelfDeafen(),
                          );
                        },
                      ),
                      // A wider gap on both sides of disconnect, which ends
                      // the call without asking: a click meant for deafen
                      // or Expand should not land on it.
                      SizedBox(width: layout.s3),
                      UserPanelControlButton(
                        icon: const PhosphorIcon(PhosphorIconsFill.phoneX),
                        tooltip: l10n.voiceControlDisconnect,
                        tooltipKeybindAction: KeybindAction.voiceDisconnect,
                        onPressed: () {
                          unawaited(
                            ref
                                .read(voiceSessionProvider.notifier)
                                .leaveVoice(),
                          );
                        },
                      ),
                      SizedBox(width: layout.s3),
                      if (expandFocusNode == null)
                        expand
                      else
                        Focus(focusNode: expandFocusNode, child: expand),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The reconnect glyph while a dropped call is restored, the link quality
/// while connected, and nothing while joining. Built from the same public
/// pieces as upstream's private latency icon.
class _CompactSignalSlot extends ConsumerWidget {
  const _CompactSignalSlot();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool restoring = ref.watch(
      voiceConnectionPhaseProvider.select(
        (VoiceConnectionPhase phase) => phase.isRestoring,
      ),
    );
    if (restoring) {
      return const VoiceReconnectGlyph();
    }
    final bool connected = ref.watch(
      voiceSessionProvider.select((s) => s.isConnected),
    );
    if (!connected) {
      return const SizedBox.shrink();
    }
    final (int? latencyMs, VoiceLatencySignalTone tone) = ref.watch(
      voiceConnectionStatsProvider.select(
        (VoiceConnectionStats stats) => (
          stats.currentLatencyMs,
          voiceLatencySignalTone(
            latencyMs: stats.currentLatencyMs,
            history: stats.latencyHistory,
          ),
        ),
      ),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return PartyLinkQualityIndicator(
      fallback: Tooltip(
        message: latencyMs == null
            ? l10n.voiceMeasuringLatency
            : l10n.voicePingMs(latencyMs),
        child: VoiceSignalStrengthIcon(tone: tone, desktop: true),
      ),
    );
  }
}

/// The player's own microphone state (the chip) in a settled call, or the
/// call's status in upstream's words and colours while joining, restoring
/// or dropped; a tap (or Enter) jumps to the call, like the full panel's
/// channel link.
class _CompactStatusLine extends ConsumerWidget {
  const _CompactStatusLine();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final VoiceConnectionStatusInputs voice = ref.watch(
      voiceSessionProvider.select(voiceConnectionStatusInputs),
    );
    final bool restoring = ref.watch(
      voiceConnectionPhaseProvider.select(
        (VoiceConnectionPhase phase) => phase.isRestoring,
      ),
    );
    final PartyCompactVoiceStatus status = partyCompactVoiceStatus(
      restoring: restoring,
      connected: voice.isConnected,
      connecting: voice.isConnecting || voice.isReconnecting,
    );
    final (String label, Color color) = switch (status) {
      PartyCompactVoiceStatus.restoring => (
        voiceReconnectingLabel(
          l10n,
          attempt: ref.watch(voiceReconnectAttemptProvider),
        ),
        colors.statusIdle,
      ),
      PartyCompactVoiceStatus.inChat => (l10n.voiceInChat, colors.statusOnline),
      PartyCompactVoiceStatus.connecting => (
        l10n.voiceChannelStatusConnecting,
        colors.statusIdle,
      ),
      PartyCompactVoiceStatus.disconnected => (
        l10n.voiceConnectionDisconnected,
        colors.statusDanger,
      ),
    };
    // In a settled call "In voice chat" says nothing the row's presence
    // does not, so the slot shows what the player's own microphone is doing
    // instead, as every other voice surface does.
    final bool showChip =
        status == PartyCompactVoiceStatus.inChat &&
        ref.watch(
          selfTransmitViewProvider.select(
            (SelfTransmitView? view) => view != null,
          ),
        );
    final String jumpLabel = l10n.voiceJumpToChannel(
      _channelSourceLabel(ref, l10n, voice),
    );
    final Widget tappable = FluxerTappable(
      onTap: () => navigateToActiveVoiceSession(
        context,
        voice: ref.read(voiceSessionProvider),
      ),
      link: true,
      semanticLabel: jumpLabel,
      builder: (BuildContext context, Set<WidgetState> states) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: showChip
            ? const VoiceSelfStatusChip()
            : Text(
                label,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.categoryName.copyWith(
                  height: 18 / 14,
                  color: color,
                ),
              ),
      ),
    );
    // The chip has its own tooltip; a second one over it would cover it.
    if (showChip) {
      return tappable;
    }
    return Tooltip(
      message: jumpLabel,
      excludeFromSemantics: true,
      child: tappable,
    );
  }

  /// "channel / community" for a community call, the conversation's name
  /// for a DM call, the channel id while the name is unknown; the same
  /// lookups as upstream's channel link.
  String _channelSourceLabel(
    WidgetRef ref,
    FluxerLocalizations l10n,
    VoiceConnectionStatusInputs voice,
  ) {
    final String? channelId = voice.channelId;
    final String? guildId = voice.guildId;
    if (guildId != null && guildId.isNotEmpty) {
      final String? channelName = channelId == null
          ? null
          : ref.watch(
              channelListViewModelProvider.select(
                (ChannelListState state) =>
                    findChannelById(state, channelId)?.name,
              ),
            );
      final String guildName =
          ref.watch(
            guildListViewModelProvider.select(
              (GuildListViewState s) => s.guilds
                  .where((Guild g) => g.id == guildId)
                  .firstOrNull
                  ?.name,
            ),
          ) ??
          '';
      return '${channelName ?? channelId ?? ''} / $guildName';
    }
    final String? dmName = channelId == null
        ? null
        : ref.watch(
            dmViewModelProvider.select((DmViewState s) {
              final DmConversation? dm = findDmById(s.conversations, channelId);
              return dm == null ? null : dmConversationDisplayName(l10n, dm);
            }),
          );
    return dmName ?? channelId ?? '';
  }
}
