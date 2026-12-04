import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/triage/conversation_alert_window.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

const TriageDecision _all = TriageDecision.allowAll;
const TriageDecision _none = TriageDecision(
  toast: false,
  sound: false,
  tts: false,
);

/// The brief's rules, written per output so the table below checks the
/// policy against them for every combination.
TriageDecision _expected(
  PartyUrgency u,
  TriageContext c,
  AlertWindowVerdict w,
) {
  if (u == PartyUrgency.ring) {
    return _all;
  }
  final bool gameHoldsAll =
      c.gameMode &&
      (u == PartyUrgency.normal ||
          (u == PartyUrgency.direct &&
              c.letThrough == GameModeLetThrough.callsOnly));
  final bool quietDirect =
      c.gameMode &&
      u == PartyUrgency.direct &&
      c.letThrough == GameModeLetThrough.callsDmsMentions &&
      w == AlertWindowVerdict.quiet;
  final bool gameToast =
      !gameHoldsAll && !quietDirect && !(c.gameMode && u == PartyUrgency.team);
  final bool breakthrough = u == PartyUrgency.direct && c.streamerBreakthrough;
  final bool toast =
      gameToast && (!c.streamerDisablesNotifications || breakthrough);
  return TriageDecision(
    toast: toast,
    sound: !gameHoldsAll && !quietDirect && !c.streamerDisablesSounds,
    tts:
        !gameHoldsAll &&
        !quietDirect &&
        !c.streamerDisablesSounds &&
        !c.selfDnd,
    redactToast: toast && c.streamerDisablesNotifications,
  );
}

void main() {
  test('every combination follows the rules', () {
    int rows = 0;
    for (final PartyUrgency u in PartyUrgency.values) {
      for (final bool game in <bool>[false, true]) {
        for (final GameModeLetThrough lt in GameModeLetThrough.values) {
          for (final bool dnd in <bool>[false, true]) {
            for (final bool sn in <bool>[false, true]) {
              for (final bool ss in <bool>[false, true]) {
                for (final bool bt in <bool>[false, true]) {
                  for (final AlertWindowVerdict w
                      in AlertWindowVerdict.values) {
                    final TriageContext c = TriageContext(
                      gameMode: game,
                      letThrough: lt,
                      selfDnd: dnd,
                      streamerDisablesNotifications: sn,
                      streamerDisablesSounds: ss,
                      streamerBreakthrough: bt,
                    );
                    expect(
                      decideTriage(u, c, window: w),
                      _expected(u, c, w),
                      reason: '$u $c $w',
                    );
                    rows++;
                  }
                }
              }
            }
          }
        }
      }
    }
    expect(rows, 5 * 2 * 2 * 2 * 2 * 2 * 2 * 3);
  });

  test('everything off allows everything, as upstream does', () {
    for (final PartyUrgency u in PartyUrgency.values) {
      for (final AlertWindowVerdict w in AlertWindowVerdict.values) {
        expect(decideTriage(u, const TriageContext(), window: w), _all);
      }
    }
  });

  group('Game mode', () {
    const TriageContext game = TriageContext(gameMode: true);

    test('holds a normal server message', () {
      expect(decideTriage(PartyUrgency.normal, game), _none);
    });

    test('keeps sound and speech for the voice channel, without a toast', () {
      expect(
        decideTriage(PartyUrgency.team, game),
        const TriageDecision(toast: false, sound: true, tts: true),
      );
    });

    test('lets a DM or mention through, unless calls only', () {
      expect(decideTriage(PartyUrgency.direct, game), _all);
      expect(
        decideTriage(
          PartyUrgency.direct,
          const TriageContext(
            gameMode: true,
            letThrough: GameModeLetThrough.callsOnly,
          ),
        ),
        _none,
      );
    });

    test(
      'a quiet follow-up gets no toast, sound or speech; escalation alerts',
      () {
        expect(
          decideTriage(
            PartyUrgency.direct,
            game,
            window: AlertWindowVerdict.quiet,
          ),
          _none,
        );
        expect(
          decideTriage(
            PartyUrgency.direct,
            game,
            window: AlertWindowVerdict.escalate,
          ),
          _all,
        );
      },
    );

    test('leaves the viewed channel and rings alone', () {
      expect(decideTriage(PartyUrgency.ambient, game), _all);
      expect(decideTriage(PartyUrgency.ring, game), _all);
    });
  });

  group('streamer mode', () {
    const TriageContext streamer = TriageContext(
      streamerDisablesNotifications: true,
      streamerDisablesSounds: true,
    );

    test('a DM shows a redacted, silent toast by default', () {
      expect(
        decideTriage(PartyUrgency.direct, streamer),
        const TriageDecision(
          toast: true,
          sound: false,
          tts: false,
          redactToast: true,
        ),
      );
    });

    test('without the breakthrough a DM shows nothing', () {
      expect(
        decideTriage(
          PartyUrgency.direct,
          const TriageContext(
            streamerDisablesNotifications: true,
            streamerBreakthrough: false,
          ),
        ).toast,
        isFalse,
      );
    });

    test('a normal message gets no toast', () {
      expect(decideTriage(PartyUrgency.normal, streamer).toast, isFalse);
      expect(decideTriage(PartyUrgency.normal, streamer).redactToast, isFalse);
    });

    test('the redacted toast keeps its sound when sounds are allowed', () {
      expect(
        decideTriage(
          PartyUrgency.direct,
          const TriageContext(streamerDisablesNotifications: true),
        ),
        const TriageDecision(
          toast: true,
          sound: true,
          tts: true,
          redactToast: true,
        ),
      );
    });
  });

  test('DND turns speech off and leaves the rest to upstream', () {
    expect(
      decideTriage(PartyUrgency.normal, const TriageContext(selfDnd: true)),
      const TriageDecision(toast: true, sound: true, tts: false),
    );
  });
}
