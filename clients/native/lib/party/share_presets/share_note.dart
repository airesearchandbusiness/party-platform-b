import 'package:fluxer_app/features/voice/domain/screen_share_picker.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';

/// The one line under the share choices in the picker.
enum ShareNote {
  none,

  /// A frame-rate change restarts the running stream.
  blankOnChange,

  /// A direct call sends a separate copy to each viewer.
  perViewer,

  /// The server allows less than the selected preset asks for.
  serverLimit,
}

/// Picks the note to show. The first rule that matches wins.
///
/// [restartsCapture] is whether this platform restarts the capture for a new
/// frame rate. [instanceLimit] is the settings view's field of that name:
/// null where no server limit is worth naming.
ShareNote shareNoteFor({
  required ScreenSharePickerMode pickerMode,
  required bool restartsCapture,
  required VoiceChannelMode channelMode,
  required StreamingMode selected,
  required ScreenShareQuality? instanceLimit,
}) {
  if (pickerMode == ScreenSharePickerMode.change && restartsCapture) {
    return ShareNote.blankOnChange;
  }
  if (channelMode == VoiceChannelMode.p2p && selected != StreamingMode.light) {
    return ShareNote.perViewer;
  }
  final ScreenShareQuality? preset = switch (selected) {
    StreamingMode.gaming ||
    StreamingMode.screenshare => kStreamingModePresets[selected],
    StreamingMode.light || StreamingMode.custom => null,
  };
  if (preset != null &&
      instanceLimit != null &&
      (instanceLimit.resolution.index < preset.resolution.index ||
          instanceLimit.frameRate < preset.frameRate)) {
    return ShareNote.serverLimit;
  }
  return ShareNote.none;
}
