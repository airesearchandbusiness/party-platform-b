import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/mac_key_codes.dart';
import 'package:fluxer_app/party/global_keys/windows_scan_codes.dart';

void main() {
  test('every scan code maps back to its key', () {
    expect(
      kDomCodeForWindowsScanCode.length,
      kWindowsScanCodeForDomCode.length,
      reason: 'two keys share a scan code',
    );
    kWindowsScanCodeForDomCode.forEach((String code, int scanCode) {
      expect(kDomCodeForWindowsScanCode[scanCode], code);
    });
  });

  test('keys that differ only by the E0 prefix stay distinct', () {
    expect(kWindowsScanCodeForDomCode['Enter'], 0x1C);
    expect(kWindowsScanCodeForDomCode['NumpadEnter'], 0xE01C);
    expect(kWindowsScanCodeForDomCode['ControlLeft'], 0x1D);
    expect(kWindowsScanCodeForDomCode['ControlRight'], 0xE01D);
    expect(kWindowsScanCodeForDomCode['AltLeft'], 0x38);
    expect(kWindowsScanCodeForDomCode['AltRight'], 0xE038);
    expect(kWindowsScanCodeForDomCode['NumpadDivide'], 0xE035);
    expect(kWindowsScanCodeForDomCode['Slash'], 0x35);
    expect(kWindowsScanCodeForDomCode['Numpad8'], 0x48);
    expect(kWindowsScanCodeForDomCode['ArrowUp'], 0xE048);
  });

  test('covers both modifier sides, F13 to F24 and the numpad', () {
    for (final String code in <String>[
      'ShiftLeft',
      'ShiftRight',
      'MetaLeft',
      'MetaRight',
      for (int i = 13; i <= 24; i++) 'F$i',
      for (int i = 0; i <= 9; i++) 'Numpad$i',
      'NumpadAdd',
      'NumpadSubtract',
      'NumpadMultiply',
      'NumpadDecimal',
    ]) {
      expect(kWindowsScanCodeForDomCode, contains(code));
    }
    expect(kWindowsScanCodeForDomCode['F13'], 0x64);
    expect(kWindowsScanCodeForDomCode['F24'], 0x76);
  });

  test('knows every key the macOS hook can report', () {
    final Set<String> missing = kMacKeyCodes.values.toSet().difference(
      kWindowsScanCodeForDomCode.keys.toSet(),
    );
    expect(missing, isEmpty);
  });
}
