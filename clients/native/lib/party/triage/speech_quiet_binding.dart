import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/profile/domain/presence_notification_policy.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_dart/export.dart';

/// Shell binding: messages waiting to be read aloud do not outlive what
/// allowed them.
///
/// The triage decides when a message arrives; this covers the ones already
/// queued. Do Not Disturb and streamer mode's muted sounds stop speech at once
/// (an account switch does too, in fluxerTtsBinding). Leaving voice and changing the narration mode let the
/// message being read finish and drop the rest.
final Provider<void> partySpeechQuietBindingProvider = Provider<void>((
  Ref ref,
) {
  FluxerTtsService speech() => ref.read(fluxerTtsServiceProvider.notifier);
  try {
    ref
      ..listen<bool>(
        userSettingsStatusProvider.select(
          (UserSettingsResponse? s) => isPresenceDoNotDisturb(s?.status),
        ),
        (_, bool dnd) {
          if (dnd) {
            unawaited(speech().stop());
          }
        },
      )
      ..listen<bool>(
        streamerModeProvider.select(
          (StreamerModeState s) => s.shouldDisableSounds,
        ),
        (_, bool quiet) {
          if (quiet) {
            unawaited(speech().stop());
          }
        },
      )
      ..listen<bool>(
        voiceSessionProvider.select(
          (VoiceSessionState s) => s.isInVoice || s.isReconnecting,
        ),
        (_, bool inVoice) {
          if (!inVoice) {
            speech().clearWaiting();
          }
        },
      )
      ..listen<TtsNotificationMode>(
        notificationPreferencesProvider.select(
          (NotificationPreferencesState s) => s.ttsNotificationMode,
        ),
        (_, _) => speech().clearWaiting(),
      );
  } on Object catch (error, stackTrace) {
    // Optional: a bug here must not break the shell.
    talker.warning('[Party] Speech quieting failed', error, stackTrace);
  }
}, name: 'partySpeechQuietBindingProvider');
