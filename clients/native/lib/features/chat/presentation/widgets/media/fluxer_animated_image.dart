import 'package:fluxer_app/features/accessibility/presentation/allow_image_frame_animation.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/media_thumb_hash_placeholder.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/retrying_network_image.dart';
import 'package:fluxer_app/features/chat/utils/media/media_dimension_utils.dart';
import 'package:fluxer_app/features/chat/utils/media/media_proxy_url.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention_scope.dart';

class FluxerAnimatedImage extends StatelessWidget {
  const FluxerAnimatedImage({
    required this.animatedUrl,
    required this.playing,
    this.loadAnimated,
    this.staticUrl,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorPlaceholder,
    this.fadeInDuration = Duration.zero,
    super.key,
  });

  final String animatedUrl;

  final String? staticUrl;

  final bool playing;

  final bool? loadAnimated;

  final BoxFit fit;

  final Widget? placeholder;

  final Widget? errorPlaceholder;

  final Duration fadeInDuration;

  bool get _loadAnimated => loadAnimated ?? playing;

  @override
  Widget build(BuildContext context) {
    final String? resolvedStaticUrl = staticUrl;
    final String? posterUrl =
        resolvedStaticUrl == null || resolvedStaticUrl.isEmpty
        ? null
        : resolvedStaticUrl;
    if (animatedUrl.isEmpty && posterUrl == null) {
      return errorPlaceholder ?? placeholder ?? const SizedBox.shrink();
    }
    // Party: hold the current frame while Party is not focused, and let a
    // frame that arrives meanwhile show at once rather than wait on a fade.
    final bool attentive = WindowAttentionScope.contentAnimationActiveOf(
      context,
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
        final ({int? width, int? height}) posterCache = _cellCacheSize(
          constraints: constraints,
          devicePixelRatio: devicePixelRatio,
        );
        final ({int? width, int? height}) animatedProxySize = _cellCacheSize(
          constraints: constraints,
          devicePixelRatio: animatedImagePixelRatio(devicePixelRatio),
        );
        final Widget fallback = placeholder ?? const SizedBox.shrink();
        final Widget errorChild = errorPlaceholder ?? fallback;
        final Widget? poster = posterUrl == null
            ? null
            : RetryingNetworkImage(
                imageUrl: posterUrl,
                fit: fit,
                memCacheWidth: posterCache.width,
                memCacheHeight: posterCache.height,
                maxWidthDiskCache: posterCache.width,
                maxHeightDiskCache: posterCache.height,
                fadeOutDuration: placeholder == null || !attentive
                    ? Duration.zero
                    : mediaPlaceholderFadeOutOf(context),
                disablePlaceholderOnCacheHit: placeholder == null,
                placeholder: fallback,
                errorPlaceholder: errorChild,
              );
        final Widget loading = poster ?? fallback;
        return SizedBox(
          width: constraints.maxWidth.isFinite ? constraints.maxWidth : null,
          height: constraints.maxHeight.isFinite ? constraints.maxHeight : null,
          child: !_loadAnimated || animatedUrl.isEmpty
              ? loading
              : AllowImageFrameAnimation(
                  child: TickerMode(
                    key: const ValueKey<String>('fluxer-animated-image-ticker'),
                    enabled: playing && attentive,
                    child: RetryingNetworkImage(
                      imageUrl: buildMediaProxyUrl(
                        animatedUrl,
                        width: animatedProxySize.width,
                        height: animatedProxySize.height,
                      ),
                      fit: fit,
                      fadeInDuration: attentive
                          ? fadeInDuration
                          : Duration.zero,
                      placeholder: loading,
                      errorPlaceholder: poster ?? errorChild,
                    ),
                  ),
                ),
        );
      },
    );
  }

  ({int? width, int? height}) _cellCacheSize({
    required BoxConstraints constraints,
    required double devicePixelRatio,
  }) {
    if (fit == BoxFit.contain) {
      return containDecodeCacheSize(
        cellWidth: constraints.maxWidth,
        cellHeight: constraints.maxHeight,
        devicePixelRatio: devicePixelRatio,
      );
    }
    return coverDecodeCacheSize(
      cellWidth: constraints.maxWidth,
      cellHeight: constraints.maxHeight,
      devicePixelRatio: devicePixelRatio,
    );
  }
}
