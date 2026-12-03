import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';

/// The "Pause GIFs and animated images when Party is not focused" row of the Accessibility
/// animation group.
class PauseAnimationsWhenUnfocusedSwitch extends ConsumerWidget {
  const PauseAnimationsWhenUnfocusedSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    return FluxerSettingsSwitchItem.grouped(
      label: l10n.partyPauseAnimationsWhenUnfocusedLabel(productName),
      description: l10n.partyPauseAnimationsWhenUnfocusedDescription(
        productName,
      ),
      value: ref.watch(pauseAnimationsWhenUnfocusedProvider),
      onChanged: (bool value) => ref
          .read(pauseAnimationsWhenUnfocusedProvider.notifier)
          .set(enabled: value),
    );
  }
}
