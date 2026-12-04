import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/app_memory_trim.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/background/hidden_budget.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';

/// Runs a memory trim; [trimFluxerAppMemory] outside tests.
typedef PartyMemoryTrim =
    void Function(WidgetRef ref, {required bool aggressive});

/// Stops every ticker in [child] while [HiddenBudget.tickersEnabled] is
/// false, and runs the aggressive memory trim once each time
/// [HiddenBudget.aggressiveTrimDue] turns true.
///
/// Mounted once around the app's root content. A disabled [TickerMode]
/// mutes every animation controller below it, so no animation schedules a
/// frame while Party is in the tray; animated images hold their frame and
/// stop decoding. Tickers resume in the same frame the window comes back,
/// from where they stopped. The rest of the tree is not rebuilt: only this
/// widget listens to the budget, and it rebuilds only on the ticker edge.
class PartyHiddenTickerMode extends ConsumerStatefulWidget {
  const PartyHiddenTickerMode({
    required this.child,
    @visibleForTesting this.trim = trimFluxerAppMemory,
    super.key,
  });

  final Widget child;

  final PartyMemoryTrim trim;

  @override
  ConsumerState<PartyHiddenTickerMode> createState() =>
      _PartyHiddenTickerModeState();
}

class _PartyHiddenTickerModeState extends ConsumerState<PartyHiddenTickerMode> {
  @override
  void initState() {
    super.initState();
    ref.listenManual<bool>(
      partyHiddenBudgetProvider.select(
        (HiddenBudget budget) => budget.aggressiveTrimDue,
      ),
      (bool? previous, bool due) {
        if (due && previous != true && mounted) {
          widget.trim(ref, aggressive: true);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return TickerMode(
      enabled: ref.watch(
        partyHiddenBudgetProvider.select(
          (HiddenBudget budget) => budget.tickersEnabled,
        ),
      ),
      child: widget.child,
    );
  }
}
