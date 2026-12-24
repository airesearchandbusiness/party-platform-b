import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/deep_links/deep_link_handler.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show currentUserIdProvider;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_advance.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_game_reader.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_text.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_triage.dart';
import 'package:fluxer_app/party/now_playing/now_playing_binding.dart'
    show NowPlayingProbe;

/// How long the line about an ended quiet stays.
const Duration kMatchQuietNoticeDuration = Duration(seconds: 10);

/// How long no other line may have been on screen before this one shows.
/// Only one shows at a time: a new one replaces the one on screen and drops
/// one still waiting to appear, and between two of them the list is empty
/// for a moment.
const Duration kMatchQuietNoticeGap = Duration(seconds: 1);

/// Shortest wait before a look, so a look that keeps failing cannot spin.
const Duration _kShortestWait = Duration(seconds: 1);

/// Starts a one-shot timer.
typedef MatchQuietTimerFactory =
    Timer Function(Duration delay, void Function() onDone);

final Provider<MatchQuietTimerFactory> matchQuietTimerFactoryProvider =
    Provider<MatchQuietTimerFactory>(
      (Ref ref) => Timer.new,
      name: 'matchQuietTimerFactory',
    );

/// Shows the line about an ended quiet; tests replace it.
final Provider<void Function(FluxerToast toast)> matchQuietNoticeProvider =
    Provider<void Function(FluxerToast toast)>(
      (Ref ref) =>
          (FluxerToast toast) => ref.read(toastProvider.notifier).show(toast),
      name: 'matchQuietNotice',
    );

/// Opens the first held message by its route, the way a notification click
/// does; tests replace it.
final Provider<void Function(String path)> matchQuietOpenPathProvider =
    Provider<void Function(String path)>(
      (Ref ref) =>
          (String path) =>
              ref.read(deepLinkHandlerProvider.notifier).handlePath(path),
      name: 'matchQuietOpenPath',
    );

/// Shell binding: ends quiets when the game closes or their time is up, and
/// says once, when the player next looks at Party, what arrived meanwhile.
///
/// Keeps no timer and looks for no game while nothing is quiet. Rebuilt for
/// each account, so a waiting line never reaches the next one. Does nothing
/// on phones.
final Provider<void> matchQuietBindingProvider = Provider<void>((Ref ref) {
  try {
    if (!matchQuietSupported) {
      return;
    }
    final _MatchQuietBinding binding = _MatchQuietBinding(
      ref,
      ref.watch(currentUserIdProvider),
    );
    ref
      ..onDispose(binding.dispose)
      // Kept alive here so the triage finds the threads ready.
      ..listen<Map<String, String>>(matchQuietThreadParentsProvider, (_, _) {})
      // Not on every held message: only what decides the next wake.
      ..listen<(bool, DateTime?)>(
        matchQuietProvider.select(
          (MatchQuietState s) => (s.waitsForGameEnd, matchQuietNearestEnd(s)),
        ),
        (_, _) => binding.schedule(),
        fireImmediately: true,
      )
      ..listen<WindowAttention>(
        windowAttentionProvider,
        (_, WindowAttention next) => binding.onAttention(next),
      )
      ..listen<List<ToastEntry>>(
        toastProvider,
        (_, _) => binding.waitForQuietScreen(),
      );
  } on Object catch (error, stackTrace) {
    // Optional: a bug here must not break the shell.
    talker.error('[MatchQuiet] failed to start', error, stackTrace);
  }
}, name: 'matchQuietBinding');

class _MatchQuietBinding {
  _MatchQuietBinding(this._ref, this._userId);

  final Ref _ref;
  final String? _userId;

  Timer? _wake;
  Timer? _notice;
  bool _disposed = false;
  MatchQuietGameReader? _reader;
  NowPlayingProbe? _readerProbe;

  /// Ended quiets the player has not been told about, by place.
  final Map<String, EndedMatchQuiet> _waiting = <String, EndedMatchQuiet>{};

  void dispose() {
    _disposed = true;
    _wake?.cancel();
    _wake = null;
    _notice?.cancel();
    _notice = null;
    _waiting.clear();
  }

  bool get _sameAccount => _ref.read(currentUserIdProvider) == _userId;

  Timer _after(Duration delay, void Function() onDone) =>
      _ref.read(matchQuietTimerFactoryProvider)(delay, onDone);

  /// Sets the one timer for the next look, or none when nothing is quiet.
  void schedule() {
    _wake?.cancel();
    _wake = null;
    if (_disposed) {
      return;
    }
    final MatchQuietState state = _ref.read(matchQuietProvider);
    if (!state.waitsForGameEnd) {
      _reader = null;
      _readerProbe = null;
    }
    final DateTime now = _ref.read(matchQuietClockProvider)();
    final DateTime? next = matchQuietNextWake(state, now);
    if (next == null) {
      return;
    }
    final Duration delay = next.difference(now);
    _wake = _after(delay < _kShortestWait ? _kShortestWait : delay, _onWake);
  }

  void onAttention(WindowAttention next) {
    // The timer may be late after the PC slept: catch up now.
    if (next == WindowAttention.focused &&
        !_disposed &&
        !_ref.read(matchQuietProvider).isEmpty) {
      _onWake();
    }
    waitForQuietScreen();
  }

  void _onWake() {
    if (_disposed) {
      return;
    }
    try {
      final MatchQuietState state = _ref.read(matchQuietProvider);
      final GameReading? reading = state.waitsForGameEnd ? _look(state) : null;
      _remember(_ref.read(matchQuietProvider.notifier).advance(reading));
    } on Object catch (error, stackTrace) {
      talker.error('[MatchQuiet] check failed', error, stackTrace);
    } finally {
      // Whatever happened, a quiet must not be left without its timer.
      schedule();
    }
    waitForQuietScreen();
  }

  GameReading? _look(MatchQuietState state) {
    final NowPlayingProbe? probe = _ref.read(matchQuietProbeProvider);
    if (probe == null) {
      return null;
    }
    if (_reader == null || _readerProbe != probe) {
      _reader = MatchQuietGameReader(probe);
      _readerProbe = probe;
    }
    return _reader!.read(state.games);
  }

  void _remember(List<EndedMatchQuiet> ended) {
    for (final EndedMatchQuiet next in ended) {
      final String key = next.quiet.target.key;
      final EndedMatchQuiet? earlier = _waiting.remove(key);
      _waiting[key] = earlier == null
          ? next
          : EndedMatchQuiet(
              next.quiet.copyWith(
                held: earlier.quiet.held.plus(next.quiet.held),
              ),
              next.reason,
            );
    }
  }

  bool get _mayShow =>
      _ref.read(windowAttentionProvider) == WindowAttention.focused &&
      _ref.read(toastProvider).isEmpty;

  /// Starts the wait for [kMatchQuietNoticeGap] without another line, afresh
  /// at every change, if there is something to say and someone looking.
  void waitForQuietScreen() {
    _notice?.cancel();
    _notice = null;
    if (_disposed || _waiting.isEmpty || !_mayShow) {
      return;
    }
    _notice = _after(kMatchQuietNoticeGap, _show);
  }

  void _show() {
    _notice = null;
    if (_disposed || _waiting.isEmpty || !_mayShow) {
      return;
    }
    final List<EndedMatchQuiet> ended = _waiting.values.toList();
    _waiting.clear();
    try {
      final MatchQuietEndNotice? notice = matchQuietEndNotice(
        ended,
        state: _ref.read(matchQuietProvider),
      );
      if (notice == null || !_sameAccount) {
        return;
      }
      final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
      final String? path = notice.firstPath;
      final void Function(String) open = _ref.read(matchQuietOpenPathProvider);
      _ref.read(matchQuietNoticeProvider)(
        FluxerToast(
          message: matchQuietEndText(
            l10n,
            notice,
            hideNames: _ref
                .read(streamerModeProvider)
                .shouldHidePersonalInformation,
          ),
          duration: kMatchQuietNoticeDuration,
          action: path == null
              ? null
              : FluxerToastAction(
                  label: l10n.partyMatchQuietShowMessage,
                  onPressed: () => open(path),
                ),
        ),
      );
    } on Object catch (error, stackTrace) {
      talker.error('[MatchQuiet] end notice failed', error, stackTrace);
    }
  }
}
