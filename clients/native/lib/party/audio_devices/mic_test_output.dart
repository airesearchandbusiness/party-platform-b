// The mic test's playback device (Party, w4-default-output).
//
// Called from VoiceMicTestSection._configureOutputDevice so that upstream
// edit stays one call and the decision here can be unit-tested.

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/utils/audio/audio_route_recovery.dart';
import 'package:fluxer_app/party/audio_devices/default_output_binding.dart';

/// Points the mic test's playback at [outputDeviceId].
///
/// A device picked by name is selected with [select]. Default (or an empty
/// id) runs [defaultHook] instead, which on Windows selects the Windows
/// default device and elsewhere does nothing. A failure is logged as a
/// warning and never stops the mic test.
Future<void> applyMicTestOutput({
  required String outputDeviceId,
  required Future<void> Function() defaultHook,
  required AudioOutputSelector select,
}) async {
  try {
    if (isExplicitVoiceDeviceId(outputDeviceId)) {
      await select(outputDeviceId);
    } else {
      await defaultHook();
    }
  } on Object catch (error, stackTrace) {
    talker.warning('Failed to set mic test output device', error, stackTrace);
  }
}
