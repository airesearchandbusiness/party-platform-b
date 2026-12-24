import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/screen_share_settings_view.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/video_quality_labels.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_quality_submenu.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_settings_view_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/share_presets/share_mode_description.dart';

/// The share choices in the menu of a running share.
class PartySharePresetSubmenu extends StatelessWidget {
  const PartySharePresetSubmenu({super.key});

  @override
  Widget build(BuildContext context) {
    return VoiceStreamQualitySubmenu(
      label: FluxerLocalizations.of(
        context,
      ).audioAndVideoStreamingModeSectionTitle,
      builder: (BuildContext _) => const _SharePresetItems(),
    );
  }
}

class _SharePresetItems extends ConsumerWidget {
  const _SharePresetItems();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ScreenShareSettingsView view = ref.watch(
      screenShareSettingsViewProvider,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final StreamingMode mode in StreamingMode.values)
          FluxerMenuRadioItem(
            label: streamingModeLabel(l10n, mode),
            hint: partyShareModeDescription(l10n, view, mode),
            isSelected: mode == view.mode,
            onPressed: () => unawaited(
              ref.read(voiceSettingsProvider.notifier).setStreamingMode(mode),
            ),
          ),
      ],
    );
  }
}
