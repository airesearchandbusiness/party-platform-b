import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/read_hold/foreground_divider_arm.dart';

void main() {
  test('losing the foreground arms the divider', () {
    final ForegroundDividerArm arm = ForegroundDividerArm();
    expect(arm.update(foreground: true, armed: false, tailId: '10'), isFalse);
    expect(arm.update(foreground: false, armed: false, tailId: '10'), isTrue);
  });

  test('a return after messages arrived keeps the arm', () {
    final ForegroundDividerArm arm = ForegroundDividerArm()
      ..update(foreground: true, armed: false, tailId: '10');
    expect(arm.update(foreground: false, armed: false, tailId: '10'), isTrue);
    expect(arm.update(foreground: true, armed: true, tailId: '12'), isTrue);
  });

  test('a return with nothing new puts the arm back as it was', () {
    final ForegroundDividerArm arm = ForegroundDividerArm()
      ..update(foreground: true, armed: false, tailId: '10');
    expect(arm.update(foreground: false, armed: false, tailId: '10'), isTrue);
    expect(arm.update(foreground: true, armed: true, tailId: '10'), isFalse);
  });

  test('reports without a foreground change leave the flag alone', () {
    final ForegroundDividerArm arm = ForegroundDividerArm()
      ..update(foreground: true, armed: false, tailId: '10');
    expect(arm.update(foreground: true, armed: true, tailId: '11'), isTrue);
    expect(arm.update(foreground: true, armed: false, tailId: '12'), isFalse);
    expect(arm.update(foreground: false, armed: false, tailId: '12'), isTrue);
    expect(arm.update(foreground: false, armed: true, tailId: '13'), isTrue);
  });
}
