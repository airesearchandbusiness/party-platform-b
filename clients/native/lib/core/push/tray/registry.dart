import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';

const int kPushTrayRegistryMaxEntries = 64;
const int kPushTrayDrainBatchSize = 8;

/// A channel, and the account on this device that read it.
typedef PushTrayChannel = ({String channelId, String? userId});

final class PushTrayRegistry {
  final Map<PushTrayChannel, String> _readThroughByChannel =
      <PushTrayChannel, String>{};
  final List<PushTrayChannel> _insertionOrder = <PushTrayChannel>[];

  void markChannelRead(
    String channelId,
    String upToMessageId, {
    required String? userId,
  }) {
    if (channelId.isEmpty || upToMessageId.isEmpty) {
      return;
    }
    final PushTrayChannel channel = (channelId: channelId, userId: userId);
    final String? existing = _readThroughByChannel[channel];
    if (existing != null) {
      if (compareSnowflakeIds(upToMessageId, existing) > 0) {
        _readThroughByChannel[channel] = upToMessageId;
      }
      return;
    }
    while (_readThroughByChannel.length >= kPushTrayRegistryMaxEntries &&
        _insertionOrder.isNotEmpty) {
      final PushTrayChannel evicted = _insertionOrder.removeAt(0);
      _readThroughByChannel.remove(evicted);
    }
    if (_readThroughByChannel.length >= kPushTrayRegistryMaxEntries) {
      return;
    }
    _insertionOrder.add(channel);
    _readThroughByChannel[channel] = upToMessageId;
  }

  void markForegroundPushSuppressed(Map<String, String> payload) {
    final String? channelId = resolvePushChannelId(payload);
    final String? messageId = payload['message_id'];
    if (channelId == null || messageId == null || messageId.isEmpty) {
      return;
    }
    markChannelRead(channelId, messageId, userId: payload['target_user_id']);
  }

  List<MapEntry<PushTrayChannel, String>> drain() {
    if (_readThroughByChannel.isEmpty) {
      return const <MapEntry<PushTrayChannel, String>>[];
    }
    final List<MapEntry<PushTrayChannel, String>> entries =
        _readThroughByChannel.entries.toList(growable: false);
    _readThroughByChannel.clear();
    _insertionOrder.clear();
    return entries;
  }
}
