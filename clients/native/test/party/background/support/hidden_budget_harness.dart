import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';

/// Stands in for [windowAttentionProvider], already past its pause hold.
class FakeWindowAttention extends WindowAttentionNotifier {
  FakeWindowAttention(this._initial);

  final WindowAttention _initial;

  @override
  WindowAttention build() => _initial;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set(WindowAttention attention) => state = attention;
}

/// A bool the test flips, standing in for a provider the budget reads.
class FakeFlag extends Notifier<bool> {
  FakeFlag(this._initial);

  final bool _initial;

  @override
  bool build() => _initial;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set({required bool value}) => state = value;
}

/// Overrides for the budget's inputs; read the fakes back from the fields.
class HiddenBudgetInputs {
  HiddenBudgetInputs({
    WindowAttention attention = WindowAttention.focused,
    bool saver = true,
    bool inVoice = false,
    this.available = true,
  }) : attention = FakeWindowAttention(attention),
       _saver = FakeFlag(saver),
       _inVoice = FakeFlag(inVoice);

  final FakeWindowAttention attention;
  final FakeFlag _saver;
  final FakeFlag _inVoice;
  final bool available;

  late final NotifierProvider<FakeFlag, bool> _saverProvider =
      NotifierProvider<FakeFlag, bool>(() => _saver);
  late final NotifierProvider<FakeFlag, bool> _inVoiceProvider =
      NotifierProvider<FakeFlag, bool>(() => _inVoice);

  List<Override> get overrides => <Override>[
    windowAttentionProvider.overrideWith(() => attention),
    partyHiddenSaverAvailableProvider.overrideWithValue(available),
    partyHiddenSaverEnabledProvider.overrideWith(
      (Ref ref) => ref.watch(_saverProvider),
    ),
    partyHiddenBudgetInVoiceProvider.overrideWith(
      (Ref ref) => ref.watch(_inVoiceProvider),
    ),
  ];

  void hide() => attention.set(WindowAttention.hidden);
  void focus() => attention.set(WindowAttention.focused);
  void showUnfocused() => attention.set(WindowAttention.visibleUnfocused);
  void saver({required bool on}) => _saver.set(value: on);
  void voice({required bool inVoice}) => _inVoice.set(value: inVoice);
}
