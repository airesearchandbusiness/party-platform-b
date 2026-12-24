import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Folds the voice panel at the bottom of a short window into one row
/// (link quality, status, mute, deafen, disconnect, Expand) while in a
/// call with the channel list in the drawer, on the desktop. Device-local;
/// on by default, which changes no upstream default: it acts only in
/// Party's own drawer mode. Off restores the full panel exactly.
const PartyBoolSetting kPartyCompactUserArea = PartyBoolSetting(
  'party_compact_user_area',
  defaultValue: true,
);
