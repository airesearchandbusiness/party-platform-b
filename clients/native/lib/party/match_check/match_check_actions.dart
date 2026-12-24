import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_result.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_settings.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/match_check/match_check_inputs.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayConnection, GatewayState;
import 'package:url_launcher/url_launcher.dart';

/// How a row's button ended.
enum MatchCheckActionResult {
  /// Done, or there was nothing left to do.
  done,

  /// It did not work; the row says so.
  failed,

  /// Only the system's own settings can do this now.
  needsSystemSettings,
}

/// Asks the system for a permission.
typedef MatchCheckPermissionRequest =
    Future<SystemPermissionOutcome> Function(SystemPermissionKind kind);

/// Opens the system's settings page for a permission.
typedef MatchCheckOpenSystemSettings =
    Future<void> Function(SystemPermissionKind kind);

/// Opens a link outside the app.
typedef MatchCheckLaunch = Future<bool> Function(Uri uri);

/// Windows' own page for notifications.
final Uri kWindowsNotificationSettings = Uri.parse('ms-settings:notifications');

/// What the buttons of the check do; tests replace it with one that only
/// records.
final Provider<MatchCheckActions> matchCheckActionsProvider =
    Provider<MatchCheckActions>(
      MatchCheckActions.new,
      name: 'matchCheckActions',
    );

/// The fixes the check can do without leaving it. Every one of them uses
/// what the app already has for the same job. Buttons that open a settings
/// page are not here; see `match_check_navigation.dart`.
class MatchCheckActions {
  MatchCheckActions(
    this._ref, {
    this._requestPermission = requestSystemPermission,
    this._openSystemSettings = openSystemPermissionSettings,
    this._launch = launchUrl,
  });

  final Ref _ref;
  final MatchCheckPermissionRequest _requestPermission;
  final MatchCheckOpenSystemSettings _openSystemSettings;
  final MatchCheckLaunch _launch;

  Future<MatchCheckActionResult> run(MatchCheckAction action) async {
    switch (action) {
      case MatchCheckAction.requestMicPermission:
        return await _requestMicPermission();
      case MatchCheckAction.openMicSystemSettings:
        await _openSystemSettings(SystemPermissionKind.microphone);
        return MatchCheckActionResult.done;
      case MatchCheckAction.unmute:
        return await _unmute();
      case MatchCheckAction.undeafen:
        return await _undeafen();
      case MatchCheckAction.retryConnection:
        return await _retryConnection();
      case MatchCheckAction.resumeGameMode:
        _ref.read(gameModeControllerProvider).turnOn();
        return MatchCheckActionResult.done;
      case MatchCheckAction.enableNotifications:
        return await _enableNotifications();
      case MatchCheckAction.openNotificationSystemSettings:
        return await _openNotificationSettings();
      case MatchCheckAction.playTestSound ||
          MatchCheckAction.openAudioSettings ||
          MatchCheckAction.openVoiceProcessing ||
          MatchCheckAction.openInputMode ||
          MatchCheckAction.openShortcuts ||
          MatchCheckAction.openVoiceKeys ||
          MatchCheckAction.openGameMode ||
          MatchCheckAction.openStreamerMode:
        return MatchCheckActionResult.done;
    }
  }

  Future<MatchCheckActionResult> _requestMicPermission() async =>
      switch (await _requestPermission(SystemPermissionKind.microphone)) {
        // A "no" is the player's answer, not a failure.
        SystemPermissionOutcome.granted ||
        SystemPermissionOutcome.denied => MatchCheckActionResult.done,
        SystemPermissionOutcome.requiresSettings =>
          MatchCheckActionResult.needsSystemSettings,
      };

  bool _isServerControlled(SelfAudioState self) =>
      self.serverMuted || self.serverDeafened;

  // Both are toggles, so the state is read again at the press: the player
  // may have used the keyboard since the row was drawn, and a second toggle
  // would mute them.
  Future<MatchCheckActionResult> _unmute() async {
    final SelfAudioState self = _ref.read(selfAudioStateProvider);
    if (self.muted && !self.deafened && !_isServerControlled(self)) {
      await _ref.read(voiceSessionProvider.notifier).toggleSelfMute();
    }
    return MatchCheckActionResult.done;
  }

  Future<MatchCheckActionResult> _undeafen() async {
    final SelfAudioState self = _ref.read(selfAudioStateProvider);
    if (self.deafened && !_isServerControlled(self)) {
      await _ref.read(voiceSessionProvider.notifier).toggleSelfDeafen();
    }
    return MatchCheckActionResult.done;
  }

  Future<MatchCheckActionResult> _retryConnection() async {
    if (!_ref.read(gatewayHasAuthTokenProvider)) {
      return MatchCheckActionResult.done;
    }
    final GatewayConnection connection = _ref.read(gatewayConnectionProvider);
    if (connection.state == GatewayState.reconnecting) {
      await connection.reconnectNow();
    }
    return MatchCheckActionResult.done;
  }

  Future<MatchCheckActionResult> _enableNotifications() async =>
      switch (await _ref
          .read(notificationPreferencesProvider.notifier)
          .setNotificationsEnabled(value: true)) {
        NotificationEnableResult.success => MatchCheckActionResult.done,
        NotificationEnableResult.permissionDenied =>
          MatchCheckActionResult.failed,
        NotificationEnableResult.requiresSystemSettings =>
          MatchCheckActionResult.needsSystemSettings,
      };

  Future<MatchCheckActionResult> _openNotificationSettings() async {
    switch (_ref.read(matchCheckPlatformProvider)) {
      case TargetPlatform.windows:
        try {
          return await _launch(kWindowsNotificationSettings)
              ? MatchCheckActionResult.done
              : MatchCheckActionResult.failed;
        } on Object catch (error, stackTrace) {
          talker.warning(
            '[MatchCheck] Opening Windows settings failed',
            error,
            stackTrace,
          );
          return MatchCheckActionResult.failed;
        }
      // No settings page that every desktop has.
      case TargetPlatform.linux || TargetPlatform.fuchsia:
        return MatchCheckActionResult.done;
      case TargetPlatform.android || TargetPlatform.iOS || TargetPlatform.macOS:
        await _openSystemSettings(SystemPermissionKind.notifications);
        return MatchCheckActionResult.done;
    }
  }
}
