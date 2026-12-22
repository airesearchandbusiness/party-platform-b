import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_dart/gateway.dart';

typedef SquadVoiceSnapshotHandler =
    void Function(String guildId, List<VoiceState> states);

/// Where the gateway hands over a server's whole voice list right before it
/// replaces the known one. The squad alerts take it as their new baseline, so
/// a server that loads late, returns from an outage or is opened for the
/// first time does not read as "everyone just joined".
class SquadVoiceSnapshotSink {
  /// Set by the squad alerts while they run; null does nothing.
  SquadVoiceSnapshotHandler? handler;

  /// Never throws: this runs inside the gateway's own event handling.
  void call(String guildId, List<VoiceState> states) {
    try {
      handler?.call(guildId, states);
    } on Object catch (error, stackTrace) {
      talker.error('[SquadAlerts] snapshot failed', error, stackTrace);
    }
  }
}

final Provider<SquadVoiceSnapshotSink> squadVoiceSnapshotSinkProvider =
    Provider<SquadVoiceSnapshotSink>(
      (Ref ref) => SquadVoiceSnapshotSink(),
      name: 'squadVoiceSnapshotSink',
    );
