import 'dart:async';

import 'package:fluxer_app/features/ui/voice/voice_speaking_ring.dart';
import 'package:fluxer_app/material_ui.dart';

/// Width of the thinner ring kept briefly after someone stops talking.
const double kPartySpeakingRecentRingWidth = 1;

enum _RingShown { none, speaking, recent }

/// The ring of [VoiceSpeakingRingOverlay.speaking]: a ring driven by a flag
/// the caller resolved.
///
/// Each visible change (on, thinner, off) starts a quiet period of
/// [minToggleInterval] during which further changes wait; the latest wanted
/// state is applied when it ends. [recentHold] keeps a thinner ring of
/// [recentRingWidth] for that long after [speaking] ends. With reduced motion
/// the ring switches without fading; otherwise it fades like the call tiles.
///
/// With [backing], a 1 px band of that colour is drawn just inside the ring, so a
/// ring drawn over an avatar picture always sits on a known colour.
class PartySpeakingRingPaint extends StatefulWidget {
  const PartySpeakingRingPaint({
    required this.speaking,
    required this.circular,
    required this.borderRadius,
    required this.ringWidth,
    required this.recentRingWidth,
    required this.recentHold,
    required this.minToggleInterval,
    required this.color,
    this.backing,
    super.key,
  });

  final bool speaking;
  final bool circular;
  final BorderRadius borderRadius;
  final double ringWidth;
  final double recentRingWidth;
  final Duration? recentHold;
  final Duration minToggleInterval;
  final Color color;
  final Color? backing;

  @override
  State<PartySpeakingRingPaint> createState() => _PartySpeakingRingPaintState();
}

class _PartySpeakingRingPaintState extends State<PartySpeakingRingPaint> {
  _RingShown _shown = _RingShown.none;
  _RingShown _lastVisible = _RingShown.speaking;
  Timer? _quietTimer;
  Timer? _recentTimer;
  bool _recentExpired = true;

  @override
  void initState() {
    super.initState();
    _shown = widget.speaking ? _RingShown.speaking : _RingShown.none;
    if (_shown != _RingShown.none) {
      _lastVisible = _shown;
    }
  }

  @override
  void didUpdateWidget(covariant PartySpeakingRingPaint oldWidget) {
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

  _RingShown _wanted() {
    if (widget.speaking) {
      return _RingShown.speaking;
    }
    final Duration? hold = widget.recentHold;
    if (hold == null || _recentExpired || _shown == _RingShown.none) {
      return _RingShown.none;
    }
    return _RingShown.recent;
  }

  void _sync() {
    if (_quietTimer != null || !mounted) {
      return;
    }
    final _RingShown wanted = _wanted();
    // The thin ring always has its expiry running, also when it was already
    // showing because talking stopped again within a quiet period.
    if (wanted == _RingShown.recent && _recentTimer == null) {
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
      if (wanted != _RingShown.none) {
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
    final bool visible = _shown != _RingShown.none;
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : (visible
              ? kVoiceSpeakingRingInDuration
              : kVoiceSpeakingRingOutDuration);
    final double width = _lastVisible == _RingShown.recent
        ? widget.recentRingWidth
        : widget.ringWidth;
    final BorderRadius radius = widget.circular
        ? BorderRadius.circular(999)
        : widget.borderRadius;
    final Color? backing = widget.backing;
    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: duration,
          curve: Curves.easeOut,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: widget.color, width: width),
            ),
            child: backing == null
                ? null
                : Padding(
                    padding: EdgeInsets.all(width),
                    child: DecoratedBox(
                      key: const ValueKey<String>(
                        'party-speaking-ring-backing',
                      ),
                      decoration: BoxDecoration(
                        borderRadius: radius,
                        // A 1 px band, Border.all's default width.
                        border: Border.all(color: backing),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
