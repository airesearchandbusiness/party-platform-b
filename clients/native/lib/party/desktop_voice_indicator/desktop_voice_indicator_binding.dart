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

/// The desktop glance state. Rebuilds only on a change it shows.
final Provider<DesktopVoiceIndicatorState> desktopVoiceIndicatorProvider =
    Provider<DesktopVoiceIndicatorState>((Ref ref) {
      final FluxerLocalizations l10n = ref.watch(appLocalizationsProvider);
      final String productName = ref.watch(
        instanceRuntimeConfigProvider.select((config) => config.productName),
      );
      final bool gameMode = ref.watch(
        gameModeStateProvider.select((GameModeState s) => s.active),
      );
      DesktopVoiceGlyph glyph = DesktopVoiceGlyph.none;
      String? channelName;
      if (ref.watch(partySettingProvider(kDesktopVoiceIndicators))) {
        final VoiceConnectionPhase phase = ref.watch(
          voiceConnectionPhaseProvider,
        );
        final (bool muted, bool deafened) = ref.watch(
          selfAudioStateProvider.select(
            (SelfAudioState s) => (s.muted, s.deafened),
          ),
        );
        glyph = resolveDesktopVoiceGlyph(
          inVoice: phase == VoiceConnectionPhase.connected,
          reconnecting: phase.isRestoring,
          muted: muted,
          deafened: deafened,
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
        windowTitle: desktopVoiceWindowTitle(
          l10n: l10n,
          productName: productName,
          glyph: glyph,
          gameMode: gameMode,
        ),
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
