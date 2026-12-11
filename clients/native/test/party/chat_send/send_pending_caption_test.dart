import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blips.dart';
import 'package:fluxer_app/party/chat_send/send_pending_caption.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/fake_blip_timers.dart';

class _FixedConnected extends PartySendGatewayConnected {
  _FixedConnected({required this.connected});

  final bool connected;

  @override
  bool build() => connected;
}

Message _message({
  MessageDeliveryState deliveryState = MessageDeliveryState.sending,
}) => Message(
  id: '1000000000000000500',
  channelId: 'channel-1',
  authorId: 'me',
  authorName: 'me',
  content: 'gg',
  timestamp: DateTime.utc(2026),
  deliveryState: deliveryState,
);

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required bool connected,
  Message? message,
  FakeBlipTimers? fakeTimers,
}) async {
  final FakeBlipTimers timers = fakeTimers ?? FakeBlipTimers();
  final Message shown = message ?? _message();
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        partySendGatewayConnectedProvider.overrideWith(
          () => _FixedConnected(connected: connected),
        ),
        partySendBlipTimerFactoryProvider.overrideWithValue(timers.call),
      ],
      child: Scaffold(body: PartySendPendingCaption(message: shown)),
    ),
  );
  return ProviderScope.containerOf(
    tester.element(find.byType(PartySendPendingCaption)),
  );
}

Finder _icon(PhosphorIconData icon) =>
    find.byWidgetPredicate((Widget w) => w is PhosphorIcon && w.icon == icon);

void main() {
  testWidgets('a normal send while connected shows nothing', (
    WidgetTester tester,
  ) async {
    await _pump(tester, connected: true);
    expect(find.text(testL10n.partyChatSendWaitingForConnection), findsNothing);
    expect(find.text(testL10n.partyChatSendRetryingSoon), findsNothing);
    expect(find.byType(PhosphorIcon), findsNothing);
  });

  testWidgets('a sending message while the gateway is down waits for the '
      'connection', (WidgetTester tester) async {
    await _pump(tester, connected: false);
    expect(
      find.text(testL10n.partyChatSendWaitingForConnection),
      findsOneWidget,
    );
    expect(_icon(PhosphorIconsBold.wifiSlash), findsOneWidget);
  });

  testWidgets('a parked message waits for the connection even while the '
      'gateway reads connected', (WidgetTester tester) async {
    final ProviderContainer container = await _pump(tester, connected: true);
    container
        .read(partyChatSendBlipsProvider.notifier)
        .noteParked(_message().id);
    await tester.pump();
    expect(
      find.text(testL10n.partyChatSendWaitingForConnection),
      findsOneWidget,
    );
    expect(_icon(PhosphorIconsBold.wifiSlash), findsOneWidget);
  });

  testWidgets('a scheduled retry says it is trying again, then clears when '
      'forgotten', (WidgetTester tester) async {
    final ProviderContainer container = await _pump(tester, connected: true);
    container
        .read(partyChatSendBlipsProvider.notifier)
        .scheduleRetry(_message().id, const Duration(seconds: 2), () {});
    await tester.pump();
    expect(find.text(testL10n.partyChatSendRetryingSoon), findsOneWidget);
    expect(_icon(PhosphorIconsBold.arrowsClockwise), findsOneWidget);

    container.read(partyChatSendBlipsProvider.notifier).forget(_message().id);
    await tester.pump();
    expect(find.text(testL10n.partyChatSendRetryingSoon), findsNothing);
    expect(find.byType(PhosphorIcon), findsNothing);
  });

  testWidgets('a resend in flight keeps saying it is trying again while the '
      'gateway reads connected', (WidgetTester tester) async {
    final FakeBlipTimers timers = FakeBlipTimers();
    final ProviderContainer container = await _pump(
      tester,
      connected: true,
      fakeTimers: timers,
    );
    container
        .read(partyChatSendBlipsProvider.notifier)
        .scheduleRetry(_message().id, const Duration(seconds: 2), () {});
    await tester.pump();
    timers.fireAll();
    await tester.pump();
    expect(find.text(testL10n.partyChatSendRetryingSoon), findsOneWidget);
    expect(_icon(PhosphorIconsBold.arrowsClockwise), findsOneWidget);
    expect(find.text(testL10n.partyChatSendWaitingForConnection), findsNothing);
  });

  testWidgets('a message that is no longer sending shows nothing', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      connected: false,
      message: _message(deliveryState: MessageDeliveryState.failed),
    );
    container
        .read(partyChatSendBlipsProvider.notifier)
        .scheduleRetry(_message().id, const Duration(seconds: 2), () {});
    await tester.pump();
    expect(find.text(testL10n.partyChatSendWaitingForConnection), findsNothing);
    expect(find.text(testL10n.partyChatSendRetryingSoon), findsNothing);
  });

  testWidgets('the caption is a live region screen readers hear', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await _pump(tester, connected: false);
    final SemanticsNode node = tester.getSemantics(
      find.bySemanticsLabel(testL10n.partyChatSendWaitingForConnection),
    );
    expect(node.flagsCollection.isLiveRegion, isTrue);
    handle.dispose();
  });
}
