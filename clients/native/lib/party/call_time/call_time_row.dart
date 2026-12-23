import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/call_time/call_clock.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/call_time/call_time_format.dart';
import 'package:fluxer_app/party/call_time/call_time_settings.dart';
import 'package:fluxer_app/party/call_time/call_time_ticker.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// [child], the player's microphone status, with the time in the call at the
/// other end of the row. The label moves under [child] where the two do not
/// fit side by side, so [child] is never narrowed. Exactly [child] while the
/// setting is off or no call is running.
class PartyCallTimeRow extends ConsumerWidget {
  const PartyCallTimeRow({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool shown =
        ref.watch(partySettingProvider(kCallTimeShown)) &&
        ref.watch(
          partyCallClockProvider.select((CallClock? clock) => clock != null),
        );
    if (!shown) {
      return child;
    }
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: context.layout.s2,
        runSpacing: 2,
        children: <Widget>[child, const _CallTimeLabel()],
      ),
    );
  }
}

/// Minutes only, on purpose: seconds would redraw sixty times as often and
/// pull the eye.
class _CallTimeLabel extends StatelessWidget {
  const _CallTimeLabel();

  @override
  Widget build(BuildContext context) {
    return PartyCallTimeTicker(
      step: const Duration(minutes: 1),
      builder: (BuildContext context, Duration? elapsed) {
        if (elapsed == null) {
          return const SizedBox.shrink();
        }
        final FluxerLocalizations l10n = FluxerLocalizations.of(context);
        return Semantics(
          container: true,
          label: l10n.partyCallTimeSemantics(callTimeWords(l10n, elapsed)),
          child: ExcludeSemantics(
            child: Text(
              callTimeShort(l10n, elapsed),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.timestamp.copyWith(
                color: context.colors.textSecondary,
                fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
              ),
            ),
          ),
        );
      },
    );
  }
}
