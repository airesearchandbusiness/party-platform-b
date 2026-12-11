import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/voice_participant_drag_item.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/sidebar_drag/sidebar_drag_scope.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/sidebar_drag/sidebar_draggable.dart';
import 'package:fluxer_app/features/guilds/providers/guild_permissions_provider.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/list/fluxer_selectable_row.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_context_menu.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_menu_data.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badge_icons.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badges.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_avatar_ring.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class VoiceChannelParticipantsList extends ConsumerWidget {
  const VoiceChannelParticipantsList({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String key = voiceChannelParticipantsFamilyKey(guildId, channelId);
    final List<VoiceSidebarParticipant> list = ref.watch(
      voiceChannelSidebarParticipantsProvider(key),
    );
    if (list.isEmpty) {
      return const SizedBox.shrink();
    }
    final bool desktop = usesDesktopPointerUi(context);
    return Padding(
      padding: desktop
          ? const EdgeInsetsDirectional.only(start: 24, end: 8, top: 4)
          : const EdgeInsetsDirectional.only(start: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (int i = 0; i < list.length; i++) ...<Widget>[
            if (i > 0) const SizedBox(height: 2),
            _VoiceChannelParticipantTile(
              guildId: guildId,
              channelId: channelId,
              participant: list[i],
            ),
          ],
        ],
      ),
    );
  }
}

class _VoiceChannelParticipantTile extends ConsumerWidget {
  const _VoiceChannelParticipantTile({
    required this.guildId,
    required this.channelId,
    required this.participant,
  });

  static const double _kDragSourceOpacity = 0.5;
  static const double _kFeedbackOpacity = 0.8;
  static const double _kFeedbackMaxWidth = 220;
  static const Offset _kFeedbackOffset = Offset(-12, -16);

  final String guildId;
  final String channelId;
  final VoiceSidebarParticipant participant;

  Widget _buildDragFeedback(BuildContext context) {
    final VoiceSidebarParticipant p = participant;
    return Transform.translate(
      offset: _kFeedbackOffset,
      child: Opacity(
        opacity: _kFeedbackOpacity,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _kFeedbackMaxWidth),
          child: Material(
            color: context.colors.surfaceInteractiveHoverBg,
            borderRadius: context.layout.radiusMd,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  FluxerAvatar.user(
                    userId: p.userId,
                    imageUrl: p.avatarUrl,
                    fallbackText: p.displayName,
                    size: 24,
                    showStatus: false,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      p.displayName,
                      style: context.textStyles.channelName.copyWith(
                        color: context.colors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 20 / 14,
                      ),
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showParticipantMenu(
    BuildContext context,
    WidgetRef ref,
    Offset position,
  ) {
    final VoiceSidebarParticipant p = participant;
    final String connectionId = p.primaryVoice.connectionId ?? p.userId;
    unawaited(
      VoiceParticipantContextMenu.show(
        context,
        ref,
        target: VoiceParticipantMenuTarget(
          participant: VoiceChannelParticipantData(
            userId: p.userId,
            voice: p.primaryVoice,
          ),
          tileId: '$connectionId:camera',
          guildId: guildId,
          channelId: channelId,
          tileSource: VoiceParticipantTileSource.camera,
        ),
        position: position,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final VoiceSidebarParticipant p = participant;
    final VoiceSidebarVoiceFlags flags = ref.watch(
      voiceSidebarVoiceFlagsProvider(
        voiceSidebarVoiceFlagsKey(
          guildId: guildId,
          channelId: channelId,
          userId: p.userId,
        ),
      ),
    );
    // Party: one badge set for every surface (lib/party/voice_badges).
    final List<VoiceParticipantBadge> badges = resolveVoiceParticipantBadges(
      VoiceBadgeInput.fromSidebarFlags(flags),
    );
    final bool hasIcons = badges.isNotEmpty;
    if (usesDesktopPointerUi(context)) {
      final String accountUserId = watchAccountUserId(ref);
      final bool isCurrentUser = p.userId == accountUserId;
      final bool canMoveMembers = hasPermission(
        ref.watch(
          guildPermissionsProvider(
            accountUserId,
          ).select((Map<String, int> permissions) => permissions[guildId] ?? 0),
        ),
        Permission.moveMembers,
      );
      final Object? activeDrag = SidebarDragScope.activeItemOf(context);
      final bool isDragSource =
          activeDrag is VoiceParticipantDragItem &&
          activeDrag.userId == p.userId &&
          activeDrag.channelId == channelId;
      final Widget row = FluxerSelectableRow(
        isSelected: false,
        selectedColor: Colors.transparent,
        hoverColor: context.colors.backgroundModifierHover,
        pressedColor: context.colors.backgroundModifierHover,
        borderRadius: context.layout.radiusMd,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        onContextMenuRequested: (TapUpDetails details) async =>
            _showParticipantMenu(context, ref, details.globalPosition),
        childBuilder: (BuildContext context, Set<WidgetState> states) {
          final bool emphasized =
              isCurrentUser || states.contains(WidgetState.hovered);
          return Row(
            children: <Widget>[
              // Party: ring while this participant talks (connected channel).
              PartySidebarSpeakingRing(
                guildId: guildId,
                channelId: channelId,
                userId: p.userId,
                child: FluxerAvatar.user(
                  userId: p.userId,
                  imageUrl: p.avatarUrl,
                  fallbackText: p.displayName,
                  size: 24,
                  showStatus: false,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  p.displayName,
                  style: context.textStyles.channelName.copyWith(
                    color: emphasized
                        ? context.colors.textPrimary
                        : context.colors.textPrimaryMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 20 / 14,
                  ),
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (hasIcons) ...<Widget>[
                const SizedBox(width: 6),
                _VoiceParticipantStatusIcons(badges: badges, desktop: true),
              ],
            ],
          );
        },
      );
      return SidebarDraggable<VoiceParticipantDragItem>(
        data: VoiceParticipantDragItem(
          userId: p.userId,
          guildId: guildId,
          channelId: channelId,
        ),
        enabled: canMoveMembers,
        feedback: _buildDragFeedback(context),
        child: Opacity(
          opacity: isDragSource ? _kDragSourceOpacity : 1,
          child: row,
        ),
      );
    }
    return FluxerGestureDetector(
      behavior: HitTestBehavior.opaque,
      onSecondaryTapUp: (TapUpDetails details) {
        _showParticipantMenu(context, ref, details.globalPosition);
      },
      onLongPress: isTouchPrimaryInput(ref)
          ? () {
              final RenderBox? box = context.findRenderObject() as RenderBox?;
              final Offset position = box == null
                  ? Offset.zero
                  : box.localToGlobal(Offset.zero);
              _showParticipantMenu(context, ref, position);
            }
          : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: <Widget>[
            // Party: ring while this participant talks (connected channel).
            PartySidebarSpeakingRing(
              guildId: guildId,
              channelId: channelId,
              userId: p.userId,
              child: FluxerAvatar.user(
                userId: p.userId,
                imageUrl: p.avatarUrl,
                fallbackText: p.displayName,
                size: 20,
                showStatus: false,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                p.displayName,
                style: context.textStyles.channelName.copyWith(
                  color: context.colors.textTertiary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (hasIcons) ...<Widget>[
              const SizedBox(width: 4),
              _VoiceParticipantStatusIcons(badges: badges),
            ],
          ],
        ),
      ),
    );
  }
}

class _VoiceParticipantStatusIcons extends StatelessWidget {
  const _VoiceParticipantStatusIcons({
    required this.badges,
    this.desktop = false,
  });

  final bool desktop;
  final List<VoiceParticipantBadge> badges;

  @override
  Widget build(BuildContext context) {
    // Party: a lock on server badges, and the badge words for screen
    // readers (lib/party/voice_badges). Colours as before.
    if (desktop) {
      return PartyVoiceBadgeRow(
        badges: badges,
        size: 16,
        mutedColor: context.colors.textPrimaryMuted,
        dangerColor: const Color(0xFFEF4444),
      );
    }
    return PartyVoiceBadgeRow(
      badges: badges,
      size: 14,
      endPadding: true,
      mutedColor: context.colors.textSecondary,
      dangerColor: context.colors.statusDanger,
    );
  }
}
