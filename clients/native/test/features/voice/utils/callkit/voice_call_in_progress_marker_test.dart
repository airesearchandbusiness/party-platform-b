import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_in_progress_marker.dart';
import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';

VoiceCallKitVoiceSnapshot _voice(String? channelId, [String? connectionId]) => (
  isInVoice: channelId != null,
  isConnected: connectionId != null,
  isConnecting: channelId != null && connectionId == null,
  channelId: channelId,
  activeConnectionId: connectionId,
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test(
    'a session that dies in a call is reported once on next launch',
    () async {
      await markVoiceCallInProgress('c1');
      expect((await takeInterruptedVoiceCall())?.channelId, 'c1');
      expect(await takeInterruptedVoiceCall(), isNull);
    },
  );

  test('leaving the call clears the marker', () async {
    await markVoiceCallInProgress('c1');
    await clearVoiceCallInProgress();
    expect(await takeInterruptedVoiceCall(), isNull);
  });

  test('switching channels keeps only the latest channel', () async {
    await markVoiceCallInProgress('c1');
    await markVoiceCallInProgress('c2');
    expect((await takeInterruptedVoiceCall())?.channelId, 'c2');
  });

  test('a marker from before connections were stored has none', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      kVoiceCallInProgressChannelIdKey: 'c1',
    });
    expect(await takeInterruptedVoiceCall(), (
      channelId: 'c1',
      connectionId: null,
    ));
  });

  test('the connection is stored once known and follows a change', () async {
    final VoiceCallInProgressRecorder recorder = VoiceCallInProgressRecorder();
    await recorder.record(null, _voice('c1'));
    await recorder.record(_voice('c1'), _voice('c1', 'phone-1'));
    expect(await recorder.take(), (channelId: 'c1', connectionId: 'phone-1'));

    await recorder.record(_voice('c1', 'phone-1'), _voice('c1', 'phone-2'));
    await recorder.record(_voice('c1', 'phone-2'), _voice('c1'));
    expect(await recorder.take(), (channelId: 'c1', connectionId: 'phone-2'));
  });

  test('a write still under way does not survive leaving', () async {
    final VoiceCallInProgressRecorder recorder = VoiceCallInProgressRecorder();
    final Future<void> joined = recorder.record(null, _voice('c1', 'phone-1'));
    final Future<void> left = recorder.record(
      _voice('c1', 'phone-1'),
      _voice(null),
    );
    await Future.wait(<Future<void>>[joined, left]);
    expect(await recorder.take(), isNull);
  });
}
