import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/spoken_roster/roster_gate.dart';

bool _maySpeak({
  double volume = 1,
  bool speakerOff = false,
  bool doNotDisturb = false,
  bool streamerMutesSounds = false,
  bool allSoundsDisabled = false,
}) => rosterMaySpeak(
  RosterGateInputs(
    volume: volume,
    speakerOff: speakerOff,
    doNotDisturb: doNotDisturb,
    streamerMutesSounds: streamerMutesSounds,
    allSoundsDisabled: allSoundsDisabled,
  ),
);

void main() {
  test('each input alone closes the gate', () {
    expect(_maySpeak(), isTrue);
    expect(_maySpeak(volume: 0.01), isTrue);
    expect(_maySpeak(volume: 0), isFalse);
    expect(_maySpeak(speakerOff: true), isFalse);
    expect(_maySpeak(doNotDisturb: true), isFalse);
    expect(_maySpeak(streamerMutesSounds: true), isFalse);
    expect(_maySpeak(allSoundsDisabled: true), isFalse);
  });

  test('the volume is the sound volume times its own', () {
    double volume(double master, int own) =>
        rosterSpeechVolume(masterPercent: master, ownPercent: own);
    expect(volume(100, 100), 1);
    expect(volume(50, 50), closeTo(0.25, 1e-9));
    expect(volume(100, 0), 0);
    expect(volume(0, 100), 0);
    expect(volume(300, 100), 1);
    expect(volume(-5, 100), 0);
  });
}
