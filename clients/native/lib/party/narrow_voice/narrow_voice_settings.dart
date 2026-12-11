import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Lays out the voice page as a column of people with the call bar below
/// it when the page is narrower than 600 px on the desktop. Device-local;
/// on by default. Off restores upstream's stage.
const PartyBoolSetting kPartyNarrowVoicePage = PartyBoolSetting(
  'party_narrow_voice_page',
  defaultValue: true,
);
