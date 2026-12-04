// Feeds the desktop glance surfaces (tray icon and tooltip, taskbar
// overlay, window title) from the voice, Game mode and streamer state.
//
// The tray reads [desktopVoiceIndicatorProvider] itself. The binding, kept
// alive by the shell bindings, applies the window title and the taskbar
// overlay, so they update with the tray icon turned off too.

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_status_chip/self_transmit_status.dart';

export 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator.dart';

/// What the desktop glance surfaces show now.
@immutable
class DesktopVoiceIndicatorState {
  const DesktopVoiceIndicatorState({
    required this.glyph,
    required this.gameMode,
    required this.tooltip,
    required this.windowTitle,
  });

  /// The voice state; [DesktopVoiceGlyph.none] when not in voice or when
  /// [kDesktopVoiceIndicators] is off.
  final DesktopVoiceGlyph glyph;

  /// Whether Game mode is on.
  final bool gameMode;

  /// The tray icon tooltip.
  final String tooltip;

  /// The main window title.
  final String windowTitle;

  @override
  bool operator ==(Object other) =>
      other is DesktopVoiceIndicatorState &&
      other.glyph == glyph &&
      other.gameMode == gameMode &&
      other.tooltip == tooltip &&
      other.windowTitle == windowTitle;

  @override
  int get hashCode => Object.hash(glyph, gameMode, tooltip, windowTitle);

  @override
  String toString() =>
      'DesktopVoiceIndicatorState($glyph, gameMode: $gameMode, '
      'tooltip: $tooltip, windowTitle: $windowTitle)';
}

/// The name of the voice channel the player is in, or null (not in voice,
/// unnamed, or not loaded).
final Provider<String?> desktopVoiceChannelNameProvider = Provider<String?>((
  Ref ref,
) {
  final String? channelId = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.channelId),
  );
  if (channelId == null || channelId.isEmpty) {
    return null;
  }
  return ref.watch(
    channelByIdProvider(channelId).select((AsyncValue<Channel?> value) {
      final String? name = value.value?.name.trim();
      return name == null || name.isEmpty ? null : name;
    }),
  );
}, name: 'desktopVoiceChannelName');

/// The last voice phase seen and whether the call was lost. A plain holder
/// so the drop can be worked out while the provider builds, without
/// writing another provider's state.
class _VoiceDropMemory {
  VoiceConnectionPhase? phase;
  bool dropped = false;
}

final Provider<_VoiceDropMemory> _voiceDropMemoryProvider =
    Provider<_VoiceDropMemory>(
      (Ref ref) => _VoiceDropMemory(),
      name: 'desktopVoiceDropMemory',
    );

/// Whether an established call was lost and could not be restored: true
/// from the moment the phase goes from connected or reconnecting to failed,
/// until it leaves failed (the player rejoins or dismisses the error). A
/// join that fails before the call was established does not count.
final Provider<bool> desktopVoiceCallDroppedProvider = Provider<bool>((
  Ref ref,
) {
  final VoiceConnectionPhase phase = ref.watch(voiceConnectionPhaseProvider);
  final _VoiceDropMemory memory = ref.watch(_voiceDropMemoryProvider);
  final VoiceConnectionPhase? previous = memory.phase;
  memory.phase = phase;
  if (phase != VoiceConnectionPhase.failed) {
    memory.dropped = false;
  } else if (previous == VoiceConnectionPhase.connected ||
      (previous?.isRestoring ?? false)) {
    memory.dropped = true;
  }
  return memory.dropped;
}, name: 'desktopVoiceCallDropped');

/// The desktop glance state. Rebuilds only on a change it shows.
///
/// With [kDesktopVoiceIndicators] off, nothing voice related is shown and
/// the window title stays the product name (capture apps match windows by
/// title); Game mode stays in the tray tooltip and menu, which are not
/// captured.
final Provider<DesktopVoiceIndicatorState>
desktopVoiceIndicatorProvider = Provider<DesktopVoiceIndicatorState>((Ref ref) {
  final FluxerLocalizations l10n = ref.watch(appLocalizationsProvider);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  final bool gameMode = ref.watch(
    gameModeStateProvider.select((GameModeState s) => s.active),
  );
  // Watched outside the setting so it sees every phase change.
  final bool dropped = ref.watch(desktopVoiceCallDroppedProvider);
  final bool enabled = ref.watch(partySettingProvider(kDesktopVoiceIndicators));
  DesktopVoiceGlyph glyph = DesktopVoiceGlyph.none;
  String? channelName;
  if (enabled) {
    final VoiceConnectionPhase phase = ref.watch(voiceConnectionPhaseProvider);
    // What the chip and the mute buttons show, not only the player's own
    // choice: a server mute or deafen, and a microphone that was blocked or
    // could not be published, also mean nobody hears them.
    final (bool audioMuted, bool deafened) = ref.watch(
      selfAudioStateProvider.select(
        (SelfAudioState s) => (s.micOff || s.micBlocked, s.speakerOff),
      ),
    );
    final bool muted =
        audioMuted ||
        ref.watch(voiceSessionProvider.select(voiceSessionMicFailed));
    glyph = resolveDesktopVoiceGlyph(
      inVoice: phase == VoiceConnectionPhase.connected,
      reconnecting: phase.isRestoring,
      muted: muted,
      deafened: deafened,
      dropped: dropped,
    );
    final bool hideChannel = ref.watch(
      streamerModeProvider.select(
        (StreamerModeState s) => s.shouldHidePersonalInformation,
      ),
    );
    if (glyph != DesktopVoiceGlyph.none && !hideChannel) {
      channelName = ref.watch(desktopVoiceChannelNameProvider);
    }
  }
  return DesktopVoiceIndicatorState(
    glyph: glyph,
    gameMode: gameMode,
    tooltip: desktopVoiceTrayTooltip(
      l10n: l10n,
      productName: productName,
      glyph: glyph,
      gameMode: gameMode,
      channelName: channelName,
    ),
    windowTitle: enabled
        ? desktopVoiceWindowTitle(
            l10n: l10n,
            productName: productName,
            glyph: glyph,
            gameMode: gameMode,
          )
        : productName,
  );
}, name: 'desktopVoiceIndicator');

/// Where the binding applies the state. Replaced in tests.
abstract interface class DesktopVoiceIndicatorSink {
  /// Sets the main window title.
  void setWindowTitle(String title);

  /// Sets the taskbar button's voice overlay ([kind] as
  /// [desktopVoiceOverlayWireKind]; 0 shows the unread badge again).
  Future<void> setTaskbarVoiceOverlay({
    required int kind,
    required String? description,
  });
}

const MethodChannel _kDesktopBadgeChannel = MethodChannel(
  'fluxer_app/desktop_badge',
);

class _PlatformDesktopVoiceIndicatorSink implements DesktopVoiceIndicatorSink {
  const _PlatformDesktopVoiceIndicatorSink();

  @override
  void setWindowTitle(String title) {
    if (isFluxerDesktopOs) {
      setDesktopMainWindowTitle(title);
    }
  }

  @override
  Future<void> setTaskbarVoiceOverlay({
    required int kind,
    required String? description,
  }) async {
    if (!Platform.isWindows) {
      return;
    }
    try {
      await _kDesktopBadgeChannel.invokeMethod<void>(
        'setVoiceOverlay',
        <String, Object?>{'kind': kind, 'description': description},
      );
    } on MissingPluginException {
      // A runner without the voice overlay: the unread badge stays as is.
      return;
    } on PlatformException catch (error) {
      talker.warning('[Party] Taskbar voice overlay failed: $error');
    }
  }
}

/// The sink the binding writes to.
final Provider<DesktopVoiceIndicatorSink> desktopVoiceIndicatorSinkProvider =
    Provider<DesktopVoiceIndicatorSink>(
      (Ref ref) => const _PlatformDesktopVoiceIndicatorSink(),
      name: 'desktopVoiceIndicatorSink',
    );

/// Holds the window title the binding last applied. A plain holder, not
/// provider state: the binding writes it from a listener, and nothing
/// rebuilds when it changes.
class DesktopVoiceWindowTitle {
  /// The title last applied, or null before the binding ran.
  String? current;
}

/// The window title the binding last applied. The app reads it (without
/// watching) when it sets the title itself, so a rebuild of the app does
/// not drop the voice state from the title.
final Provider<DesktopVoiceWindowTitle> desktopVoiceWindowTitleProvider =
    Provider<DesktopVoiceWindowTitle>(
      (Ref ref) => DesktopVoiceWindowTitle(),
      name: 'desktopVoiceWindowTitle',
    );

/// Applies the window title and the taskbar voice overlay whenever they
/// change. Registered in the shell bindings.
final Provider<void> desktopVoiceIndicatorBindingProvider = Provider<void>((
  Ref ref,
) {
  final DesktopVoiceIndicatorSink sink = ref.watch(
    desktopVoiceIndicatorSinkProvider,
  );
  (int, String?)? sentOverlay;
  ref.listen<DesktopVoiceIndicatorState>(desktopVoiceIndicatorProvider, (
    DesktopVoiceIndicatorState? previous,
    DesktopVoiceIndicatorState next,
  ) {
    try {
      if (previous?.windowTitle != next.windowTitle) {
        ref.read(desktopVoiceWindowTitleProvider).current = next.windowTitle;
        sink.setWindowTitle(next.windowTitle);
      }
      final int kind = desktopVoiceOverlayWireKind(next.glyph);
      final (int, String?) overlay = (
        kind,
        kind == 0
            ? null
            : desktopVoiceStateLabel(
                ref.read(appLocalizationsProvider),
                next.glyph,
              ),
      );
      if (overlay != sentOverlay) {
        sentOverlay = overlay;
        unawaited(
          sink.setTaskbarVoiceOverlay(
            kind: overlay.$1,
            description: overlay.$2,
          ),
        );
      }
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Party] Desktop voice indicator failed',
        error,
        stackTrace,
      );
    }
  }, fireImmediately: true);
}, name: 'desktopVoiceIndicatorBinding');
