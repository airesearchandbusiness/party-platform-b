import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_dart/export.dart';

/// User settings with [status] and, optionally, when it resets.
UserSettingsResponse quietTestSettings({
  required String status,
  DateTime? resetsAt,
}) => UserSettingsResponse.fromJson(<String, Object?>{
  'theme': 'dark',
  'locale': 'en-US',
  'render_embeds': true,
  'profile_privacy': 0,
  'privacy_setup_version': 0,
  'restricted_guilds': <String>[],
  'bot_restricted_guilds': <String>[],
  'default_guilds_restricted': false,
  'bot_default_guilds_restricted': false,
  'inline_attachment_media': true,
  'inline_embed_media': true,
  'gif_auto_play': true,
  'render_reactions': true,
  'animate_emoji': true,
  'animate_stickers': 0,
  'render_spoilers': 0,
  'message_display_compact': false,
  'friend_source_flags': 0,
  'incoming_call_flags': 0,
  'group_dm_add_permission_flags': 0,
  'guild_folders': <Map<String, Object?>>[],
  'afk_timeout': 600,
  'time_format': 0,
  'developer_mode': false,
  'trusted_domains': <String>[],
  'default_hide_muted_channels': false,
  'sensitive_content_friend_dm_filter': 0,
  'sensitive_content_non_friend_dm_filter': 0,
  'sensitive_content_guild_filter': 0,
  'suppress_unprivileged_self_mentions': false,
  'suppress_unprivileged_self_mentions_bypass_user_ids': <String>[],
  'staff_dm_access_user_ids': <String>[],
  'default_share_voice_activity': false,
  'status': status,
  'status_resets_at': resetsAt?.toUtc().toIso8601String(),
});

/// Streamer mode fixed at [initial], with no capture-app polling.
class FixedStreamerMode extends StreamerMode {
  FixedStreamerMode([
    this.initial = const StreamerModeState(autoEnable: false),
  ]);

  final StreamerModeState initial;

  @override
  StreamerModeState build() => initial;
}
