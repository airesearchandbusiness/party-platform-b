import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/shot_caller/voice_duck_table.dart';

void main() {
  late PartyVoiceDuckTable table;
  setUp(() => table = PartyVoiceDuckTable());

  test('leaves everyone alone by default', () {
    expect(table.gain, 1);
    expect(table.exemptUserIds, isEmpty);
    expect(table.gainFor('a'), 1);
  });

  test('lowers everyone but the exempt people', () {
    table.set(gain: 0.3, exemptUserIds: const <String>{'leader'});
    expect(table.gainFor('leader'), 1);
    expect(table.gainFor('a'), 0.3);
    table.reset();
    expect(table.gain, 1);
    expect(table.exemptUserIds, isEmpty);
    expect(table.gainFor('a'), 1);
  });

  test('limits the gain, and reads a broken one as no change', () {
    for (final (double given, double kept) in <(double, double)>[
      (0, 0.05),
      (-1, 0.05),
      (0.05, 0.05),
      (0.5, 0.5),
      (1, 1),
      (4, 1),
      (double.nan, 1),
      (double.infinity, 1),
      (double.negativeInfinity, 1),
    ]) {
      table.set(gain: given, exemptUserIds: const <String>{});
      expect(table.gain, kept, reason: '$given');
      expect(table.gainFor('a'), kept, reason: '$given');
    }
  });

  test("keeps its own copy of the caller's set", () {
    final Set<String> mine = <String>{'leader'};
    table.set(gain: 0.3, exemptUserIds: mine);
    mine
      ..clear()
      ..add('a');
    expect(table.gainFor('leader'), 1);
    expect(table.gainFor('a'), 0.3);
    expect(() => table.exemptUserIds.add('b'), throwsUnsupportedError);
  });
}
