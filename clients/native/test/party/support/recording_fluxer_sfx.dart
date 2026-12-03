import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';

import 'fake_gateway_connection.dart';

/// One sound-effect call seen by [RecordingFluxerSfx].
typedef RecordedSfx = ({int sequence, FluxerSfxClip clip, String kind});

/// A [FluxerSFX] that plays nothing. It records one-shots and loops in call
/// order, stamped from the [HarnessSequence] it shares with the fake gateway.
///
/// The stamp is taken when playback starts, not when the session requests
/// the cue: playFluxerSoundEffect awaits the ringer policy first. A cue
/// requested in the same turn as a gateway send therefore always records
/// after that send, whichever came first in the code.
///
/// [suppress], when given, is honoured as FluxerSFX honours it: a clip it
/// answers true for is not recorded, unless the caller bypasses suppression.
class RecordingFluxerSfx implements FluxerSFX {
  RecordingFluxerSfx({HarnessSequence? sequence, this.suppress})
    : sequence = sequence ?? HarnessSequence();

  final bool Function(FluxerSfxClip clip)? suppress;

  static const String oneShot = 'oneShot';
  static const String loop = 'loop';

  final HarnessSequence sequence;
  final List<RecordedSfx> played = <RecordedSfx>[];
  int stopLoopCount = 0;

  /// The clips played as one-shots, in order.
  List<FluxerSfxClip> get oneShots => <FluxerSfxClip>[
    for (final RecordedSfx entry in played)
      if (entry.kind == oneShot) entry.clip,
  ];

  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0.4,
    bool ignoreRingerPolicy = false,
    bool bypassSuppression = false,
  }) async {
    if (!bypassSuppression && (suppress?.call(clip) ?? false)) {
      return;
    }
    played.add((sequence: sequence.next(), clip: clip, kind: oneShot));
  }

  @override
  Future<bool> startLoop(FluxerSfxClip clip, {double volume = 0.4}) async {
    played.add((sequence: sequence.next(), clip: clip, kind: loop));
    return true;
  }

  @override
  Future<void> stopLoop() async {
    stopLoopCount++;
  }

  @override
  Future<void> dispose() async {}

  @override
  // The private audio-context helpers of FluxerSFX are never reached through
  // this fake; anything else unexpected should fail loudly.
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
