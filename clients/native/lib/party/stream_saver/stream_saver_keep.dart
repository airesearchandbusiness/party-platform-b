import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';

/// The user ids whose streams keep playing under a game, chosen from the
/// stream's menu.
///
/// Lasts for this call: leaving voice, signing out and switching accounts
/// clear it. Keyed by the streamer, so a stream they restart in the same
/// call stays kept. In memory only; never stored, logged or sent.
final NotifierProvider<PartyKeepStreamNotifier, Set<String>>
partyKeepStreamProvider =
    NotifierProvider<PartyKeepStreamNotifier, Set<String>>(
      PartyKeepStreamNotifier.new,
      name: 'partyKeepStream',
    );

class PartyKeepStreamNotifier extends Notifier<Set<String>> {
  static final Set<String> _none = Set<String>.unmodifiable(const <String>{});

  @override
  Set<String> build() {
    // Watched only for the rebuild, which clears the choice.
    ref
      ..watch(currentUserIdProvider)
      ..watch(partyHiddenBudgetInVoiceProvider);
    return _none;
  }

  /// Keeps, or stops keeping, the stream of [userId]. An empty id is
  /// ignored.
  void set(String userId, {required bool keep}) {
    if (userId.isEmpty || state.contains(userId) == keep) {
      return;
    }
    state = Set<String>.unmodifiable(<String>{
      for (final String id in state)
        if (id != userId) id,
      if (keep) userId,
    });
  }
}
