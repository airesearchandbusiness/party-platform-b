import 'dart:async';

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_binding.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_presenter.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_settings.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';
import 'package:fluxer_app/party/squad_alerts/squad_voice_snapshot_sink.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_account_user_id.dart';
import 'support/squad_alert_fakes.dart';

const StreamerModeState _hidingNotifications = StreamerModeState(
  manualEnabled: true,
  autoEnable: false,
);
const StreamerModeState _hidingNames = StreamerModeState(
  manualEnabled: true,
  autoEnable: false,
  disableNotifications: false,
);

const SquadWatchList _channelWatch = SquadWatchList(
  channels: <SquadWatchedChannel>[kSquadChannel],
);
const SquadWatchList _bothWatch = SquadWatchList(
  people: <SquadWatchedPerson>[kAdaPerson, kSamPerson],
  channels: <SquadWatchedChannel>[kSquadChannel],
);

/// The lines inside Party, without their timers.
class _Lines extends Toast {
  @override
  List<ToastEntry> build() => <ToastEntry>[];

  void set({required bool up}) => state = <ToastEntry>[
    if (up)
      const ToastEntry(
        toast: FluxerToast(message: 'other'),
        id: 1,
        isVisible: true,
      ),
  ];
}

MatchQuietTarget _quietTarget(MatchQuietKind kind) => MatchQuietTarget(
  kind: kind,
  id: kind == MatchQuietKind.guild ? kSquadChannel.guildId : kSquadId,
  name: 'squad',
);

/// When every harness starts.
final DateTime _start = DateTime.utc(2026, 1, 1, 20);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('registered as a shell binding', () {
    expect(partyShellBindings, contains(squadAlertBindingProvider));
  });

  group('one alert', () {
    test('a friend joining gives one after the gather window', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.join(kAda);
      expect(h.timers.single.duration, kSquadGatherWindow);
      expect(h.presenter.calls, 0);
      await h.gather();
      final SquadDesktopAlert alert = h.presenter.shown.single;
      expect(alert.title, 'Ada is in #squad');
      expect(alert.body, 'Night Raid');
      expect(alert.accountUserId, kSelf);
      expect(alert.issuedAt, h.now);
      expect(h.activeTimers, isEmpty);
    });

    test('two friends 5 s apart give one, 8 s after the first', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.join(kAda);
      h.now = h.now.add(const Duration(seconds: 5));
      h.join(kSam);
      expect(h.timers, hasLength(1), reason: 'the window is not extended');
      await h.gather();
      expect(h.presenter.shown.single.title, 'Ada and Sam are in #squad');
    });

    test('gone before the window ends gives none', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..join(kAda)
        ..leave(kAda);
      expect(h.activeTimers, isEmpty);
      // The next arrival gets a whole window of its own.
      h.join(kSam);
      expect(h.timers, hasLength(2));
      await h.gather();
      expect(h.presenter.shown.single.title, 'Sam is in #squad');
    });

    test('gone during the name lookup gives none', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.directory.during = () => h.leave(kAda);
      h.join(kAda);
      await h.gather();
      expect(h.directory.asked, hasLength(1));
      expect(h.presenter.calls, 0);
    });

    test('back after leaving during the lookup or a failed show', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.directory.during = () => h.leave(kAda);
      h.join(kAda);
      await h.gather();
      expect(h.presenter.calls, 0);
      h.directory.during = null;
      h.now = h.now.add(const Duration(seconds: 30));
      h.join(kAda);
      expect(h.activeTimers, hasLength(1), reason: 'never announced');

      h.presenter
        ..gate = Completer<void>()
        ..succeed = false;
      await h.gather();
      expect(h.presenter.shown, hasLength(1));
      h.leave(kAda);
      h.presenter.gate!.complete();
      await h.settle();
      h.presenter
        ..gate = null
        ..succeed = true;
      h.now = h.now.add(const Duration(seconds: 30));
      h.join(kAda);
      await h.gather();
      expect(h.presenter.live, <String>{kSquadId});
    });

    test('a channel that empties during the lookup counts again', () async {
      final SquadHarness h = SquadHarness(watch: _channelWatch);
      await h.start();
      h.directory.during = () => h.leave(kStranger);
      h.join(kStranger);
      await h.gather();
      expect(h.presenter.calls, 0);
      h.directory.during = null;
      h
        ..now = h.now.add(const Duration(seconds: 30))
        ..join(kStranger);
      await h.gather();
      expect(h.presenter.shown, hasLength(1));
    });

    test('a later friend is added to the alert on screen', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.join(kAda);
      await h.gather();
      h
        ..now = h.now.add(const Duration(minutes: 1))
        ..join(kSam);
      await h.gather();
      expect(
        h.presenter.shown.last.title,
        'Sam and Ada are in #squad',
        reason: 'the new one first',
      );
      h.leave(kSam);
      expect(h.presenter.live, <String>{kSquadId}, reason: 'Ada is there');
      h.leave(kAda);
      expect(h.presenter.live, isEmpty);

      // Ada was named at first, not again by the second alert: her quiet time
      // is not extended.
      h
        ..now = _start.add(kSquadGatherWindow + kSquadAlertCooldown)
        ..join(kAda);
      expect(h.activeTimers, hasLength(1));
    });

    test('someone who left is not carried over', () async {
      final SquadHarness h = SquadHarness(watch: _bothWatch);
      await h.start();
      h.join(kStranger);
      await h.gather();
      h
        ..join('yan')
        ..leave(kStranger)
        ..join(kAda);
      await h.gather();
      expect(h.presenter.shown.last.title, 'Ada is in #squad');
    });

    test('a stranger named for the channel stays named', () async {
      final SquadHarness h = SquadHarness(watch: _bothWatch);
      await h.start();
      h
        ..attention(WindowAttention.focused)
        ..join(kStranger);
      await h.gather();
      h.join(kAda);
      await h.gather();
      expect(h.presenter.inApp.last.message, 'Ada and Zed are in #squad');
      expect(h.directory.asked.last.fromChannelWatch, isTrue);
      expect(h.directory.asked[1].fromChannelWatch, isFalse);
    });

    test('a blocked person does not use up a channel', () async {
      final SquadHarness h = SquadHarness(watch: _channelWatch);
      await h.start();
      h.block(<String>{'mallory'});
      await h.settle();
      h.join('mallory');
      expect(h.timers, isEmpty);
      h.join(kStranger);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Zed is in #squad');
    });

    test('blocked while there: their alert goes and the next counts', () async {
      final SquadHarness h = SquadHarness(
        watch: _channelWatch,
        voice: <VoiceState>[voiceState('mallory')],
      );
      await h.start();
      h.block(<String>{'mallory'});
      await h.settle();
      expect(h.timers, isEmpty);
      h.join(kStranger);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Zed is in #squad');
      h.block(<String>{'mallory', kStranger});
      await h.settle();
      expect(h.presenter.live, isEmpty);
      h.block(const <String>{});
      await h.settle();
      expect(h.activeTimers, isEmpty, reason: 'unblocking is no arrival');
    });

    test('an unflagged bot does not use up a channel', () async {
      final SquadHarness h = SquadHarness(watch: _channelWatch);
      await h.start();
      h.directory.bots.add('dj');
      h.join('dj');
      await h.gather();
      expect(h.presenter.calls, 0);
      h.now = h.now.add(const Duration(minutes: 30));
      h.join(kStranger);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Zed is in #squad');
    });

    test('nor does one that was parked there before', () async {
      final SquadHarness h = SquadHarness(
        watch: _channelWatch,
        voice: <VoiceState>[voiceState('dj')],
      );
      h.directory.bots.add('dj');
      await h.start();
      h.join(kStranger);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Zed is in #squad');
    });

    test('nobody left to name gives none', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.directory.dropped.add(kAda);
      h.join(kAda);
      await h.gather();
      expect(h.presenter.calls, 0);
    });

    test('a failed show does not start the cooldown', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.presenter.succeed = false;
      h.join(kAda);
      await h.gather();
      expect(h.presenter.shown, hasLength(1));

      h.leave(kAda);
      h.now = h.now.add(const Duration(minutes: 3));
      h.presenter.succeed = true;
      h.join(kAda);
      await h.gather();
      expect(h.presenter.live, <String>{kSquadId});

      // Shown now, so the same trip again stays quiet.
      h.leave(kAda);
      h.now = h.now.add(const Duration(minutes: 3));
      h.join(kAda);
      expect(h.activeTimers, isEmpty);
    });

    test('focused, it is a toast with Join', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..attention(WindowAttention.focused)
        ..join(kAda);
      await h.gather();
      expect(h.presenter.shown, isEmpty);
      expect(h.presenter.inApp.single.message, 'Ada is in #squad');
      h.presenter.inApp.single.onJoin!();
      expect(h.joins, <String>[kSquadId]);
    });

    test('focused, several alerts share one toast without Join', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..attention(WindowAttention.focused)
        ..join(kAda)
        ..join(kSam, channelId: kOtherId);
      await h.gather();
      expect(
        h.presenter.inApp.single.message,
        'Sam is in #other\nAda is in #squad',
      );
      expect(h.presenter.inApp.single.onJoin, isNull);

      // It stays while one of the two is still true.
      h.leave(kSam);
      expect(h.presenter.inAppLive, isTrue);
      h.leave(kAda);
      expect(h.presenter.inAppLive, isFalse);
    });
  });

  group('nobody arrived', () {
    test('people in voice at start', () async {
      final SquadHarness h = SquadHarness(
        voice: <VoiceState>[voiceState(kAda)],
      );
      await h.start();
      h.voiceMap.updateBulk(<VoiceState>[
        voiceState(kAda),
        voiceState(kStranger),
      ]);
      expect(h.timers, isEmpty);
    });

    test('the first READY', () async {
      final SquadHarness h = SquadHarness(
        ready: false,
        linkState: GatewayState.connecting,
      );
      await h.start();
      h
        ..link(GatewayState.connected)
        ..ready(<VoiceState>[voiceState(kAda)]);
      await h.settle();
      expect(h.timers, isEmpty);
      h.join(kSam);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Sam is in #squad');
    });

    test('a READY after a drop, with the map cleared and refilled', () async {
      final SquadHarness h = SquadHarness(
        voice: <VoiceState>[voiceState(kAda)],
      );
      await h.start();
      h
        ..link(GatewayState.reconnecting)
        ..link(GatewayState.connected)
        ..ready(<VoiceState>[voiceState(kAda), voiceState(kSam)]);
      await h.settle();
      expect(h.timers, isEmpty);
    });

    test('a READY on a socket that never reported a drop', () async {
      final SquadHarness h = SquadHarness(
        voice: <VoiceState>[voiceState(kAda)],
      );
      await h.start();
      h.ready(<VoiceState>[voiceState(kAda), voiceState(kSam)]);
      await h.settle();
      expect(h.timers, isEmpty);
    });

    test('events replayed before RESUMED; a join after it counts', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..link(GatewayState.reconnecting)
        ..link(GatewayState.connected)
        ..join(kAda);
      expect(h.timers, isEmpty);
      h.bumpSession();
      await h.settle();
      expect(h.timers, isEmpty);
      h.join(kSam);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Sam is in #squad');
    });

    test('a drop between READY and the microtask stays offline', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..bumpSession()
        ..linkState = GatewayState.reconnecting;
      await h.settle();
      h.join(kAda);
      expect(h.timers, isEmpty);
    });

    test('a drop during the gather window forgets the arrival', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..join(kAda)
        ..link(GatewayState.reconnecting);
      expect(h.activeTimers, isEmpty);
      h
        ..link(GatewayState.connected)
        ..bumpSession();
      await h.settle();
      expect(h.activeTimers, isEmpty);
      expect(h.presenter.calls, 0);
    });

    test('a passive update that repeats what is known', () async {
      final SquadHarness h = SquadHarness(
        voice: <VoiceState>[voiceState(kAda)],
      );
      await h.start();
      h.voiceMap.updateBulk(<VoiceState>[voiceState(kAda)]);
      expect(h.timers, isEmpty);
      h.voiceMap.updateBulk(<VoiceState>[voiceState(kAda), voiceState(kSam)]);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Sam is in #squad');
    });

    test('a server that loads late, and one back from an outage', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      final SquadVoiceSnapshotSink sink = h.container.read(
        squadVoiceSnapshotSinkProvider,
      );
      void snapshot(List<VoiceState> states) {
        sink(kGuildId, states);
        h.voiceMap.replaceGuild(kGuildId, states);
      }

      snapshot(<VoiceState>[voiceState(kAda)]);
      expect(h.timers, isEmpty);
      h.voiceMap.replaceGuild(kGuildId, const <VoiceState>[]);
      snapshot(<VoiceState>[voiceState(kAda)]);
      expect(h.timers, isEmpty);
      h.join(kSam);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Sam is in #squad');
    });

    test('a friend added while already in voice', () async {
      final SquadHarness h = SquadHarness(
        watch: const SquadWatchList(people: <SquadWatchedPerson>[kAdaPerson]),
        voice: <VoiceState>[voiceState(kSam)],
      );
      await h.start();
      h
        ..join(kAda)
        ..edit(const SquadWatchAddPerson(kSamPerson))
        ..join(kStranger);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Ada is in #squad');
    });
  });

  group('not the moment', () {
    test('already in that call on this device', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.session.sessionState = const VoiceSessionState(
        isConnected: true,
        guildId: kGuildId,
        channelId: kSquadId,
      );
      h.join(kAda);
      await h.gather();
      expect(h.presenter.calls, 0);
    });

    test('already in that call on another device', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..join(kSelf)
        ..join(kAda);
      await h.gather();
      expect(h.presenter.calls, 0);
    });

    test('Do Not Disturb: none, and none later', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..dnd(on: true)
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h
        ..dnd(on: false)
        ..gameMode(on: false);
      await h.settle();
      expect(h.activeTimers, isEmpty);
      expect(h.presenter.calls, 0);
    });

    test('Do Not Disturb: a short trip after it is not news', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..dnd(on: true)
        ..join(kAda);
      await h.gather();
      h
        ..dnd(on: false)
        ..leave(kAda)
        ..now = h.now.add(const Duration(minutes: 1))
        ..join(kAda);
      expect(h.activeTimers, isEmpty);
    });

    test('streamer mode: none, and none later', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..streamer.set(_hidingNotifications)
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h
        ..streamer.set(const StreamerModeState(autoEnable: false))
        ..gameMode(on: false);
      await h.settle();
      expect(h.activeTimers, isEmpty);
      expect(h.presenter.calls, 0);
    });

    test('desktop notifications off: only the toast when focused', () async {
      final SquadHarness h = SquadHarness(notificationsOn: false);
      await h.start();
      h.join(kAda);
      await h.gather();
      expect(h.presenter.calls, 0);
      h
        ..attention(WindowAttention.focused)
        ..join(kSam);
      await h.gather();
      expect(h.presenter.inApp, hasLength(1));
    });
  });

  group('Quiet on this device', () {
    for (final MatchQuietKind kind in <MatchQuietKind>[
      MatchQuietKind.channel,
      MatchQuietKind.guild,
    ]) {
      test('a quiet ${kind.name} holds the alert until it ends', () async {
        final SquadHarness h = SquadHarness();
        await h.start();
        final MatchQuietTarget target = _quietTarget(kind);
        final MatchQuietNotifier quiets = h.container.read(
          matchQuietProvider.notifier,
        );
        expect(
          quiets.quiet(target, const MatchQuietChoice.lasting(3600)),
          MatchQuietResult.started,
        );
        h.join(kAda);
        await h.gather();
        expect(h.presenter.calls, 0);
        quiets.recordHeld(target.key, isMention: false);
        expect(h.activeTimers, isEmpty);
        quiets.stop(target.key);
        await h.gather();
        expect(h.presenter.shown.single.title, 'Ada is in #squad');
      });
    }

    for (final bool snapshot in <bool>[false, true]) {
      test('moving on to a channel that is not quiet gives the alert '
          '(${snapshot ? 'server snapshot' : 'voice update'})', () async {
        final SquadHarness h = SquadHarness();
        await h.start();
        h.container
            .read(matchQuietProvider.notifier)
            .quiet(
              _quietTarget(MatchQuietKind.channel),
              const MatchQuietChoice.lasting(3600),
            );
        h
          ..join(kAda)
          ..join(kSam);
        await h.gather();
        expect(h.presenter.calls, 0);
        expect(h.activeTimers, isEmpty);

        if (snapshot) {
          h.container.read(squadVoiceSnapshotSinkProvider)(
            kGuildId,
            <VoiceState>[
              voiceState(kAda, channelId: kOtherId),
              voiceState(kSam),
            ],
          );
        } else {
          h.join(kAda, channelId: kOtherId);
        }
        expect(h.activeTimers.single.duration, kSquadGatherWindow);
        await h.gather();
        final SquadDesktopAlert alert = h.presenter.shown.single;
        expect(alert.channelId, kOtherId);
        expect(alert.title, startsWith('Ada is in'));
        // Sam is still in the quiet channel.
        expect(h.activeTimers, isEmpty);
      });
    }

    test('moving on to another quiet channel goes on waiting', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      final MatchQuietTarget target = _quietTarget(MatchQuietKind.guild);
      final MatchQuietNotifier quiets = h.container.read(
        matchQuietProvider.notifier,
      )..quiet(target, const MatchQuietChoice.lasting(3600));
      h.join(kAda);
      await h.gather();
      h.join(kAda, channelId: kOtherId);
      await h.gather();
      expect(h.presenter.calls, 0);
      quiets.stop(target.key);
      await h.gather();
      expect(h.presenter.shown.single.channelId, kOtherId);
    });

    test('still quiet after Game mode: it goes on waiting', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      final MatchQuietTarget target = _quietTarget(MatchQuietKind.channel);
      final MatchQuietNotifier quiets = h.container.read(
        matchQuietProvider.notifier,
      )..quiet(target, const MatchQuietChoice.lasting(3600));
      h
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h.gameMode(on: false);
      await h.gather();
      expect(h.presenter.calls, 0);
      quiets.stop(target.key);
      await h.gather();
      expect(h.presenter.shown, hasLength(1));
    });
  });

  group('Game mode', () {
    test('someone who changes channel still waits for the end', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h.join(kAda, channelId: kOtherId);
      expect(h.activeTimers, isEmpty);
      h.gameMode(on: false);
      await h.gather();
      expect(h.presenter.shown.single.channelId, kOtherId);
    });

    test('waits for the end and shows who is still there', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda)
        ..join(kSam);
      await h.gather();
      expect(h.presenter.calls, 0);
      h
        ..leave(kSam)
        ..gameMode(on: false);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Ada is in #squad');
    });

    test('waits for the line that says what waited, and for the one after '
        'it', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h
        ..gameMode(on: false)
        ..attention(WindowAttention.focused)
        ..presenter.otherToastUp = true;
      await h.gather();
      expect(h.presenter.calls, 0, reason: 'it would replace that line');
      expect(h.activeTimers.single.duration, kSquadOtherToastWait);
      h.join(kSam);
      // A reminder came next: that is unread as well.
      await h.gather();
      expect(h.presenter.calls, 0);
      expect(h.activeTimers.single.duration, kSquadOtherToastWait);
      h.presenter.otherToastUp = false;
      await h.gather();
      expect(h.presenter.inApp.single.message, 'Ada and Sam are in #squad');
      expect(h.activeTimers, isEmpty);
    });

    test('comes soon after the other line went, not on its heels', () async {
      final SquadHarness h = SquadHarness(
        extra: <Override>[toastProvider.overrideWith(_Lines.new)],
      );
      final _Lines lines = h.container.read(toastProvider.notifier) as _Lines;
      await h.start();
      h
        ..attention(WindowAttention.focused)
        ..presenter.otherToastUp = true
        ..join(kAda);
      lines.set(up: true);
      expect(h.activeTimers.single.duration, kSquadGatherWindow);
      await h.gather();
      expect(h.activeTimers.single.duration, kSquadOtherToastWait);
      h.presenter.otherToastUp = false;
      lines.set(up: false);
      expect(h.activeTimers.single.duration, kSquadNoticeGap);
      await h.gather();
      expect(h.presenter.inApp.single.message, 'Ada is in #squad');
      expect(h.activeTimers, isEmpty);
    });

    test('a system notification waits for no toast', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.presenter.otherToastUp = true;
      h.join(kAda);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Ada is in #squad');
    });

    test('nobody left at the end: nothing', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h
        ..leave(kAda)
        ..gameMode(on: false);
      expect(h.activeTimers, isEmpty);
    });

    test('a held alert survives a reconnect', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda)
        ..join(kSam, channelId: kOtherId);
      await h.gather();
      h
        ..link(GatewayState.reconnecting)
        ..link(GatewayState.connected)
        ..ready(<VoiceState>[voiceState(kAda)]);
      await h.settle();
      expect(h.activeTimers, isEmpty);
      h.gameMode(on: false);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Ada is in #squad');
    });

    test('a match that ends offline is caught up on reconnect', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h
        ..link(GatewayState.reconnecting)
        ..gameMode(on: false);
      expect(h.activeTimers, isEmpty);
      h
        ..link(GatewayState.connected)
        ..bumpSession();
      await h.settle();
      await h.gather();
      expect(h.presenter.shown.single.title, 'Ada is in #squad');
    });

    test('a blip right after the match does not lose it', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      h.gameMode(on: false);
      expect(h.activeTimers, hasLength(1));
      h
        ..link(GatewayState.reconnecting)
        ..link(GatewayState.connected)
        ..bumpSession();
      await h.settle();
      await h.gather();
      expect(h.presenter.shown.single.title, 'Ada is in #squad');

      // Told once: nothing is left to release.
      h
        ..gameMode(on: true)
        ..gameMode(on: false);
      expect(h.activeTimers, isEmpty);
    });

    test('"also in Game mode" shows it right away', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..gameMode(on: true)
        ..join(kAda);
      await h.gather();
      expect(h.presenter.calls, 0);
      h.set(kSquadAlertsInGameMode, value: true);
      await h.gather();
      expect(h.presenter.shown, hasLength(1));
    });
  });

  group('taken off the screen', () {
    Future<SquadHarness> shown({SquadWatchList watch = kFriendsWatch}) async {
      final SquadHarness h = SquadHarness(watch: watch);
      await h.start();
      h.join(kAda);
      await h.gather();
      expect(h.presenter.live, <String>{kSquadId});
      return h;
    }

    test('when none of its people is left there', () async {
      final SquadHarness h = await shown();
      h.join(kAda, channelId: kOtherId);
      expect(h.presenter.live, isEmpty);
    });

    test('when the player joins that channel', () async {
      final SquadHarness h = await shown();
      h.session.sessionState = const VoiceSessionState(
        isConnecting: true,
        guildId: kGuildId,
        channelId: kSquadId,
      );
      await h.settle();
      expect(h.presenter.live, isEmpty);
    });

    test('when the switch goes off', () async {
      final SquadHarness h = await shown();
      h.set(kSquadAlertsEnabled, value: false);
      await h.settle();
      expect(h.presenter.live, isEmpty);
    });

    test('when its person is taken off the list', () async {
      final SquadHarness h = await shown();
      h.edit(const SquadWatchRemovePerson(kSam));
      expect(h.presenter.live, <String>{kSquadId});
      h.edit(const SquadWatchRemovePerson(kAda));
      await h.settle();
      expect(h.presenter.live, isEmpty);
    });

    test('when streamer mode hides notifications', () async {
      final SquadHarness h = await shown();
      h.streamer.set(_hidingNotifications);
      await h.settle();
      expect(h.presenter.live, isEmpty);
    });

    test('when names are hidden, but not a nameless one', () async {
      final SquadHarness h = await shown();
      h.streamer.set(_hidingNames);
      await h.settle();
      expect(h.presenter.live, isEmpty);

      h.join(kSam);
      await h.gather();
      expect(h.presenter.live, <String>{kSquadId});
      final SquadDesktopAlert alert = h.presenter.shown.last;
      expect('${alert.title} ${alert.body}', isNot(contains('Sam')));
      expect('${alert.title} ${alert.body}', isNot(contains('squad')));
      expect('${alert.title} ${alert.body}', isNot(contains('Night Raid')));
      h.join(kStranger);
      expect(h.presenter.live, <String>{kSquadId});
    });

    test('a named toast goes when names are hidden', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h
        ..attention(WindowAttention.focused)
        ..join(kAda);
      await h.gather();
      expect(h.presenter.inAppLive, isTrue);
      h.streamer.set(_hidingNames);
      await h.settle();
      expect(h.presenter.inAppLive, isFalse);
    });

    test('after a reconnect, when they left meanwhile', () async {
      final SquadHarness h = await shown();
      h.link(GatewayState.reconnecting);
      expect(h.presenter.live, isNotEmpty, reason: 'nobody knows yet');
      h
        ..link(GatewayState.connected)
        ..ready(const <VoiceState>[]);
      await h.settle();
      expect(h.presenter.live, isEmpty);
    });

    test('names hidden while the system shows it', () async {
      final SquadHarness h = SquadHarness();
      await h.start();
      h.presenter.gate = Completer<void>();
      h.join(kAda);
      await h.gather();
      expect(h.presenter.shown, hasLength(1));
      h.streamer.set(_hidingNames);
      h.presenter.gate!.complete();
      await h.settle();
      expect(h.presenter.live, isEmpty);
    });
  });

  group('the account goes away', () {
    for (final (String how, void Function(SquadHarness h) act)
        in <(String, void Function(SquadHarness h))>[
          ('switch', (SquadHarness h) => h.signIn('other')),
          ('sign-out', (SquadHarness h) => h.signOut()),
          ('disposal', (SquadHarness h) => h.dispose()),
        ]) {
      test('$how during a name lookup shows nothing', () async {
        accountUserIdTestFallback = null;
        addTearDown(() => accountUserIdTestFallback = kTestAccountUserId);
        final SquadHarness h = SquadHarness();
        await h.start();
        h.directory.gate = Completer<void>();
        h.join(kAda);
        await h.gather();
        act(h);
        await h.settle();
        h.directory.gate!.complete();
        await h.settle();
        expect(h.presenter.shown, isEmpty);
      });

      test('$how during a show leaves nothing on screen', () async {
        accountUserIdTestFallback = null;
        addTearDown(() => accountUserIdTestFallback = kTestAccountUserId);
        final SquadHarness h = SquadHarness();
        await h.start();
        h.presenter.gate = Completer<void>();
        h.join(kAda);
        await h.gather();
        expect(h.presenter.shown, hasLength(1));
        act(h);
        await h.settle();
        h.presenter.gate!.complete();
        await h.settle();
        expect(h.presenter.live, isEmpty);
      });

      test('$how withdraws what is on screen and stops', () async {
        accountUserIdTestFallback = null;
        addTearDown(() => accountUserIdTestFallback = kTestAccountUserId);
        final SquadHarness h = SquadHarness();
        await h.start();
        h.join(kAda);
        await h.gather();
        h.join(kSam);
        final SquadVoiceSnapshotSink sink = h.container.read(
          squadVoiceSnapshotSinkProvider,
        );
        expect(sink.handler, isNotNull);
        act(h);
        await h.settle();
        expect(h.presenter.live, isEmpty);
        expect(h.activeTimers, isEmpty);
        expect(sink.handler, isNull);
        expect(h.linkChanges.hasListener, isFalse);
      });
    }
  });

  group('starts nothing', () {
    for (final (String name, SquadHarness Function() make)
        in <(String, SquadHarness Function())>[
          (
            'on a phone',
            () => SquadHarness(platform: PartySettingsPlatform.mobile),
          ),
          ('with the switch off', () => SquadHarness(enabled: false)),
          (
            'with an empty list',
            () => SquadHarness(watch: SquadWatchList.empty),
          ),
        ]) {
      test(name, () async {
        final SquadHarness h = make();
        await h.start();
        h
          ..join(kAda)
          ..join(kSam)
          ..bumpSession();
        await h.settle();
        expect(h.timers, isEmpty);
        expect(h.linkChanges.hasListener, isFalse);
        expect(
          h.container.read(squadVoiceSnapshotSinkProvider).handler,
          isNull,
        );
        h.dispose();
        expect(h.presenter.calls, 0);
      });
    }

    test('until the first entry is added', () async {
      final SquadHarness h = SquadHarness(watch: SquadWatchList.empty);
      await h.start();
      h.edit(const SquadWatchAddChannel(kSquadChannel));
      await h.settle();
      h.join(kStranger);
      await h.gather();
      expect(h.presenter.shown.single.title, 'Zed is in #squad');
    });
  });
}
