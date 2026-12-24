import 'package:flutter/foundation.dart';

/// Whether Party stays connected to the server while it is minimised or in
/// the tray outside voice, so that calls ring and messages, squad alerts and
/// "What I'm playing" keep working behind a game.
///
/// Windows only. There Party reports the player away when they leave the PC
/// (see `bindPartyDesktopAfk`), so the phone still gets the pings. macOS and
/// Linux have no such report yet, and a held connection would keep the pings
/// off the phone.
bool get partyStaysConnectedWhileHidden =>
    defaultTargetPlatform == TargetPlatform.windows;
