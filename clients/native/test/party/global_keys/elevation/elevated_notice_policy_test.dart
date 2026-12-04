import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_policy.dart';
import 'package:fluxer_app/party/global_keys/elevation/windows_elevation.dart';

const ForegroundElevation _blocked = ForegroundElevation(
  blocked: true,
  pid: 7,
  programName: 'Game.exe',
);
const ForegroundElevation _notBlocked = ForegroundElevation(
  blocked: false,
  pid: 7,
);

void main() {
  group('elevationChecksWanted', () {
    // supported, listening, inVoice, attention -> wanted
    final List<(bool, bool, bool, WindowAttention, bool)> table =
        <(bool, bool, bool, WindowAttention, bool)>[
          (true, true, true, WindowAttention.visibleUnfocused, true),
          (true, true, true, WindowAttention.hidden, true),
          (true, true, true, WindowAttention.focused, false),
          (true, true, false, WindowAttention.visibleUnfocused, false),
          (true, false, true, WindowAttention.visibleUnfocused, false),
          (false, true, true, WindowAttention.visibleUnfocused, false),
        ];
    for (final (
          bool supported,
          bool listening,
          bool inVoice,
          WindowAttention attention,
          bool wanted,
        )
        in table) {
      test('supported $supported, listening $listening, in voice $inVoice, '
          '${attention.name} -> $wanted', () {
        expect(
          elevationChecksWanted(
            supported: supported,
            keysListening: listening,
            inVoice: inVoice,
            attention: attention,
          ),
          wanted,
        );
      });
    }
  });

  group('decideElevatedNotice', () {
    // listening, inVoice, focused, reading, notified -> step
    final List<
      (bool, bool, bool, ForegroundElevation?, bool, ElevatedNoticeStep)
    >
    table =
        <(bool, bool, bool, ForegroundElevation?, bool, ElevatedNoticeStep)>[
          (true, true, false, _blocked, false, ElevatedNoticeStep.notify),
          (true, true, false, _blocked, true, ElevatedNoticeStep.showLine),
          (true, true, false, _notBlocked, false, ElevatedNoticeStep.clear),
          (
            true,
            true,
            false,
            ForegroundElevation.clear,
            true,
            ElevatedNoticeStep.clear,
          ),
          (true, true, false, null, false, ElevatedNoticeStep.keep),
          (true, true, true, _blocked, false, ElevatedNoticeStep.keep),
          (true, false, false, _blocked, false, ElevatedNoticeStep.clear),
          (false, true, false, _blocked, false, ElevatedNoticeStep.clear),
          (false, false, true, null, false, ElevatedNoticeStep.clear),
        ];
    for (final (
          bool listening,
          bool inVoice,
          bool focused,
          ForegroundElevation? reading,
          bool notified,
          ElevatedNoticeStep step,
        )
        in table) {
      test('listening $listening, in voice $inVoice, focused $focused, '
          '$reading, notified $notified -> ${step.name}', () {
        expect(
          decideElevatedNotice(
            keysListening: listening,
            inVoice: inVoice,
            partyFocused: focused,
            reading: reading,
            alreadyNotified: notified,
          ),
          step,
        );
      });
    }
  });

  test('a toast is remembered by program name, ignoring case', () {
    expect(
      elevatedNoticeKey(_blocked),
      elevatedNoticeKey(
        const ForegroundElevation(
          blocked: true,
          pid: 99,
          programName: 'game.EXE',
        ),
      ),
    );
    expect(
      elevatedNoticeKey(const ForegroundElevation(blocked: true, pid: 5)),
      isNot(
        elevatedNoticeKey(const ForegroundElevation(blocked: true, pid: 6)),
      ),
    );
  });
}
