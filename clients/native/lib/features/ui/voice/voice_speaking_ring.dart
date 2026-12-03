import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/voice/voice_call_avatar.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_snap.dart';
import 'package:fluxer_app/material_ui.dart';

const Duration kVoiceSpeakingRingInDuration = Duration.zero;
const Duration kVoiceSpeakingRingOutDuration = Duration(milliseconds: 200);
const Duration kVoiceSpeakingRingOutDelay = Duration(milliseconds: 100);
const double kVoiceSpeakingRingWidth = 2.5;

/// Party: width of the thinner ring kept briefly after someone stops talking.
const double kVoiceSpeakingRecentRingWidth = 1;
const BorderRadius kVoiceSpeakingRingRadius = BorderRadius.all(
  Radius.circular(13),
);

double voiceSpeakingAvatarRingSize(double shortestSide) {
  return voiceTileAvatarSize(shortestSide) + kVoiceSpeakingRingWidth * 2;
}

class VoiceSpeakingRingLayer extends StatelessWidget {
  const VoiceSpeakingRingLayer({
    required this.enabled,
    required this.identity,
    required this.aroundAvatar,
    this.avatarSizeOf,
    this.borderRadius = kVoiceSpeakingRingRadius,
    this.ringWidth = kVoiceSpeakingRingWidth,
    super.key,
  });

  final bool enabled;
  final String identity;
  final bool aroundAvatar;
  final VoiceTileAvatarSizeResolver? avatarSizeOf;
  final BorderRadius borderRadius;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    if (!enabled || identity.isEmpty) {
      return const SizedBox.shrink();
    }
    final Widget overlay = VoiceSpeakingRingOverlay(
      enabled: true,
      identity: identity,
      circular: aroundAvatar,
      borderRadius: borderRadius,
      ringWidth: ringWidth,
    );
    if (!aroundAvatar) {
      return overlay;
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double? avatarSize = avatarSizeOf?.call(constraints.biggest);
        final double size = avatarSize != null
            ? avatarSize + ringWidth * 2
            : voiceSpeakingAvatarRingSize(
                math.min(constraints.maxWidth, constraints.maxHeight),
              );
        return Center(
          child: SizedBox(width: size, height: size, child: overlay),
        );
      },
    );
  }
}

class VoiceSpeakingRingOverlay extends ConsumerWidget {
  const VoiceSpeakingRingOverlay({
    required this.enabled,
    required this.identity,
    this.circular = false,
    this.borderRadius = kVoiceSpeakingRingRadius,
    this.ringWidth = kVoiceSpeakingRingWidth,
    super.key,
  }) : speaking = null,
       color = null,
       recentHold = null,
       recentRingWidth = kVoiceSpeakingRecentRingWidth,
       minToggleInterval = Duration.zero;

  /// Party: a ring driven by a flag the caller resolved (the channel list,
  /// the player's own avatar), instead of a LiveKit identity.
  ///
  /// [minToggleInterval] spaces visible changes so a flickering flag cannot
  /// blink the ring; [recentHold] keeps a thinner ring of [recentRingWidth]
  /// for that long after [speaking] ends. With reduced motion the ring
  /// switches without fading. [color] defaults to the theme's online colour.
  const VoiceSpeakingRingOverlay.speaking({
    required bool this.speaking,
    this.circular = false,
    this.borderRadius = kVoiceSpeakingRingRadius,
    this.ringWidth = kVoiceSpeakingRingWidth,
    this.color,
    this.recentHold,
    this.recentRingWidth = kVoiceSpeakingRecentRingWidth,
    this.minToggleInterval = Duration.zero,
    super.key,
  }) : enabled = true,
       identity = '';

  final bool enabled;
  final String identity;
  final bool circular;
  final BorderRadius borderRadius;
  final double ringWidth;

  /// Set by [VoiceSpeakingRingOverlay.speaking]; null for an identity ring.
  final bool? speaking;
  final Color? color;
  final Duration? recentHold;
  final double recentRingWidth;
  final Duration minToggleInterval;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool? flag = this.speaking;
    if (flag != null) {
      return _PartySpeakingRingPaint(
        speaking: flag,
        circular: circular,
        borderRadius: borderRadius,
        ringWidth: ringWidth,
        recentRingWidth: recentRingWidth,
        recentHold: recentHold,
        minToggleInterval: minToggleInterval,
        color: color ?? context.colors.statusOnline,
      );
    }
    if (!enabled || identity.isEmpty) {
      return const SizedBox.shrink();
    }
    final bool speaking = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState speakers) =>
            speakers.speakingKeys.contains(identity),
      ),
    );
    return _VoiceSpeakingRingPaint(
      speaking: speaking,
      circular: circular,
      borderRadius: borderRadius,
      ringWidth: ringWidth,
      color: context.colors.statusOnline,
    );
  }
}

class _VoiceSpeakingRingPaint extends StatefulWidget {
  const _VoiceSpeakingRingPaint({
    required this.speaking,
    required this.circular,
    required this.borderRadius,
    required this.ringWidth,
    required this.color,
  });

  final bool speaking;
  final bool circular;
  final BorderRadius borderRadius;
  final double ringWidth;
  final Color color;

  @override
  State<_VoiceSpeakingRingPaint> createState() =>
      _VoiceSpeakingRingPaintState();
}

class _VoiceSpeakingRingPaintState extends State<_VoiceSpeakingRingPaint> {
  bool _visible = false;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _visible = widget.speaking;
  }

  @override
  void didUpdateWidget(covariant _VoiceSpeakingRingPaint oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.speaking) {
      _hideTimer?.cancel();
      _hideTimer = null;
      if (!_visible) {
        setState(() => _visible = true);
      }
      return;
    }
    if (!_visible || _hideTimer != null) {
      return;
    }
    _hideTimer = Timer(kVoiceSpeakingRingOutDelay, () {
      _hideTimer = null;
      if (mounted && !widget.speaking) {
        setState(() => _visible = false);
      }
    });
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : (_visible
              ? kVoiceSpeakingRingInDuration
              : kVoiceSpeakingRingOutDuration);
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedOpacity(
          opacity: _visible ? 1 : 0,
          duration: duration,
          curve: Curves.easeOut,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: widget.circular
                  ? BorderRadius.circular(999)
                  : widget.borderRadius,
              border: Border.all(color: widget.color, width: widget.ringWidth),
            ),
          ),
        ),
      ),
    );
  }
}

enum _PartyRingShown { none, speaking, recent }

/// Party: the ring of [VoiceSpeakingRingOverlay.speaking]. Each visible
/// change (on, thinner, off) starts a quiet period of [minToggleInterval]
/// during which further changes wait; the latest wanted state is applied
/// when it ends.
class _PartySpeakingRingPaint extends StatefulWidget {
  const _PartySpeakingRingPaint({
    required this.speaking,
    required this.circular,
    required this.borderRadius,
    required this.ringWidth,
    required this.recentRingWidth,
    required this.recentHold,
    required this.minToggleInterval,
    required this.color,
  });

  final bool speaking;
  final bool circular;
  final BorderRadius borderRadius;
  final double ringWidth;
  final double recentRingWidth;
  final Duration? recentHold;
  final Duration minToggleInterval;
  final Color color;

  @override
  State<_PartySpeakingRingPaint> createState() =>
      _PartySpeakingRingPaintState();
}

class _PartySpeakingRingPaintState extends State<_PartySpeakingRingPaint> {
  _PartyRingShown _shown = _PartyRingShown.none;
  _PartyRingShown _lastVisible = _PartyRingShown.speaking;
  Timer? _quietTimer;
  Timer? _recentTimer;
  bool _recentExpired = true;

  @override
  void initState() {
    super.initState();
    _shown = widget.speaking ? _PartyRingShown.speaking : _PartyRingShown.none;
    if (_shown != _PartyRingShown.none) {
      _lastVisible = _shown;
    }
  }

  @override
  void didUpdateWidget(covariant _PartySpeakingRingPaint oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.speaking != oldWidget.speaking) {
      if (widget.speaking) {
        _recentTimer?.cancel();
        _recentTimer = null;
        _recentExpired = true;
      } else {
        _recentExpired = false;
      }
      _sync();
    }
  }

  _PartyRingShown _wanted() {
    if (widget.speaking) {
      return _PartyRingShown.speaking;
    }
    final Duration? hold = widget.recentHold;
    if (hold == null || _recentExpired || _shown == _PartyRingShown.none) {
      return _PartyRingShown.none;
    }
    return _PartyRingShown.recent;
  }

  void _sync() {
    if (_quietTimer != null || !mounted) {
      return;
    }
    final _PartyRingShown wanted = _wanted();
    // The thin ring always has its expiry running, also when it was already
    // showing because talking stopped again within a quiet period.
    if (wanted == _PartyRingShown.recent && _recentTimer == null) {
      _recentTimer = Timer(widget.recentHold ?? Duration.zero, () {
        _recentTimer = null;
        _recentExpired = true;
        _sync();
      });
    }
    if (wanted == _shown) {
      return;
    }
    setState(() {
      _shown = wanted;
      if (wanted != _PartyRingShown.none) {
        _lastVisible = wanted;
      }
    });
    if (widget.minToggleInterval > Duration.zero) {
      _quietTimer = Timer(widget.minToggleInterval, () {
        _quietTimer = null;
        _sync();
      });
    }
  }

  @override
  void dispose() {
    _quietTimer?.cancel();
    _recentTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool visible = _shown != _PartyRingShown.none;
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : (visible
              ? kVoiceSpeakingRingInDuration
              : kVoiceSpeakingRingOutDuration);
    final double width = _lastVisible == _PartyRingShown.recent
        ? widget.recentRingWidth
        : widget.ringWidth;
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: duration,
          curve: Curves.easeOut,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: widget.circular
                  ? BorderRadius.circular(999)
                  : widget.borderRadius,
              border: Border.all(color: widget.color, width: width),
            ),
          ),
        ),
      ),
    );
  }
}
