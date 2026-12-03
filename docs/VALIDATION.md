# Alpha validation — 2026-11-30

| Check | Result and limits |
|---|---|
| Native builds | Windows and Android passed [build 46230621309](https://github.com/amirX01/party-platform/actions/runs/46230621309), source `1c3a80f0295d6f3ef60bb6bbab49ae7cb6143d8e`. |
| Client defaults | Both CI jobs passed tests verifying Party endpoints and disabled upstream desktop updater feeds. |
| Windows startup | Release executable remained running for 15 seconds on the Windows runner. Working set at that instant: 303,882,240 bytes (~290 MiB). This is not an idle-memory, voice-call or battery benchmark. |
| APK | Signature verified, package `io.github.amirx01.party`, version `0.1.0` / code `3`, minimum API 24, target API 36. Universal package includes ARM64, ARM32 and x86_64. |
| ARM64 package | Derived from the reviewed universal APK by retaining ARM64 libraries. All retained ZIP entries are checked byte-for-byte; package is realigned, signed with the original key and independently verified. No source/Dart/resource change. |
| Authentication/chat | Two independent browser accounts completed login; invite registration and persisted cross-account messages passed. |
| Media | Two Chromium contexts with synthetic microphone/camera joined the same LiveKit-backed channel. Both received audio RTP and decoded remote video: 193 and 220 frames in the captured sample. This checks actual media transport, not just room membership. |
| HTTPS/discovery | Valid TLS for `65.109.219.246:8443`; health and discovery endpoints respond. Discovery advertises this instance's API, gateway and media addresses. |
| Service | Container healthy, zero restarts at the check. Low-activity memory observed approximately 448–501 MiB under a 1.5 GiB cap. No load/capacity benchmark. |
| Backup | Fluxerd backup generated and `restore --check` accepted it. A full restore drill has not been performed. |
| Connectivity | Direct IP HTTPS was reset on one Iran-hosted network and on the current workstation's direct path; a working proxy path passed. Reachability depends on the user's network. |

Later releases are held to this one: **Build Party apps** refuses a build number (the Android versionCode) not above 3, and **Publish reviewed alpha** refuses an APK whose versionCode is not above every earlier release's, whose versionName differs from the tag, or whose signer differs from the one recorded in the earlier releases' `android-signature.txt`.

Physical Windows/Android installation, headset quality, Android background push, screen capture, sustained calls, load and battery use still require device-level acceptance tests. No mobile simulator or physical device was attached during this work. The initial alpha is for that playtest.
