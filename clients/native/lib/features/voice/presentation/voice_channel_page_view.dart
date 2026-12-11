import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/wallpaper/chat_wallpaper_text_theme.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/utils/chat_route_sync_guard.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/voice/local_camera_orientation_sync.dart';
import 'package:fluxer_app/features/ui/voice/voice_channel_control_expandable_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_channel_chat_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_corner_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_channel_join_empty_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_chat_unread_badge.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/channel_chat_jump.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_layout.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_settings.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_stage.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class VoiceChannelPageView extends ConsumerStatefulWidget {
  const VoiceChannelPageView({
    required this.guildId,
    required this.channelId,
    this.messageId,
    super.key,
  });

  final String guildId;
  final String channelId;
  final String? messageId;

  @override
  ConsumerState<VoiceChannelPageView> createState() =>
      _VoiceChannelPageViewState();
}

const double _kDesktopChatPanelWidth = 360;
const Key kDesktopVoiceChatToggleKey = Key('desktop-voice-chat-toggle');

class _VoiceChannelPageViewState extends ConsumerState<VoiceChannelPageView> {
  bool _isChatPanelOpen = false;
  bool _jumpSheetOpen = false;
  String? _openedUnconsumedJumpTarget;
  String? _chatJumpTarget;
  late final VoiceDesktopFullscreen _fullscreen;
  // Party: the narrow voice page's mode, kept for its resize hysteresis.
  PartyVoicePageMode _partyVoicePageMode = PartyVoicePageMode.wide;

  @override
  void initState() {
    super.initState();
    _fullscreen = ref.read(voiceDesktopFullscreenProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _switchOverviewChannelIfNeeded();
    });
  }

  @override
  void dispose() {
    final VoiceDesktopFullscreen fullscreen = _fullscreen;
    unawaited(Future<void>.microtask(fullscreen.exit));
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant VoiceChannelPageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.channelId != widget.channelId) {
      _openedUnconsumedJumpTarget = null;
      _chatJumpTarget = null;
      _isChatPanelOpen = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _switchOverviewChannelIfNeeded();
      });
    }
  }

  void _switchOverviewChannelIfNeeded() {
    if (!mounted || !chatRouteShouldSync(context)) {
      return;
    }
    if (_resolvedJumpTarget(ref.read(channelJumpTargetLedgerProvider)) !=
        null) {
      return;
    }
    unawaited(
      ref
          .read(chatViewModelProvider.notifier)
          .switchChannel(widget.channelId, loadMessages: false),
    );
  }

  String? _resolvedJumpTarget(ChannelJumpTargetConsumption consumption) {
    return resolveVoiceChannelChatJumpTarget(
      channelId: widget.channelId,
      routeTarget: widget.messageId,
      consumption: consumption,
    );
  }

  void _toggleDesktopChat() {
    setState(() {
      if (_isChatPanelOpen) {
        _closeDesktopChat();
      } else {
        _isChatPanelOpen = true;
      }
    });
  }

  void _closeDesktopChat() {
    _isChatPanelOpen = false;
    _chatJumpTarget = null;
  }

  // Party: closing the chat that covers the narrow page gives focus back to
  // the chat button, which was out of reach while the chat covered it.
  void _partyCloseCoveringChat() {
    setState(_closeDesktopChat);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        partyNarrowVoiceFocusKeyed(context, kDesktopVoiceChatToggleKey);
      }
    });
  }

  void _openChatForJumpIfNeeded({
    required String? jumpTarget,
    required bool textChatSupported,
    required bool useDesktopChat,
    String? channelName,
  }) {
    if (jumpTarget == null) {
      _openedUnconsumedJumpTarget = null;
      return;
    }
    if (!textChatSupported || _openedUnconsumedJumpTarget == jumpTarget) {
      return;
    }
    _openedUnconsumedJumpTarget = jumpTarget;
    _chatJumpTarget = jumpTarget;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      if (!useDesktopChat) {
        if (_jumpSheetOpen) {
          return;
        }
        _jumpSheetOpen = true;
        unawaited(
          showVoiceChannelChatSheet(
            context,
            channelId: widget.channelId,
            channelName: channelName,
            targetMessageId: jumpTarget,
          ).whenComplete(() {
            _jumpSheetOpen = false;
          }),
        );
        return;
      }
      if (!_isChatPanelOpen) {
        setState(() => _isChatPanelOpen = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Channel? channel =
        ref.watch(channelByIdProvider(widget.channelId)).value ??
        findChannelById(
          ref.read(channelListViewModelProvider),
          widget.channelId,
        );
    final String name = channel?.name ?? '';
    final bool inThisChannel = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isInVoice && s.channelId == widget.channelId,
      ),
    );
    final bool usePhoneVoiceOverlay = isHandheldVoiceOverlay(context);
    final bool textChatSupported =
        ref
            .watch(voiceChannelTextChatSupportedProvider(widget.channelId))
            .value ??
        false;
    final String? jumpTarget = ref.watch(
      channelJumpTargetLedgerProvider.select(_resolvedJumpTarget),
    );
    _openChatForJumpIfNeeded(
      jumpTarget: jumpTarget,
      textChatSupported: textChatSupported,
      useDesktopChat: !usePhoneVoiceOverlay,
      channelName: name,
    );
    // Party: the compact voice page applies to the desktop pointer page only;
    // otherwise no LayoutBuilder is added and the tree is upstream's.
    final bool partyNarrowEnabled =
        !usePhoneVoiceOverlay &&
        partyChannelPanelFoldsOn(defaultTargetPlatform) &&
        ref.watch(partySettingProvider(kPartyNarrowVoicePage));
    if (!partyNarrowEnabled) {
      _partyVoicePageMode = PartyVoicePageMode.wide;
    }
    Widget page(BuildContext context, {required bool partyNarrow}) {
      final Widget content = inThisChannel
          ? _buildConnected(
              context,
              usePhoneVoiceOverlay: usePhoneVoiceOverlay,
              showChatToggle: !usePhoneVoiceOverlay && textChatSupported,
              partyNarrow: partyNarrow,
            )
          : _buildEmpty(channel: channel);
      if (usePhoneVoiceOverlay) {
        return content;
      }
      return _wrapWithDesktopChat(
        context,
        content: content,
        channelName: name,
        textChatSupported: textChatSupported,
        jumpTarget: jumpTarget,
        showFloatingToggle: !inThisChannel,
        partyNarrow: partyNarrow,
      );
    }

    return ChatSurfaceTheme(
      builder: (BuildContext context) {
        if (!partyNarrowEnabled) {
          return page(context, partyNarrow: false);
        }
        return LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            _partyVoicePageMode = resolvePartyVoicePageMode(
              width: constraints.maxWidth,
              enabled: true,
              platform: defaultTargetPlatform,
              previous: _partyVoicePageMode,
            );
            return page(
              context,
              partyNarrow: _partyVoicePageMode == PartyVoicePageMode.narrow,
            );
          },
        );
      },
    );
  }

  Widget _wrapWithDesktopChat(
    BuildContext context, {
    required Widget content,
    required String channelName,
    required bool textChatSupported,
    required String? jumpTarget,
    required bool showFloatingToggle,
    bool partyNarrow = false,
  }) {
    if (!textChatSupported) {
      return content;
    }
    // Party: in a narrow page the chat covers the call instead of squeezing
    // it; the content keeps its place so opening chat does not remount it.
    if (partyNarrow) {
      final bool covered =
          _isChatPanelOpen && !ref.watch(voiceDesktopFullscreenProvider);
      return Stack(
        children: <Widget>[
          ExcludeFocus(
            excluding: covered,
            child: ExcludeSemantics(excluding: covered, child: content),
          ),
          if (showFloatingToggle)
            PositionedDirectional(
              top: 12,
              end: 12,
              child: _DesktopVoiceChatToggle(
                key: kDesktopVoiceChatToggleKey,
                channelId: widget.channelId,
                isOpen: _isChatPanelOpen,
                onTap: _toggleDesktopChat,
              ),
            ),
          if (covered)
            Positioned.fill(
              child: _DesktopVoiceChatDock(
                channelId: widget.channelId,
                channelName: channelName,
                targetMessageId: jumpTarget ?? _chatJumpTarget,
                onClose: _partyCloseCoveringChat,
                width: null,
              ),
            ),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: Stack(
            children: <Widget>[
              content,
              if (showFloatingToggle)
                PositionedDirectional(
                  top: 12,
                  end: 12,
                  child: _DesktopVoiceChatToggle(
                    key: kDesktopVoiceChatToggleKey,
                    channelId: widget.channelId,
                    isOpen: _isChatPanelOpen,
                    onTap: _toggleDesktopChat,
                  ),
                ),
            ],
          ),
        ),
        if (_isChatPanelOpen && !ref.watch(voiceDesktopFullscreenProvider))
          _DesktopVoiceChatDock(
            channelId: widget.channelId,
            channelName: channelName,
            targetMessageId: jumpTarget ?? _chatJumpTarget,
            onClose: () => setState(_closeDesktopChat),
            width: _kDesktopChatPanelWidth,
          ),
      ],
    );
  }

  List<Widget> _cornerControls(
    BuildContext context, {
    required bool showChatToggle,
    required bool fullScreen,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return <Widget>[
      if (showChatToggle && !fullScreen)
        VoiceDesktopCornerButton(
          key: kDesktopVoiceChatToggleKey,
          icon: PhosphorIconsFill.chatTeardrop,
          tooltip: l10n.voiceControlChat,
          toggled: _isChatPanelOpen,
          onPressed: _toggleDesktopChat,
          badge: VoiceChatUnreadBadge(channelId: widget.channelId),
        ),
      VoiceDesktopCornerButton(
        icon: fullScreen
            ? PhosphorIconsBold.cornersIn
            : PhosphorIconsBold.cornersOut,
        tooltip: fullScreen
            ? l10n.voiceScreenShareExitFullscreenTooltip
            : l10n.voiceScreenShareEnterFullscreenTooltip,
        toggled: fullScreen,
        onPressed: () => unawaited(_fullscreen.toggle()),
      ),
    ];
  }

  Widget _withFullScreenEscape(Widget stage, {required bool fullScreen}) {
    if (!fullScreen) {
      return stage;
    }
    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            unawaited(_fullscreen.exit()),
      },
      child: Focus(autofocus: true, child: stage),
    );
  }

  Widget _buildDesktopStage(
    BuildContext context, {
    required bool showChatToggle,
  }) {
    final bool fullScreen = ref.watch(voiceDesktopFullscreenProvider);
    final Widget stage = VoiceDesktopStage(
      header: ChannelHeader(
        channelId: widget.channelId,
        forceVoiceCallStyle: true,
      ),
      cornerControls: _cornerControls(
        context,
        showChatToggle: showChatToggle,
        fullScreen: fullScreen,
      ),
      child: RepaintBoundary(
        child: VoiceParticipantGrid(
          key: const ValueKey<String>('voice-participant-grid'),
          guildId: widget.guildId,
          channelId: widget.channelId,
        ),
      ),
    );
    return _withFullScreenEscape(stage, fullScreen: fullScreen);
  }

  // Party: the narrow voice page, same header, grid and buttons in a column.
  Widget _buildNarrowStage(
    BuildContext context, {
    required bool showChatToggle,
  }) {
    final bool fullScreen = ref.watch(voiceDesktopFullscreenProvider);
    final Widget stage = PartyNarrowVoiceStage(
      header: ChannelHeader(
        channelId: widget.channelId,
        forceVoiceCallStyle: true,
      ),
      cornerControls: _cornerControls(
        context,
        showChatToggle: showChatToggle,
        fullScreen: fullScreen,
      ),
      child: RepaintBoundary(
        child: VoiceParticipantGrid(
          key: const ValueKey<String>('voice-participant-grid'),
          guildId: widget.guildId,
          channelId: widget.channelId,
        ),
      ),
    );
    return _withFullScreenEscape(stage, fullScreen: fullScreen);
  }

  Widget _buildEmpty({required Channel? channel}) {
    return VoiceChannelJoinEmptyState(
      guildId: widget.guildId,
      channelId: widget.channelId,
      channel: channel,
    );
  }

  Widget _buildConnected(
    BuildContext context, {
    required bool usePhoneVoiceOverlay,
    required bool showChatToggle,
    bool partyNarrow = false,
  }) {
    return LocalCameraOrientationSync(
      child: ColoredBox(
        color: context.colors.chatBackground,
        child: usePhoneVoiceOverlay
            ? VoiceCallMobilePageLayout(
                channelId: widget.channelId,
                child: RepaintBoundary(
                  child: VoiceParticipantGrid(
                    key: const ValueKey<String>('voice-participant-grid'),
                    guildId: widget.guildId,
                    channelId: widget.channelId,
                  ),
                ),
              )
            : partyNarrow
            ? _buildNarrowStage(context, showChatToggle: showChatToggle)
            : _buildDesktopStage(context, showChatToggle: showChatToggle),
      ),
    );
  }
}

class _DesktopVoiceChatToggle extends StatelessWidget {
  const _DesktopVoiceChatToggle({
    required this.channelId,
    required this.isOpen,
    required this.onTap,
    super.key,
  });

  final String channelId;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      button: true,
      label: l10n.voiceControlChat,
      toggled: isOpen,
      child: Tooltip(
        message: l10n.voiceControlChat,
        child: Material(
          color: isOpen
              ? context.colors.brandPrimary
              : context.colors.backgroundFloating.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(
                    child: PhosphorIcon(
                      PhosphorIconsFill.chatTeardrop,
                      size: 20,
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
                VoiceChatUnreadBadge(channelId: channelId),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DesktopVoiceChatDock extends StatelessWidget {
  const _DesktopVoiceChatDock({
    required this.channelId,
    required this.channelName,
    required this.onClose,
    required this.width,
    this.targetMessageId,
  });

  final String channelId;
  final String channelName;
  final String? targetMessageId;
  final VoidCallback onClose;
  // Party: null fills the page (the narrow page's covering chat).
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: context.colors.chatBackground,
        border: BorderDirectional(
          start: BorderSide(color: context.colors.borderColor),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 8, 10),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    channelName.isNotEmpty
                        ? channelName
                        : FluxerLocalizations.of(context).voiceControlChat,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.channelName.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: onClose,
                  icon: PhosphorIcon(
                    PhosphorIconsBold.x,
                    size: 18,
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: VoiceChannelChatSurface(
              channelId: channelId,
              targetMessageId: targetMessageId,
              applyWallpaper: false,
              onClose: onClose,
            ),
          ),
        ],
      ),
    );
  }
}
