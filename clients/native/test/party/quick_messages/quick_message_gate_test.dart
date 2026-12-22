import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_gate.dart';

Duration _ms(int value) => Duration(milliseconds: value);

void main() {
  late QuickMessageGate gate;

  setUp(() => gate = QuickMessageGate());

  int claim(int ms) => (gate.tryClaim(_ms(ms)) as QuickMessageClaimed).token;

  test('one press is one claim', () {
    claim(0);
    expect(gate.tryClaim(_ms(0)), isA<QuickMessageDuplicate>());
    expect(gate.tryClaim(_ms(499)), isA<QuickMessageDuplicate>());
    expect(gate.tryClaim(_ms(500)), isA<QuickMessageBusy>());
  });

  test('a send in flight refuses the next, however long it takes', () {
    final int token = claim(0);
    expect(gate.tryClaim(_ms(10000)), isA<QuickMessageBusy>());
    gate.release(token);
    expect(gate.tryClaim(_ms(10000)), isA<QuickMessageClaimed>());
  });

  test('three seconds between sends; a refusal does not extend it', () {
    gate.release(claim(0));
    expect(gate.tryClaim(_ms(600)), isA<QuickMessageCoolingDown>());
    expect(gate.tryClaim(_ms(2999)), isA<QuickMessageCoolingDown>());
    expect(gate.tryClaim(_ms(3000)), isA<QuickMessageClaimed>());
  });

  test('five a minute, then the oldest has to age out', () {
    for (int i = 0; i < 5; i++) {
      gate.release(claim(i * 4000));
    }
    expect(gate.tryClaim(_ms(20000)), isA<QuickMessageCoolingDown>());
    expect(gate.tryClaim(_ms(59999)), isA<QuickMessageCoolingDown>());
    expect(gate.tryClaim(_ms(60000)), isA<QuickMessageClaimed>());
    expect(gate.tryClaim(_ms(63500)), isA<QuickMessageBusy>());
  });

  test('an old token frees nothing', () {
    final int first = claim(0);
    gate.release(first);
    final int second = claim(3000);
    gate.release(first);
    expect(gate.tryClaim(_ms(7000)), isA<QuickMessageBusy>());
    gate.release(second);
    expect(gate.tryClaim(_ms(7000)), isA<QuickMessageClaimed>());
  });

  test('a reset forgets waits and keeps old tokens dead', () {
    final int old = claim(0);
    gate.reset();
    final int fresh = claim(1);
    expect(fresh, isNot(old));
    gate.release(old);
    expect(gate.tryClaim(_ms(5000)), isA<QuickMessageBusy>());
  });
}
