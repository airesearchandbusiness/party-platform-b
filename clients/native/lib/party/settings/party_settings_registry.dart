// The one file every Party package edits to put a section on the Gaming
// settings page. Add one import and one list line; nothing else lives here,
// so parallel additions merge cleanly (see .gitattributes in this folder).
// How to write a section: lib/party/README.md.

import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// The sections of the Gaming settings page, top to bottom.
const List<PartySettingsEntry> partyGamingSettingsRegistry =
    <PartySettingsEntry>[
      // One const PartySettingsEntry per line, with a trailing comma.
      kGlobalVoiceKeysSettingsEntry,
    ];
