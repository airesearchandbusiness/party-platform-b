import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/triage/conversation_alert_window.dart';

void main() {
  late DateTime now;
  late ConversationAlertWindow window;

  setUp(() {
    now = DateTime.utc(2026);
    window = ConversationAlertWindow(clock: () => now);
  });

  AlertWindowVerdict dm(String channel, {bool mention = false}) =>
      window.register(channel, isMention: mention);

  test('20 DMs in 10 s alert once, then escalate once at the third', () {
    final List<AlertWindowVerdict> verdicts = <AlertWindowVerdict>[];
    for (int i = 0; i < 20; i++) {
      verdicts.add(dm('dm1'));
      now = now.add(const Duration(milliseconds: 500));
    }
    expect(verdicts.first, AlertWindowVerdict.alert);
    expect(verdicts[2], AlertWindowVerdict.escalate);
    expect(
      verdicts.where((AlertWindowVerdict v) => v != AlertWindowVerdict.quiet),
      hasLength(2),
    );
  });

  test('a DM then an @mention escalates once', () {
    expect(dm('g1'), AlertWindowVerdict.alert);
    expect(dm('g1', mention: true), AlertWindowVerdict.escalate);
    expect(dm('g1', mention: true), AlertWindowVerdict.quiet);
    expect(dm('g1'), AlertWindowVerdict.quiet);
    expect(dm('g1'), AlertWindowVerdict.quiet);
  });

  test('repeated mentions alone escalate only at the third', () {
    expect(dm('g1', mention: true), AlertWindowVerdict.alert);
    expect(dm('g1', mention: true), AlertWindowVerdict.quiet);
    expect(dm('g1', mention: true), AlertWindowVerdict.escalate);
  });

  test('another conversation still alerts', () {
    expect(dm('dm1'), AlertWindowVerdict.alert);
    expect(dm('dm1'), AlertWindowVerdict.quiet);
    expect(dm('dm2'), AlertWindowVerdict.alert);
  });

  test('the window expires 120 s after the last alert', () {
    expect(kGameModeConversationQuietWindow, const Duration(seconds: 120));
    expect(dm('dm1'), AlertWindowVerdict.alert);
    now = now.add(const Duration(seconds: 119));
    expect(dm('dm1'), AlertWindowVerdict.quiet);
    now = now.add(const Duration(seconds: 1));
    expect(dm('dm1'), AlertWindowVerdict.alert);
  });

  test('the window restarts at an escalation', () {
    expect(dm('dm1'), AlertWindowVerdict.alert);
    now = now.add(const Duration(seconds: 100));
    expect(dm('dm1'), AlertWindowVerdict.quiet);
    expect(dm('dm1'), AlertWindowVerdict.escalate);
    now = now.add(const Duration(seconds: 60));
    expect(dm('dm1'), AlertWindowVerdict.quiet);
    now = now.add(const Duration(seconds: 60));
    expect(dm('dm1'), AlertWindowVerdict.alert);
  });

  test('keeps at most its capacity, forgetting the oldest', () {
    final ConversationAlertWindow small = ConversationAlertWindow(
      clock: () => now,
      capacity: 2,
    );
    expect(small.register('a', isMention: false), AlertWindowVerdict.alert);
    expect(small.register('b', isMention: false), AlertWindowVerdict.alert);
    expect(small.register('c', isMention: false), AlertWindowVerdict.alert);
    expect(small.trackedConversations, 2);
    // 'a' was forgotten, so it alerts again; 'c' is still quiet.
    expect(small.register('a', isMention: false), AlertWindowVerdict.alert);
    expect(small.register('c', isMention: false), AlertWindowVerdict.quiet);
    expect(kGameModeConversationWindowCapacity, 200);
  });
}
