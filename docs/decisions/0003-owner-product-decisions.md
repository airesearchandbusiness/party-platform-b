# 3. Seven product decisions

- Status: accepted
- Date: 2026-12-24
- Decided by: the repository owner

## Context

Seven product choices could not be made from the code. Each was written down with its options and a recommendation, and the owner accepted all seven recommendations.

## Decisions

1. **Support address.** The three help messages that name `support@fluxer.com` get a Party address once a mailbox exists that somebody reads. Until then they stay as they are: a self-hosted server such as Party's does not show them. The repository's issues page is not used instead, because account problems do not belong in public.
2. **Premium, donate and Plutonium links.** They stay in the code and stay hidden. Removing them would touch many upstream files and every later merge. If Party ever wants a paid tier, its own name, pages and terms are decided before premium is turned on for any server, because the offers would otherwise appear as Plutonium and lead to Fluxer.
3. **Full-screen presence.** On Windows a full-screen app counts as playing for at most 3 hours without keyboard or mouse input. After that the player is marked away and the phone gets the pings again. Reading controller input would be exact, but needs new native code and checks with many controllers.
4. **"You're muted" nudge.** Not built until the voice SDK exposes a level while muted without a second capture. A lit microphone indicator while muted costs more trust than the nudge is worth.
5. **First-run title.** It keeps the word "community", which the app uses for a group almost everywhere. "Server" stays the word for the instance.
6. **Translations of new strings.** Players who speak a language are asked to translate, most used languages first, after the texts have settled in the playtest. [Decision 1](0001-english-fallback-for-reworded-strings.md) still holds: no machine translation.
7. **APK certificate fingerprint.** The SHA-256 fingerprint is published in the [README](../../README.md#verifying-the-android-package), in a change of its own. The holder of the private key reads it from the keystore.

## Consequences

- Only decision 3 changes the app. The limit is `kPartyFullScreenPresenceLimit` in `clients/native/lib/party/presence/desktop_afk.dart`.
- A controller-only player who touches neither keyboard nor mouse for 3 hours is marked away mid-game, so DMs and mentions reach the phone too. The visible status does not change.
- Decisions 1 and 7 need something only the owner has. They stay in [OPEN-DECISIONS.md](../OPEN-DECISIONS.md) until it is there.
