import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/ui/warning_alert/fluxer_warning_alert.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

/// Reads a provider; `ref.read` of a `Ref`, a `WidgetRef` or a
/// `ProviderContainer` all fit.
typedef PartyProviderRead = T Function<T>(ProviderListenable<T> provider);

/// The voice-activity/push-to-talk toggle shortcut.
///
/// Switches the stored mode as before. When the result is push-to-talk with
/// no key, the microphone stays closed, and a warning toast says so with a
/// "Bind a key" action ([onBindKey]), so the switch is never silent.
Future<void> toggleTransmitModeWithNoKeyNotice({
  required PartyProviderRead read,
  required VoidCallback onBindKey,
}) async {
  await read(keybindPreferencesProvider.notifier).toggleTransmitMode();
  if (read(voiceTransmitModeProvider) != TransmitMode.pushToTalkNoKey) {
    return;
  }
  final FluxerLocalizations l10n = read(appLocalizationsProvider);
  read(toastProvider.notifier).show(
    FluxerToast(
      message: l10n.partyPttNoKeyToast,
      variant: FluxerToastVariant.warning,
      action: FluxerToastAction(
        label: l10n.partyPttBindKeyAction,
        onPressed: onBindKey,
      ),
    ),
  );
}

/// The warning row under the push-to-talk settings: shown (icon and text)
/// while push-to-talk is on with no key, so the player knows why nobody
/// hears them; empty otherwise.
class PartyPttNoKeyWarning extends ConsumerWidget {
  const PartyPttNoKeyWarning({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(voiceTransmitModeProvider) != TransmitMode.pushToTalkNoKey) {
      return const SizedBox.shrink();
    }
    return FluxerWarningAlert(
      message: FluxerLocalizations.of(context).partyPttNoKeyWarning,
    );
  }
}
