import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/background/hidden_budget.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Save CPU, GPU and bandwidth for the game while Party is in the tray or
/// minimised. Device-local; on by default.
const PartyBoolSetting kPartySaveResourcesWhenHidden = PartyBoolSetting(
  'party_save_resources_when_hidden',
  defaultValue: true,
);

/// Whether this device offers the saver: the desktop builds, where a window
/// can sit in the tray or minimised behind a game while a call goes on.
///
/// On a phone Flutter already stops drawing in the background and the
/// switch is not offered, so the budget there is always
/// [HiddenBudget.unrestricted]. Overridden in tests.
final Provider<bool> partyHiddenSaverAvailableProvider = Provider<bool>(
  (Ref ref) => isFluxerDesktopOs,
  name: 'partyHiddenSaverAvailable',
);

/// [kPartySaveResourcesWhenHidden], as the budget reads it.
final Provider<bool> partyHiddenSaverEnabledProvider = Provider<bool>(
  (Ref ref) => ref.watch(partySettingProvider(kPartySaveResourcesWhenHidden)),
  name: 'partyHiddenSaverEnabled',
);

/// Whether the user is in (or joining) voice. Its own provider so the
/// budget rebuilds only on this edge, not on every voice state change.
final Provider<bool> partyHiddenBudgetInVoiceProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    voiceSessionProvider.select((VoiceSessionState state) => state.isInVoice),
  ),
  name: 'partyHiddenBudgetInVoice',
);

/// [HiddenBudget.statsPolling] alone, for the voice connection stats, whose
/// generated file cannot use `select`.
final Provider<bool> partyHiddenStatsPollingProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    partyHiddenBudgetProvider.select(
      (HiddenBudget budget) => budget.statsPolling,
    ),
  ),
  name: 'partyHiddenStatsPolling',
);

final NotifierProvider<PartyHiddenBudgetNotifier, HiddenBudget>
partyHiddenBudgetProvider =
    NotifierProvider<PartyHiddenBudgetNotifier, HiddenBudget>(
      PartyHiddenBudgetNotifier.new,
      name: 'partyHiddenBudget',
    );

/// The [HiddenBudget] for now: [resolveHiddenBudget] over
/// [windowAttentionProvider] (which already holds a drop for
/// [kWindowAttentionPauseHold]), [partyHiddenSaverEnabledProvider] and
/// [partyHiddenBudgetInVoiceProvider].
///
/// Keeps the moment the window was hidden (from `package:clock`) and arms
/// one one-shot timer for the moment the aggressive trim falls due, so
/// nothing polls while hidden. Listeners hear only real changes.
class PartyHiddenBudgetNotifier extends Notifier<HiddenBudget> {
  DateTime? _hiddenSince;
  Timer? _trimDue;

  @override
  HiddenBudget build() {
    ref.onDispose(_cancelTrimDue);
    if (!ref.read(partyHiddenSaverAvailableProvider)) {
      return HiddenBudget.unrestricted;
    }
    // Listened, not watched: a rebuild would lose the hidden-since time.
    ref
      ..listen<WindowAttention>(windowAttentionProvider, (_, _) => _update())
      ..listen<bool>(partyHiddenSaverEnabledProvider, (_, _) => _update())
      ..listen<bool>(partyHiddenBudgetInVoiceProvider, (_, _) => _update());
    return _resolve();
  }

  void _update() {
    if (!ref.mounted) {
      return;
    }
    state = _resolve();
  }

  HiddenBudget _resolve() {
    _cancelTrimDue();
    final WindowAttention attention = ref.read(windowAttentionProvider);
    final DateTime now = clock.now();
    if (attention == WindowAttention.hidden) {
      _hiddenSince ??= now;
    } else {
      _hiddenSince = null;
    }
    final DateTime? since = _hiddenSince;
    final Duration hiddenFor = since == null
        ? Duration.zero
        : now.difference(since);
    final bool saverEnabled = ref.read(partyHiddenSaverEnabledProvider);
    final bool inVoice = ref.read(partyHiddenBudgetInVoiceProvider);
    final HiddenBudget budget = resolveHiddenBudget(
      attention: attention,
      saverEnabled: saverEnabled,
      inVoice: inVoice,
      hiddenFor: hiddenFor,
    );
    if (since != null &&
        saverEnabled &&
        !inVoice &&
        !budget.aggressiveTrimDue) {
      _trimDue = Timer(kHiddenAggressiveTrimAfter - hiddenFor, _update);
    }
    return budget;
  }

  void _cancelTrimDue() {
    _trimDue?.cancel();
    _trimDue = null;
  }
}
