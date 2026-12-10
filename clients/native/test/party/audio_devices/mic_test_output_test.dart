import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/party/audio_devices/mic_test_output.dart';
import 'package:talker/talker.dart' show TalkerData;

void main() {
  setUp(talker.cleanHistory);

  late int hookCalls;
  late List<String> selected;

  Future<void> hook() async => hookCalls++;
  Future<void> select(String id) async => selected.add(id);

  setUp(() {
    hookCalls = 0;
    selected = <String>[];
  });

  for (final String id in <String>[kDefaultVoiceDeviceId, '']) {
    test('"$id" runs the default hook only', () async {
      await applyMicTestOutput(
        outputDeviceId: id,
        defaultHook: hook,
        select: select,
      );

      expect(hookCalls, 1);
      expect(selected, isEmpty);
    });
  }

  test('a device picked by name is selected, the hook is not run', () async {
    await applyMicTestOutput(
      outputDeviceId: 'headset',
      defaultHook: hook,
      select: select,
    );

    expect(hookCalls, 0);
    expect(selected, <String>['headset']);
  });

  test('a failing hook is logged and does not throw', () async {
    await applyMicTestOutput(
      outputDeviceId: kDefaultVoiceDeviceId,
      defaultHook: () async => throw StateError('hook failed'),
      select: select,
    );

    expect(selected, isEmpty);
    expect(
      talker.history.map((TalkerData d) => d.message ?? ''),
      contains('Failed to set mic test output device'),
    );
  });

  test('a failing selection is logged and does not throw', () async {
    await applyMicTestOutput(
      outputDeviceId: 'headset',
      defaultHook: hook,
      select: (String _) async => throw StateError('select failed'),
    );

    expect(hookCalls, 0);
    expect(
      talker.history.map((TalkerData d) => d.message ?? ''),
      contains('Failed to set mic test output device'),
    );
  });
}
