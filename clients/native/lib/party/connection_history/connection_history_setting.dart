import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Whether Party keeps a history of the player's voice connection for the
/// current call and the last few. On by default: a history that starts after
/// the lag is no use.
///
/// On keeps the existing statistics read (one every 2 seconds, see
/// `lib/party/link_quality`) running during a voice call also while the
/// signal icon is not on screen. It adds no reading of its own, and nothing
/// is read while Party is hidden. Off drops the history and gives back
/// exactly the reading there is without it.
const PartyBoolSetting kPartyConnectionHistory = PartyBoolSetting(
  'party_connection_history',
  defaultValue: true,
);
