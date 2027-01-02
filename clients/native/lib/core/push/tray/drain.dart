import 'dart:math' as math;

import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/push/tray/registry.dart';

Future<void> drainPushTrayRegistry(PushTrayRegistry registry) async {
  final List<MapEntry<PushTrayChannel, String>> entries = registry.drain();
  if (entries.isEmpty) {
    return;
  }
  for (
    var index = 0;
    index < entries.length;
    index += kPushTrayDrainBatchSize
  ) {
    final int end = math.min(index + kPushTrayDrainBatchSize, entries.length);
    for (final MapEntry<PushTrayChannel, String> entry in entries.sublist(
      index,
      end,
    )) {
      await PushNotificationClear.cancelForChannel(
        entry.key.channelId,
        userId: entry.key.userId,
        upToMessageId: entry.value,
      );
    }
  }
}
