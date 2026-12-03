import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const double kChatFloatingButtonExtent = 40;
const double kChatFloatingButtonRadius = 10;
const double kChatFloatingButtonGap = 8;

class ChatFloatingButton extends StatelessWidget {
  const ChatFloatingButton({
    required this.icon,
    required this.iconSize,
    required this.semanticLabel,
    required this.onTap,
    this.isLoading = false,
    super.key,
  });

  final IconData icon;
  final double iconSize;
  final String semanticLabel;
  final VoidCallback? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return FluxerTappable(
      onTap: isLoading ? null : onTap,
      enabled: onTap != null && !isLoading,
      semanticLabel: semanticLabel,
      builder: (BuildContext context, Set<WidgetState> states) =>
          SizedBox.square(
            dimension: kChatFloatingButtonExtent,
            child: DecoratedBox(
              decoration: ShapeDecoration(
                color: colors.backgroundTextarea,
                shape: RoundedSuperellipseBorder(
                  borderRadius: BorderRadius.circular(
                    kChatFloatingButtonRadius,
                  ),
                ),
              ),
              child: Center(
                child: isLoading
                    ? FluxerLoadingSpinner(
                        size: FluxerLoadingSpinnerSize.small,
                        color: colors.textTertiary,
                      )
                    : PhosphorIcon(
                        icon,
                        size: iconSize,
                        color: colors.textTertiary,
                      ),
              ),
            ),
          ),
    );
  }
}

class ChatJumpToBottomButton extends StatelessWidget {
  const ChatJumpToBottomButton({
    required this.onTap,
    this.isLoading = false,
    this.unreadMentionCount = 0,
    super.key,
  });

  final VoidCallback onTap;
  final bool isLoading;

  /// Party: unread mentions the player has not jumped past. Above zero the
  /// button carries a small @ badge (lib/party/mention_catchup).
  final int unreadMentionCount;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Widget button = ChatFloatingButton(
      icon: PhosphorIconsBold.arrowDown,
      iconSize: 21,
      semanticLabel: unreadMentionCount > 0
          ? l10n.partyMentionBadgeSemantics(unreadMentionCount)
          : l10n.chatJumpToBottom,
      isLoading: isLoading,
      onTap: onTap,
    );
    if (unreadMentionCount <= 0) {
      return button;
    }
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        button,
        const PositionedDirectional(
          top: -6,
          end: -6,
          child: IgnorePointer(
            child: ExcludeSemantics(
              key: ValueKey<String>('chat-jump-to-bottom-mention-badge'),
              child: FluxerBadge.label(text: '@'),
            ),
          ),
        ),
      ],
    );
  }
}

class ChatCloseButton extends StatelessWidget {
  const ChatCloseButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChatFloatingButton(
      icon: PhosphorIconsRegular.x,
      iconSize: 26,
      semanticLabel: FluxerLocalizations.of(context).uiClose,
      onTap: onTap,
    );
  }
}
