# 4. Party stays connected in the tray on Windows

- Status: accepted
- Date: 2026-12-24
- Decided by: the repository owner

## Context

Outside voice, the original app disconnects 45 seconds after it is minimised or sent to the tray. Calls then do not ring and messages give no notification on the PC until it is opened again. Players expect a chat app in the tray to ring.

## Decision

On Windows, Party stays connected while it is minimised or in the tray, in voice or not. macOS and Linux keep disconnecting: Party cannot report there yet that the player left the computer, so a held connection would keep the pings off the phone.

There is no setting for it. "What I'm playing" and the squad alerts, which used to hold the connection by themselves, no longer need to.

## Consequences

- The rule is `partyStaysConnectedWhileHidden` in `clients/native/lib/party/background/tray_connection.dart`.
- Staying connected is not enough for a Party that starts hidden with the computer: the call ring and the squad alerts belong to the signed-in shell, which needs a few drawn frames to appear, and Flutter draws none for a hidden window. `hidden_shell_start.dart` in the same folder draws them until the shell is up.
- The server sees one more open connection for every player with Party in the tray, and the PC keeps one open.
- Once macOS or Linux can report the player away, the rule can include them.
