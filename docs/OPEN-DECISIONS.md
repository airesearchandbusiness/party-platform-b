# Waiting for the owner

What the code cannot settle by itself. A choice that is still open says what the app does today, the options and a recommendation. When one is settled, record it in [decisions](decisions/) and remove it here.

[Decision 3](decisions/0003-owner-product-decisions.md) settled the seven choices that were listed here. Two of them still need something only the owner has, and the final audit found one new choice.

## 1. A support address

**Needed:** an email address with a mailbox that somebody reads.

**Then:** put it in `clients/native/lib/core/constants/contact_emails.dart` in place of `support@fluxer.com`. Three help messages use it: paused messaging, and in the purchase flow a blocked checkout and disabled purchases. Party's server shows none of them today, so nothing is broken while this waits.

## 2. The APK certificate fingerprint

**Needed:** the SHA-256 fingerprint of Party's signing certificate, read from the private keystore by the person who holds it:

```sh
keytool -list -v -keystore <keystore> -alias <alias>
```

**Then:** commit the "SHA256:" line to [Verifying the Android package](../README.md#verifying-the-android-package), in a change of its own, separate from any release. The fingerprint is not a secret; the keystore and its password are.

## 3. Whether Party stays connected in the tray

**Today:** outside voice, the desktop app disconnects 45 seconds after it is minimised or sent to the tray, as upstream's does. Until it is opened again, calls do not ring and messages give no notification on the PC. On Windows it stays connected only while squad alerts have somebody to watch for or "What I'm playing" is on. See [Party hidden in the tray](GAMING.md#party-hidden-in-the-tray).

- A. Leave it.
- B. Always stay connected on Windows. Party reports the player away there when they leave the PC, so the phone still gets the pings.
- C. Always stay connected on every desktop system. macOS and Linux need the same away report first, or the phone would stop getting pings while Party is hidden.

**Recommended:** B. Players expect a chat app in the tray to ring. It costs a connection in the background, and the server sees more of them.
