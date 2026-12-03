import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/quiet_status/quiet_label.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers/test_l10n.dart';

const StreamerModeState _streamerOff = StreamerModeState(autoEnable: false);
const StreamerModeState _streamerByHand = StreamerModeState(
  manualEnabled: true,
);
const StreamerModeState _streamerAuto = StreamerModeState(
  captureAppDetected: true,
);

GameModeState _game(
  Set<GameModeSource> sources, {
  Set<GameModeSource> paused = const <GameModeSource>{},
}) => GameModeState(sources: sources, pausedSources: paused);

final DateTime _now = DateTime(2026, 12, 3, 18, 5);

QuietLabel? _label({
  GameModeState game = const GameModeState(),
  String? status = 'online',
  DateTime? resetsAt,
  StreamerModeState streamer = _streamerOff,
  String locale = 'en-GB',
  bool use12Hour = false,
  FluxerLocalizations? l10n,
}) => quietLabel(
  game: game,
  status: status,
  statusResetsAt: resetsAt,
  streamer: streamer,
  now: _now,
  locale: locale,
  use12Hour: use12Hour,
  l10n: l10n ?? testL10n,
);

void main() {
  setUpAll(initializeDateFormatting);

  test('nothing quiet, nothing shown', () {
    expect(_label(), isNull);
    // Streamer mode that neither hides notifications nor mutes sounds holds
    // nothing.
    expect(
      _label(
        streamer: const StreamerModeState(
          manualEnabled: true,
          disableNotifications: false,
          disableSounds: false,
        ),
      ),
      isNull,
    );
  });

  group('Game mode', () {
    test('turned on by the player', () {
      final QuietLabel l = _label(
        game: _game(<GameModeSource>{GameModeSource.manual}),
      )!;
      expect(l.kind, QuietKind.gameMode);
      expect(l.label, testL10n.partyGameModeTitle);
      expect(l.reason, testL10n.partyQuietReasonByYou);
    });

    test('turned on by a full-screen game', () {
      final QuietLabel l = _label(
        game: _game(<GameModeSource>{GameModeSource.fullScreen}),
      )!;
      expect(l.label, 'Game mode · automatic');
      expect(l.reason, 'Turned on because a full-screen game is running');
      expect(l.reasonKind, QuietReason.fullScreen);
    });

    test('turned on by voice', () {
      final QuietLabel l = _label(
        game: _game(<GameModeSource>{GameModeSource.inVoice}),
      )!;
      expect(l.label, testL10n.partyQuietLabelGameModeAutomatic);
      expect(l.reason, "Turned on because you're in voice");
    });

    test('the player wins over a game, a game over voice', () {
      expect(
        _label(
          game: _game(<GameModeSource>{
            GameModeSource.inVoice,
            GameModeSource.fullScreen,
            GameModeSource.manual,
          }),
        )!.reasonKind,
        QuietReason.byYou,
      );
      expect(
        _label(
          game: _game(<GameModeSource>{
            GameModeSource.inVoice,
            GameModeSource.fullScreen,
          }),
        )!.reasonKind,
        QuietReason.fullScreen,
      );
      // A paused game leaves voice as the reason.
      expect(
        _label(
          game: _game(
            <GameModeSource>{GameModeSource.inVoice, GameModeSource.fullScreen},
            paused: <GameModeSource>{GameModeSource.fullScreen},
          ),
        )!.reasonKind,
        QuietReason.inVoice,
      );
    });

    test('paused until the game closes', () {
      final QuietLabel l = _label(
        game: _game(
          <GameModeSource>{GameModeSource.fullScreen},
          paused: <GameModeSource>{GameModeSource.fullScreen},
        ),
      )!;
      expect(l.kind, QuietKind.gameModePaused);
      expect(l.label, 'Game mode · paused until the game closes');
      expect(l.reason, testL10n.partyQuietReasonPaused);
    });
  });

  group('Do Not Disturb', () {
    test('without an end time', () {
      final QuietLabel l = _label(status: 'dnd')!;
      expect(l.kind, QuietKind.dnd);
      expect(l.label, testL10n.statusDnd);
      expect(l.reason, testL10n.partyQuietReasonByYou);
    });

    test('until a time today, in 24-hour and 12-hour clocks', () {
      final DateTime ends = DateTime(2026, 12, 3, 22, 30);
      expect(
        _label(status: 'dnd', resetsAt: ends)!.label,
        '${testL10n.statusDnd} · until 22:30',
      );
      expect(
        _label(
          status: 'dnd',
          resetsAt: ends,
          locale: 'en-US',
          use12Hour: true,
        )!.label,
        matches(
          RegExp('^${RegExp.escape(testL10n.statusDnd)} · until 10:30\\sPM\$'),
        ),
      );
    });

    test('a time in UTC is shown in local time', () {
      final DateTime ends = DateTime(2026, 12, 3, 22, 30);
      expect(
        _label(status: 'dnd', resetsAt: ends.toUtc())!.label,
        '${testL10n.statusDnd} · until 22:30',
      );
    });

    test('a time on another day carries its date', () {
      final String label = _label(
        status: 'dnd',
        resetsAt: DateTime(2026, 12, 4, 9),
      )!.label;
      expect(label, startsWith('${testL10n.statusDnd} · until '));
      expect(label, contains('09:00'));
      expect(label, contains('4'));
    });

    test('an end time in the past reads as plain Do Not Disturb', () {
      expect(
        _label(status: 'dnd', resetsAt: DateTime(2026, 12, 3, 17))!.label,
        testL10n.statusDnd,
      );
    });

    test('follows the language', () async {
      final FluxerLocalizations de = await FluxerLocalizations.delegate.load(
        const Locale('de'),
      );
      final String label = _label(
        status: 'dnd',
        resetsAt: DateTime(2026, 12, 3, 22, 30),
        locale: 'de-DE',
        l10n: de,
      )!.label;
      expect(label, startsWith(de.statusDnd));
      expect(label, contains('22:30'));
    });
  });

  group('streamer mode', () {
    test('turned on by the player', () {
      final QuietLabel l = _label(streamer: _streamerByHand)!;
      expect(l.kind, QuietKind.streamer);
      expect(l.label, 'Streamer mode · alerts hidden');
      expect(l.reason, testL10n.partyQuietReasonByYou);
    });

    test('says sounds muted when notifications still show', () {
      final QuietLabel l = _label(
        streamer: const StreamerModeState(
          manualEnabled: true,
          disableNotifications: false,
        ),
      )!;
      expect(l.kind, QuietKind.streamer);
      expect(l.label, 'Streamer mode · sounds muted');
      // Both held: the notifications are what the label names.
      expect(
        _label(streamer: _streamerByHand)!.label,
        'Streamer mode · alerts hidden',
      );
    });

    test('turned on because streaming software runs', () {
      final QuietLabel l = _label(streamer: _streamerAuto)!;
      expect(l.reasonKind, QuietReason.streamingApp);
      expect(l.reason, testL10n.partyQuietReasonStreamerAuto);
    });
  });

  test('precedence: Game mode, then DND, then streamer, then paused', () {
    final GameModeState on = _game(<GameModeSource>{GameModeSource.manual});
    final GameModeState paused = _game(
      <GameModeSource>{GameModeSource.fullScreen},
      paused: <GameModeSource>{GameModeSource.fullScreen},
    );
    expect(
      _label(game: on, status: 'dnd', streamer: _streamerByHand)!.kind,
      QuietKind.gameMode,
    );
    expect(
      _label(game: paused, status: 'dnd', streamer: _streamerByHand)!.kind,
      QuietKind.dnd,
    );
    expect(
      _label(game: paused, streamer: _streamerByHand)!.kind,
      QuietKind.streamer,
    );
    expect(_label(game: paused)!.kind, QuietKind.gameModePaused);
  });
}
