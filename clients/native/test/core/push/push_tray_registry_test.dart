import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/tray/registry.dart';

void main() {
  group('PushTrayRegistry', () {
    test('merges read-through to max snowflake per channel', () {
      const String channelId = '1234567890123456789';
      const String older = '1234567890123456780';
      const String newer = '1234567890123456790';
      final PushTrayRegistry registry = PushTrayRegistry()
        ..markChannelRead(channelId, newer, userId: 'me')
        ..markChannelRead(channelId, older, userId: 'me');
      final List<MapEntry<PushTrayChannel, String>> drained = registry.drain();
      expect(drained, hasLength(1));
      expect(drained.single.key.channelId, channelId);
      expect(drained.single.value, newer);
      expect(registry.drain(), isEmpty);
    });

    test('keeps what each account read apart', () {
      final PushTrayRegistry registry = PushTrayRegistry()
        ..markChannelRead('1', '20', userId: 'main')
        ..markForegroundPushSuppressed(<String, String>{
          'channel_id': '1',
          'message_id': '10',
          'target_user_id': 'alt',
        });
      expect(
        <PushTrayChannel, String>{
          for (final MapEntry<PushTrayChannel, String> entry
              in registry.drain())
            entry.key: entry.value,
        },
        <PushTrayChannel, String>{
          (channelId: '1', userId: 'main'): '20',
          (channelId: '1', userId: 'alt'): '10',
        },
      );
    });

    test('drain clears entries', () {
      final PushTrayRegistry registry = PushTrayRegistry()
        ..markChannelRead('1', '10', userId: 'me')
        ..markChannelRead('2', '20', userId: 'me');
      expect(registry.drain(), hasLength(2));
      expect(registry.drain(), isEmpty);
    });

    test('markForegroundPushSuppressed reads channel and message ids', () {
      final PushTrayRegistry registry = PushTrayRegistry()
        ..markForegroundPushSuppressed(<String, String>{
          'channel_id': '42',
          'message_id': '99',
        });
      final List<MapEntry<PushTrayChannel, String>> drained = registry.drain();
      expect(drained.single.key.channelId, '42');
      expect(drained.single.value, '99');
    });

    test('evicts oldest when over capacity', () {
      final PushTrayRegistry registry = PushTrayRegistry();
      for (var i = 0; i < kPushTrayRegistryMaxEntries; i++) {
        registry.markChannelRead('c$i', '${i + 1}', userId: 'me');
      }
      registry.markChannelRead('overflow', '9999', userId: 'me');
      final List<MapEntry<PushTrayChannel, String>> drained = registry.drain();
      expect(drained, hasLength(kPushTrayRegistryMaxEntries));
      expect(drained.any((e) => e.key.channelId == 'c0'), isFalse);
      expect(drained.any((e) => e.key.channelId == 'overflow'), isTrue);
    });
  });
}
