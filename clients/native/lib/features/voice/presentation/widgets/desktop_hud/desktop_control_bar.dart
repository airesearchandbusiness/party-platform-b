import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/ui/voice/voice_channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/active_share_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_device_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_more_options_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stream_settings_menu.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/self_screen_sharing_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/features/voice/utils/voice_diagnostics_report.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/keybinds/shortcut_hint.dart';
import 'package:fluxer_app/party/team_picker/team_picker_entry_points.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceDesktopControlBar extends ConsumerWidget {
  const VoiceDesktopControlBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (bool isInVoice, bool isConnected) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (s.isInVoice, s.isConnected),
      ),
    );
    if (!isInVoice) {
      return const SizedBox.shrink();
    }
    final VoiceState? selfState = ref.watch(activeSelfVoiceStateProvider);
    final SelfAudioState selfAudio = ref.watch(selfAudioStateProvider);
    final bool isMuted = selfAudio.muted;
    final bool isDeafened = selfAudio.deafened;
    final bool isVideoOn = selfState?.selfVideo ?? false;
    final bool isScreenSharing = ref.watch(selfScreenSharingProvider);
    final bool canScreenShare = ref
        .watch(screenShareCapabilityProvider)
        .maybeWhen(data: (bool value) => value, orElse: () => false);
    final VoiceSession session = ref.read(voiceSessionProvider.notifier);

    void openSettings() =>
        unawaited(openVoiceHudAudioVideoSettings(context, ref));

    void toggleScreenShare() => unawaited(startOrStopScreenShare(context, ref));

    void openMenu(BuildContext anchor, VoiceHudMenuBuilder builder) =>
        unawaited(showVoiceHudMenu(anchor, ref, builder: builder));

    void openDeviceMenu(BuildContext anchor, VoiceHudDeviceKind kind) {
      unawaited(ref.read(voiceMediaDevicesProvider.notifier).refresh());
      openMenu(
        anchor,
        (VoidCallback close) => VoiceHudDeviceMenu(
          kind: kind,
          onClose: close,
          onOpenSettings: openSettings,
        ),
      );
    }

    void openInputMenu(BuildContext anchor) =>
        openDeviceMenu(anchor, VoiceHudDeviceKind.input);
    void openOutputMenu(BuildContext anchor) =>
        openDeviceMenu(anchor, VoiceHudDeviceKind.output);
    void openCameraMenu(BuildContext anchor) =>
        openDeviceMenu(anchor, VoiceHudDeviceKind.camera);

    void openScreenShareMenu(BuildContext anchor) => openMenu(
      anchor,
      (VoidCallback close) => isScreenSharing
          ? VoiceActiveShareMenu(
              onClose: close,
              onStop: () => unawaited(stopScreenShare(context, ref)),
              onChangeSource: () =>
                  unawaited(changeScreenShareSource(context, ref)),
              onOpenSettings: openSettings,
            )
          : VoiceStreamSettingsMenu(
              onClose: close,
              onOpenSettings: openSettings,
            ),
    );

    void openMoreOptionsMenu(BuildContext anchor) => openMenu(
      anchor,
      // Party: "Teams and random picks" above the unchanged menu.
      (VoidCallback close) => PartyTeamPickerMenu(
        onClose: close,
        onOpen: () => partyOpenTeamPicker(context, ref),
        child: VoiceHudMoreOptionsMenu(
          onClose: close,
          onSwitchToStandard: () =>
              unawaited(confirmSwitchToStandardVoiceCall(context, ref)),
          onCopyDiagnostics: () => unawaited(copyVoiceDiagnostics(context)),
          onOpenSettings: openSettings,
        ),
      ),
    );

    final Widget bar = DecoratedBox(
      decoration: BoxDecoration(
        color: kVoiceHudSurface,
        borderRadius: BorderRadius.circular(kVoiceHudBarRadius),
        border: Border.all(color: kVoiceHudBarBorder),
        boxShadow: kVoiceHudBarShadow,
      ),
      child: Padding(
        padding: const EdgeInsets.all(kVoiceHudBarPadding),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: kVoiceHudButtonGap,
          children: <Widget>[
            // Party: tooltips also name the button's key; semanticLabel
            // keeps the plain name for screen readers.
            // Party: icon and tone also show a mute by a moderator or the
            // server; the tooltip says why.
            VoiceHudControlButton(
              icon: selfAudio.micOff
                  ? PhosphorIconsFill.microphoneSlash
                  : PhosphorIconsFill.microphone,
              tone: selfAudio.micOff
                  ? VoiceHudTone.danger
                  : VoiceHudTone.neutral,
              tooltip: partyTooltipWithKeys(
                context,
                ref,
                KeybindAction.voiceToggleMute,
                selfAudioTooltip(
                  l10n,
                  isMuted ? l10n.voiceControlUnmute : l10n.voiceControlMute,
                  selfAudio,
                ),
              ),
              semanticLabel: selfAudioTooltip(
                l10n,
                l10n.voiceControlMute,
                selfAudio,
              ),
              toggled: isMuted,
              onPressed: (_) => unawaited(session.toggleSelfMute()),
              onSecondaryPressed: openInputMenu,
              settingsTooltip: l10n.voiceControlInputSettings,
              onSettingsPressed: openInputMenu,
            ),
            VoiceHudControlButton(
              icon: selfAudio.speakerOff
                  ? PhosphorIconsFill.speakerSlash
                  : PhosphorIconsFill.speakerHigh,
              tone: selfAudio.speakerOff
                  ? VoiceHudTone.danger
                  : VoiceHudTone.neutral,
              tooltip: partyTooltipWithKeys(
                context,
                ref,
                KeybindAction.voiceToggleDeafen,
                selfAudioTooltip(
                  l10n,
                  isDeafened
                      ? l10n.voiceControlUndeafen
                      : l10n.voiceControlDeafen,
                  selfAudio,
                  deafen: true,
                ),
              ),
              semanticLabel: selfAudioTooltip(
                l10n,
                l10n.voiceControlDeafen,
                selfAudio,
                deafen: true,
              ),
              toggled: isDeafened,
              onPressed: (_) => unawaited(session.toggleSelfDeafen()),
              onSecondaryPressed: openOutputMenu,
              settingsTooltip: l10n.voiceControlOutputSettings,
              onSettingsPressed: openOutputMenu,
            ),
            VoiceHudControlButton(
              icon: isVideoOn
                  ? PhosphorIconsFill.camera
                  : PhosphorIconsFill.cameraSlash,
              tone: isVideoOn ? VoiceHudTone.success : VoiceHudTone.neutral,
              tooltip: partyTooltipWithKeys(
                context,
                ref,
                KeybindAction.voiceToggleVideo,
                l10n.voiceControlVideo,
              ),
              semanticLabel: l10n.voiceControlVideo,
              toggled: isVideoOn,
              onPressed: isConnected
                  ? (_) => unawaited(session.toggleSelfVideo())
                  : null,
              onSecondaryPressed: isConnected ? openCameraMenu : null,
              settingsTooltip: l10n.voiceControlCameraSettings,
              onSettingsPressed: openCameraMenu,
            ),
            if (canScreenShare)
              VoiceHudControlButton(
                icon: PhosphorIconsFill.monitorPlay,
                tone: isScreenSharing
                    ? VoiceHudTone.success
                    : VoiceHudTone.neutral,
                tooltip: partyTooltipWithKeys(
                  context,
                  ref,
                  KeybindAction.voiceToggleScreenShare,
                  isScreenSharing
                      ? l10n.voiceScreenShareEndTooltip
                      : l10n.voiceControlStartScreenShare,
                ),
                semanticLabel: l10n.voiceControlScreenShare,
                toggled: isScreenSharing,
                onPressed: isConnected ? (_) => toggleScreenShare() : null,
                onSecondaryPressed: isConnected ? openScreenShareMenu : null,
                settingsTooltip: l10n.voiceControlScreenShareSettings,
                onSettingsPressed: isConnected ? openScreenShareMenu : null,
              ),
            VoiceHudControlButton(
              icon: PhosphorIconsBold.dotsThree,
              tone: VoiceHudTone.neutral,
              tooltip: l10n.voiceControlMoreOptions,
              onPressed: openMoreOptionsMenu,
            ),
            const VoiceHudSeparator(),
            VoiceHudControlButton(
              icon: PhosphorIconsFill.phoneX,
              tone: VoiceHudTone.disconnect,
              tooltip: partyTooltipWithKeys(
                context,
                ref,
                KeybindAction.voiceDisconnect,
                l10n.voiceControlDisconnect,
              ),
              semanticLabel: l10n.voiceControlDisconnect,
              onPressed: (_) =>
                  unawaited(endPhoneVoiceCall(context: context, ref: ref)),
            ),
          ],
        ),
      ),
    );
    // Party: what the player's own microphone is doing, on a row above the
    // bar, so the bar keeps its width and is not scaled down further.
    return VoiceHudSelfStatusChipSlot(bar: bar);
  }
}
