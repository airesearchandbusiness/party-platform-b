import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_picker.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_app/party/share_presets/share_note.dart';

const ScreenShareQuality _low = (
  resolution: ScreenshareResolution.medium,
  frameRate: 30,
);
const ScreenShareQuality _slow = (
  resolution: ScreenshareResolution.ultra,
  frameRate: 30,
);
const ScreenShareQuality _enough = (
  resolution: ScreenshareResolution.ultra,
  frameRate: 60,
);

ShareNote _note({
  StreamingMode selected = StreamingMode.gaming,
  ScreenSharePickerMode pickerMode = ScreenSharePickerMode.start,
  bool restartsCapture = true,
  VoiceChannelMode channelMode = VoiceChannelMode.sfu,
  ScreenShareQuality? limit,
}) => shareNoteFor(
  pickerMode: pickerMode,
  restartsCapture: restartsCapture,
  channelMode: channelMode,
  selected: selected,
  instanceLimit: limit,
);

void main() {
  test('a running share names the blank first', () {
    expect(
      _note(
        pickerMode: ScreenSharePickerMode.change,
        channelMode: VoiceChannelMode.p2p,
        limit: _low,
      ),
      ShareNote.blankOnChange,
    );
  });

  test('no blank note where the capture does not restart', () {
    expect(
      _note(pickerMode: ScreenSharePickerMode.change, restartsCapture: false),
      ShareNote.none,
    );
  });

  test('a direct call names the cost per viewer before a limit', () {
    for (final StreamingMode mode in StreamingMode.values) {
      expect(
        _note(selected: mode, channelMode: VoiceChannelMode.p2p, limit: _low),
        mode == StreamingMode.light ? ShareNote.none : ShareNote.perViewer,
        reason: '$mode',
      );
    }
  });

  test('a server limit shows only below what the preset asks for', () {
    expect(_note(limit: _low), ShareNote.serverLimit);
    expect(_note(limit: _slow), ShareNote.serverLimit);
    expect(_note(limit: _enough), ShareNote.none);
    expect(_note(), ShareNote.none);
    expect(
      _note(selected: StreamingMode.screenshare, limit: _low),
      ShareNote.serverLimit,
    );
    expect(
      _note(selected: StreamingMode.screenshare, limit: _slow),
      ShareNote.none,
    );
    expect(_note(selected: StreamingMode.light, limit: _low), ShareNote.none);
    expect(_note(selected: StreamingMode.custom, limit: _low), ShareNote.none);
  });
}
