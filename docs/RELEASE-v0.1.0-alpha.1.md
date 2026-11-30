First private playtest of **Party**, an independently hosted Fluxer derivative. This is an early alpha, not a finished Discord or Steam replacement.

## Install and join

- **Windows x64:** `Party-Windows-Setup.exe`, or unzip `Party-Windows-Portable.zip` into a folder before running `Party.exe`.
- **Android 7.0+:** prefer `Party-Android-arm64.apk` on a 64-bit ARM phone. `Party-Android.apk` is the larger universal fallback for ARM32/x86_64 as well. Both are signed with the same Party project key. Allow installation from your download source when Android asks.
- The apps default to **https://65.109.219.246:8443**. No purchased domain is required.
- Registration is invite-only. Ask the operator for a private registration link, create a username/password in the browser, then sign in with the same account in the apps. The friend invitation joins **Party Playtest**, with `general` and `Lobby` channels.
- Downloads are accompanied by SHA-256 checksums and Android signature/package metadata.

## Verified

Both native builds and project endpoint/update-feed tests passed in [build 46230621309](https://github.com/amirX01/party-platform/actions/runs/46230621309), at source commit `1c3a80f0295d6f3ef60bb6bbab49ae7cb6143d8e`. The Windows process stayed running during the CI startup check. Two independent browser accounts registered/logged in, exchanged persistent messages, joined voice, received live audio and decoded remote video using synthetic microphones/cameras. HTTPS, discovery, server health and backup validation passed.

## Current limits

- Windows is not Authenticode-signed; an unknown-publisher warning is expected.
- No physical Android/Windows device or human headset quality test has been performed. CI startup is not a full native-client acceptance test.
- Android uses the OSS UnifiedPush profile. Background push needs a UnifiedPush distributor; no project Firebase integration is configured.
- Updates are manual through this repository's Releases. Official upstream auto-update feeds are disabled in these clients.
- One Iran-hosted network reset IP-based HTTPS connections to Finland during testing. Other tested connectivity works; unrestricted access from every ISP is not established.
- The pilot shares a small host with other services and is capped at one CPU/1.5 GiB RAM. No concurrent-user capacity, latency or battery benchmark is claimed.
- The deployed server is the pinned upstream `2026.1128.174943` image with Party configuration. The full platform snapshot and native build submodules are separately pinned in `upstream.lock.json`.

Upstream licenses and attribution are preserved. See the repository README for source and licensing information.
