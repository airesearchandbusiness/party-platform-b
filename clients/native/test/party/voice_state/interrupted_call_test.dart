import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/test_account_user_id.dart';
import '../support/voice_session_harness.dart';

void _list(VoiceSessionHarness harness, String connectionId) => harness
    .container
    .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
    .update(
      VoiceState(
        userId: kTestAccountUserId,
        channelId: 'c1',
        guildId: 'g1',
        connectionId: connectionId,
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final String? connectionId in <String?>['phone-old', null]) {
    test('a call that died on this phone does not end the one on the PC '
        '(stored connection: $connectionId)', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create();
      _list(harness, 'pc');

      final bool left = await harness.session.leaveInterruptedGatewayVoice(
        'c1',
        connectionId: connectionId,
      );

      expect(left, isFalse);
      expect(harness.gateway.voiceStateUpdates, isEmpty);
    });
  }

  test('only the connection that died is ended', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create();
    _list(harness, 'pc');
    _list(harness, 'phone-old');

    final bool left = await harness.session.leaveInterruptedGatewayVoice(
      'c1',
      connectionId: 'phone-old',
    );

    expect(left, isTrue);
    final GatewayVoiceStateUpdate sent =
        harness.gateway.voiceStateUpdates.single.update;
    expect(sent.connectionId, 'phone-old');
    expect(sent.channelId, isNull);
  });

  test('a call joined again since the restart goes on', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(
        channelId: 'c1',
        guildId: 'g1',
        connectionId: 'phone-new',
      );
    _list(harness, 'phone-old');

    await harness.session.leaveInterruptedGatewayVoice(
      'c1',
      connectionId: 'phone-old',
    );

    expect(harness.state.isInVoice, isTrue);
    expect(
      harness.gateway.voiceStateUpdates.single.update.connectionId,
      'phone-old',
    );
  });
}
