import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_policy.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';

import 'support/squad_alert_fakes.dart';

const SquadAlert _alert = SquadAlert(
  guildId: kGuildId,
  channelId: kSquadId,
  userIds: <String>[kAda],
  fromChannelWatch: false,
);

SquadDeliveryOutcome _decide({
  bool enabled = true,
  bool live = true,
  bool dnd = false,
  bool streamer = false,
  bool gameMode = false,
  bool also = false,
  bool notifications = true,
  WindowAttention attention = WindowAttention.hidden,
  Set<String> own = const <String>{},
}) => _full(
  SquadDeliveryContext(
    enabled: enabled,
    live: live,
    selfDnd: dnd,
    streamerDisablesNotifications: streamer,
    hidePersonalInfo: false,
    gameMode: gameMode,
    alsoInGameMode: also,
    notificationsEnabled: notifications,
    attention: attention,
    ownVoiceChannelIds: own,
  ),
).outcome;

SquadDeliveryDecision _full(SquadDeliveryContext ctx) =>
    decideSquadDelivery(_alert, ctx);

void main() {
  const WindowAttention focused = WindowAttention.focused;

  test('each reason to say nothing wins over Game mode and focus', () {
    for (final bool gameMode in <bool>[false, true]) {
      for (final WindowAttention attention in WindowAttention.values) {
        expect(<SquadDeliveryOutcome>[
          _decide(enabled: false, gameMode: gameMode, attention: attention),
          _decide(live: false, gameMode: gameMode, attention: attention),
          _decide(dnd: true, gameMode: gameMode, attention: attention),
          _decide(streamer: true, gameMode: gameMode, attention: attention),
          _decide(
            own: <String>{kSquadId},
            gameMode: gameMode,
            attention: attention,
          ),
        ], everyElement(SquadDeliveryOutcome.drop));
      }
    }
  });

  test('being in another channel does not matter', () {
    expect(_decide(own: <String>{kOtherId}), SquadDeliveryOutcome.desktop);
  });

  test('Game mode holds unless alerts are wanted there too', () {
    expect(_decide(gameMode: true), SquadDeliveryOutcome.hold);
    expect(
      _decide(gameMode: true, attention: focused),
      SquadDeliveryOutcome.hold,
    );
    expect(
      _decide(gameMode: true, notifications: false),
      SquadDeliveryOutcome.hold,
    );
    expect(_decide(gameMode: true, also: true), SquadDeliveryOutcome.desktop);
  });

  test('focused is in the app, even with notifications off', () {
    expect(_decide(attention: focused), SquadDeliveryOutcome.inApp);
    expect(
      _decide(attention: focused, notifications: false),
      SquadDeliveryOutcome.inApp,
    );
  });

  test('not focused is a notification, if those are on', () {
    for (final WindowAttention attention in <WindowAttention>[
      WindowAttention.hidden,
      WindowAttention.visibleUnfocused,
    ]) {
      expect(_decide(attention: attention), SquadDeliveryOutcome.desktop);
      expect(
        _decide(attention: attention, notifications: false),
        SquadDeliveryOutcome.drop,
      );
    }
  });

  test('hiding personal information leaves names out everywhere', () {
    for (final WindowAttention attention in WindowAttention.values) {
      for (final bool hide in <bool>[false, true]) {
        expect(
          _full(
            SquadDeliveryContext(
              enabled: true,
              live: true,
              selfDnd: false,
              streamerDisablesNotifications: false,
              hidePersonalInfo: hide,
              gameMode: false,
              alsoInGameMode: false,
              notificationsEnabled: true,
              attention: attention,
              ownVoiceChannelIds: const <String>{},
            ),
          ).redact,
          hide,
        );
      }
    }
  });
}
