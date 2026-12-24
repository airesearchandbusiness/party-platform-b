import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/spoken_roster/roster_gate.dart';
import 'package:fluxer_app/party/spoken_roster/roster_name.dart';
import 'package:fluxer_app/party/spoken_roster/roster_name_source.dart';
import 'package:fluxer_app/party/spoken_roster/roster_phrase.dart';
import 'package:fluxer_app/party/spoken_roster/roster_tracker.dart';
import 'package:fluxer_app/party/spoken_roster/roster_voice.dart';
import 'package:fluxer_app/party/spoken_roster/spoken_roster_settings.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

/// How long after a message was read aloud an announcement waits. Message
/// reading reports "not speaking" for a moment between two messages.
const Duration kRosterAfterSpeechGap = Duration(milliseconds: 300);

/// After this many announcements in a row that the voice could not say, no
/// more are tried until the next call.
const int kRosterMaxVoiceFailures = 3;

/// Says who joins and leaves the player's call. Registered in
/// `partyShellBindings`.
///
/// While the setting is off, nobody is signed in or the device has no voice,
/// it listens to nothing else. A toggle or an account switch starts over
/// with an empty roster.
final Provider<void> spokenRosterBindingProvider = Provider.autoDispose<void>((
  Ref ref,
) {
  _SpokenRosterController? controller;
  ref.onDispose(() => controller?.dispose());
  try {
    if (!ref.watch(partySettingProvider(kSpokenRosterEnabled))) {
      return;
    }
    final String? accountUserId = accountUserIdOrNull(ref, watch: true);
    if (accountUserId == null) {
      return;
    }
    final RosterVoice? voice = ref.watch(rosterVoiceProvider);
    if (voice == null) {
      return;
    }
    controller = _SpokenRosterController(ref, voice, accountUserId)..start();
  } on Object catch (error, stackTrace) {
    // Optional: a bug here must not break the shell.
    controller?.dispose();
    talker.warning('[Party][SpokenRoster] Unavailable', error, stackTrace);
  }
}, name: 'spokenRosterBinding');

typedef _Call = ({
  String? guildId,
  String? channelId,
  String? activeConnectionId,
});

/// A name being looked up; [name] stays null until it is found, and if it
/// never is.
class _NameSlot {
  String? name;
}

/// Feeds the pure tracker with the live providers and gives what it wants
/// said to the voice, one sentence at a time.
class _SpokenRosterController {
  _SpokenRosterController(this._ref, this._voice, this._accountUserId);

  final Ref _ref;
  final RosterVoice _voice;
  final String _accountUserId;

  RosterTrackerState _state = const RosterTrackerState();
  final RosterMentionLimiter _limiter = RosterMentionLimiter();

  /// Names for the unsaid changes, by user id. A slot that is no longer in
  /// here (said, cancelled or cleared) ignores its answer, so nothing waits
  /// for a lookup and nothing outlives a call or an account.
  final Map<String, _NameSlot> _names = <String, _NameSlot>{};

  /// The voice states of the look before, for the server profile of someone
  /// who is no longer in them.
  Map<String, VoiceState> _seenStates = const <String, VoiceState>{};
  Set<String> _blocked = const <String>{};

  Timer? _timer;

  /// No announcement before this: a message was just read.
  DateTime? _quietUntil;

  /// The announcement being said by this controller, or null.
  Object? _speaking;
  int _voiceFailures = 0;
  bool _disposed = false;

  bool get _gaveUp => _voiceFailures >= kRosterMaxVoiceFailures;

  void start() {
    _listen(
      voiceStatesMapProvider(_accountUserId),
      (Map<String, VoiceState> _) => _look(),
    );
    _listen(voiceSessionProvider.select(_callOf), (_Call _) => _look());
    _listen(voiceConnectionPhaseProvider, (VoiceConnectionPhase _) => _look());
    _listen(gatewaySessionRecoveryProvider, (int _) => _onSessionRecovery());
    _listen(blockedUserIdsProvider, _onBlockList);
    _listen(
      fluxerTtsServiceProvider.select(
        (FluxerTtsSpeakingState s) => s.isSpeaking,
      ),
      (bool reading) => _onReading(reading: reading),
    );
    _listen(rosterSampleActiveProvider, (bool active) {
      if (active) {
        _stopVoice();
      }
      _pump();
    });
    _listen(
      selfAudioStateProvider.select((SelfAudioState s) => s.speakerOff),
      (bool _) => _onGateInput(),
    );
    _listen(
      userSettingsStatusProvider.select(
        (UserSettingsResponse? s) => isPresenceDoNotDisturb(s?.status),
      ),
      (bool _) => _onGateInput(),
    );
    _listen(
      streamerModeProvider.select(
        (StreamerModeState s) => s.shouldDisableSounds,
      ),
      (bool _) => _onGateInput(),
    );
    _listen(
      soundPreferencesProvider.select(
        (SoundPreferencesState s) => (s.allSoundsDisabled, s.masterVolume),
      ),
      ((bool, double) _) => _onGateInput(),
    );
    _listen(
      partySettingProvider(kSpokenRosterVolume),
      (int _) => _onGateInput(),
    );
    _blocked = _ref.read(blockedUserIdsProvider);
    _look();
  }

  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _timer?.cancel();
    _timer = null;
    _names.clear();
    _state = const RosterTrackerState();
    _stopVoice();
  }

  void _listen<T>(ProviderListenable<T> provider, void Function(T) onChange) {
    _ref.listen<T>(
      provider,
      (_, T next) => _guarded(() => onChange(next)),
      onError: _logError,
    );
  }

  void _guarded(void Function() body) {
    if (_disposed) {
      return;
    }
    try {
      body();
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    }
  }

  void _logError(Object error, StackTrace stackTrace) =>
      talker.error('[Party][SpokenRoster] Failed', error, stackTrace);

  static _Call _callOf(VoiceSessionState s) => (
    guildId: s.guildId,
    channelId: s.channelId,
    activeConnectionId: s.activeConnectionId,
  );

  // What the call looks like.

  RosterObservation _observe() {
    final _Call call = _callOf(_ref.read(voiceSessionProvider));
    return rosterObservationFrom(
      voiceStates: _ref.read(voiceStatesMapProvider(_accountUserId)),
      guildId: call.guildId,
      channelId: call.channelId,
      activeConnectionId: call.activeConnectionId,
      phaseConnected:
          _ref.read(voiceConnectionPhaseProvider) ==
          VoiceConnectionPhase.connected,
      accountUserId: _accountUserId,
      blockedUserIds: _blocked,
    );
  }

  /// Takes in the call as it is now. With [silently], or while nothing may
  /// be said, the roster is followed without anything to announce, so that
  /// undeafening never reads out a backlog.
  void _look({bool silently = false}) {
    _apply(_observe(), silently: silently);
    _seenStates = _ref.read(voiceStatesMapProvider(_accountUserId));
    _pump();
  }

  void _apply(RosterObservation observation, {bool silently = false}) {
    final bool newCall = observation.callKey != _state.callKey;
    if (newCall) {
      _voiceFailures = 0;
    }
    final DateTime now = clock.now();
    _state = silently || _gaveUp || !_gateOpen()
        ? adoptSilently(_state, observation, now)
        : observeRoster(_state, observation, now);
    if (newCall || !observation.trusted) {
      _stopVoice();
    }
    _syncNames();
  }

  /// On READY this comes before the list is emptied and refilled; after a
  /// resume, missed changes are replayed. Neither is news, so the call has
  /// to settle again.
  void _onSessionRecovery() {
    _apply(_observe().untrusted);
    _look();
  }

  void _onBlockList(Set<String> blocked) {
    // A refreshed friend list is a new set with the same people.
    if (setEquals(blocked, _blocked)) {
      return;
    }
    _blocked = blocked;
    _look(silently: true);
  }

  // Names.

  void _syncNames() {
    final Set<String> pending = _state.pendingIds;
    _names.removeWhere((String userId, _) => !pending.contains(userId));
    for (final String userId in pending) {
      if (!_names.containsKey(userId)) {
        unawaited(_lookUpName(userId));
      }
    }
  }

  Future<void> _lookUpName(String userId) async {
    final _NameSlot slot = _names[userId] = _NameSlot();
    try {
      final String? raw = await _ref.read(rosterNameLookupProvider)(
        userId: userId,
        guildId: _ref.read(voiceSessionProvider).guildId,
        member: _memberOf(userId),
      );
      slot.name = raw == null ? null : speakableRosterName(raw);
    } on Object catch (error) {
      talker.debug('[Party][SpokenRoster] No name: ${error.runtimeType}');
    }
  }

  GuildMemberResponse? _memberOf(String userId) {
    final String? channelId = _ref.read(voiceSessionProvider).channelId;
    for (final Map<String, VoiceState> states in <Map<String, VoiceState>>[
      _ref.read(voiceStatesMapProvider(_accountUserId)),
      _seenStates,
    ]) {
      for (final VoiceState state in states.values) {
        if (state.userId == userId &&
            state.channelId == channelId &&
            state.member != null) {
          return state.member;
        }
      }
    }
    return null;
  }

  // When to speak.

  double _volume() => rosterSpeechVolume(
    masterPercent: _ref.read(soundPreferencesProvider).masterVolume,
    ownPercent: _ref.read(partySettingProvider(kSpokenRosterVolume)),
  );

  bool _gateOpen() => rosterMaySpeak(
    RosterGateInputs(
      volume: _volume(),
      speakerOff: _ref.read(selfAudioStateProvider).speakerOff,
      doNotDisturb: isPresenceDoNotDisturb(
        _ref.read(userSettingsStatusProvider)?.status,
      ),
      streamerMutesSounds: _ref.read(streamerModeProvider).shouldDisableSounds,
      allSoundsDisabled: _ref.read(soundPreferencesProvider).allSoundsDisabled,
    ),
  );

  void _onGateInput() {
    if (!_gateOpen()) {
      _stopVoice();
    }
    _look();
  }

  void _onReading({required bool reading}) {
    if (reading) {
      // The message wins; what was cut off is not said again.
      _stopVoice();
    } else {
      _quietUntil = clock.now().add(kRosterAfterSpeechGap);
    }
    _pump();
  }

  /// Says the next announcement if one is due and nothing else is being
  /// said; otherwise sets the one timer for when that may change.
  void _pump() {
    _timer?.cancel();
    _timer = null;
    if (_disposed ||
        _speaking != null ||
        _gaveUp ||
        _ref.read(fluxerTtsServiceProvider).isSpeaking ||
        _ref.read(rosterSampleActiveProvider) ||
        !_gateOpen()) {
      // Whatever ends this state pumps again.
      return;
    }
    final DateTime now = clock.now();
    final DateTime? quietUntil = _quietUntil;
    if (quietUntil == null || !quietUntil.isAfter(now)) {
      _quietUntil = null;
      RosterFlush? flush = takeDue(_state, now);
      while (flush != null) {
        _state = flush.state;
        final String? phrase = _phraseFor(flush, now);
        _syncNames();
        if (phrase != null) {
          unawaited(_say(phrase));
          return;
        }
        flush = takeDue(_state, now);
      }
    }
    final DateTime? due = nextDueAt(_state);
    if (due == null) {
      return;
    }
    final DateTime at = _quietUntil != null && _quietUntil!.isAfter(due)
        ? _quietUntil!
        : due;
    _timer = Timer(at.difference(now), () => _guarded(_pump));
  }

  String? _phraseFor(RosterFlush flush, DateTime now) => rosterPhrase(
    _ref.read(appLocalizationsProvider),
    direction: flush.direction,
    names: <String?>[
      for (final String userId in _limiter.take(flush.userIds, now))
        _names[userId]?.name,
    ],
    hideNames: _ref.read(streamerModeProvider).shouldHidePersonalInformation,
  );

  Future<void> _say(String phrase) async {
    final Object token = Object();
    _speaking = token;
    RosterVoiceOutcome outcome;
    try {
      final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
      outcome = await _voice.say(
        phrase,
        rate: _ref.read(appearancePreferencesProvider).ttsRate,
        volume: _volume(),
        language: rosterSpeechLanguage(
          stringsLanguage: l10n.partySpokenRosterVoiceLanguage,
          appLocale: _ref.read(effectiveAppLocaleProvider),
        ),
      );
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
      outcome = RosterVoiceOutcome.failed;
    }
    if (!identical(_speaking, token)) {
      // Stopped by this controller, which has already moved on.
      return;
    }
    _speaking = null;
    _guarded(() {
      switch (outcome) {
        case RosterVoiceOutcome.finished:
          _voiceFailures = 0;
        case RosterVoiceOutcome.stopped:
          break;
        case RosterVoiceOutcome.unavailable:
        case RosterVoiceOutcome.failed:
          _voiceFailures++;
          if (_gaveUp) {
            talker.warning(
              '[Party][SpokenRoster] The voice failed $_voiceFailures times '
              '(${outcome.name}); quiet until the next call',
            );
            _look();
            return;
          }
      }
      _pump();
    });
  }

  /// Cuts off the announcement this controller is saying, if any. The voice
  /// is shared with the settings sample, which is left alone.
  void _stopVoice() {
    if (_speaking == null) {
      return;
    }
    _speaking = null;
    unawaited(_voice.stop());
  }
}
