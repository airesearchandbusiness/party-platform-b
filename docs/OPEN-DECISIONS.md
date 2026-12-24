# Decisions that wait for the owner

Product choices the code cannot make by itself. Each says what the app does today, the options and a recommendation. When one is decided, record it in [decisions](decisions/) and remove it here.

## 1. Support address

**Today:** three help messages still name `support@fluxer.com` (`clients/native/lib/core/constants/contact_emails.dart`): paused messaging, and in the purchase flow a blocked checkout and disabled purchases. All three are shown only on a server that does not report itself as self-hosted. Party's server does, so players there do not normally see them.

- A. Set a Party address, once a mailbox exists that somebody reads.
- B. Point to the repository's issues page. It needs no mailbox, but account problems do not belong in public.
- C. Remove the address from these messages.

**Recommended:** A. Until then nothing needs to change on Party's server.

## 2. Premium, donate and Plutonium links

**Today:** upstream's paid tier is still in the client under the name Plutonium. The offers are hidden on a self-hosted server unless it enables premium and Stripe. The "Plutonium" link (`fluxer.app/plutonium`) is in the offers themselves, so it is hidden with them. The donate line (`fluxer.com/donate`) on the store page is separate: it is never shown on a self-hosted server, with or without premium.

- A. Leave it hidden. Upstream merges stay easy.
- B. Remove the code. That touches many upstream files and every later merge.
- C. Offer a paid tier of Party's own, with its own name, pages and terms.

**Recommended:** A until Party wants to sell something. Decide C before turning on premium on any server, because the offers would then appear under the name Plutonium and their link would lead to Fluxer.

## 3. How long a full-screen app keeps you present

**Today:** on Windows, an app in full screen counts as you playing for as long as it stays in front, because Windows does not count controller input. A paused game or a film left open keeps DMs and mentions on the PC and off your phone. See [Away from the PC](GAMING.md#away-from-the-pc-the-phone-gets-the-pings).

- A. No ceiling, as now.
- B. A ceiling, for example 3 hours without keyboard or mouse input. After it, the phone gets the pings again.
- C. Read controller input. This is exact, but it needs new native code and checks with many controllers.

**Recommended:** B with 3 hours. A controller player in a longer session gets pings on the phone too; a player who left gets them at all.

## 4. "You're muted" nudge

**Today:** there is none. Party does not notice that you talk while muted. Muting stops the microphone capture, which is the voice SDK's default.

- A. A second microphone capture while muted, only to measure the level. It lights Windows' microphone indicator while the player believes the microphone is off.
- B. Keep the call's capture open while muted. The indicator stays lit in the same way.
- C. Wait until the voice SDK exposes a level without either.

**Recommended:** C. A lit indicator while muted costs more trust than the nudge is worth.

## 5. "Community" or "server" in the first-run title

**Today:** the first screen says "Join your friends' community". The app says "community" for a group almost everywhere, and "server" for the instance you are signed in to.

- A. Keep "community".
- B. Say "server" in this title only. Players who come from Discord know it, but the next screen says "community" again.
- C. Say "server" everywhere. That is more than 300 messages and all their translations, and the instance then needs another word.

**Recommended:** A.

## 6. Translations of new strings

**Today:** Party's own messages (about 1,200) exist in English only. Every other language shows them in English, as [decision 1](decisions/0001-english-fallback-for-reworded-strings.md) says.

- A. Stay with English until a person translates them.
- B. Ask players who speak a language to translate it, most used languages first.
- C. Machine translation. Decision 1 rules it out without a new decision that says how it is reviewed.

**Recommended:** B, after the texts have settled in the playtest.

## 7. The APK certificate fingerprint

**Today:** the README tells players how to read an APK's fingerprint, but not what it should be, because only the holder of the private key can state it. See [Verifying the Android package](../README.md#verifying-the-android-package).

- A. Publish the SHA-256 fingerprint in the README, read from the keystore, in a change of its own.
- B. Leave it out. Players can then only compare with an APK they already trust.

**Recommended:** A. A certificate fingerprint is not a secret, and a release cannot vouch for itself.
