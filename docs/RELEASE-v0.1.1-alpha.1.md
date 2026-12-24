Party Android connection hotfix, with matching Windows packages.

## Install

- **Pixel 8 and other ARM64 phones:** download `Party-Android-arm64.apk` and install it over the previous Party app. The package ID and signing key are unchanged; uninstalling or clearing app data is unnecessary.
- **Other Android architectures:** use the larger `Party-Android.apk` universal package.
- **Windows x64:** use `Party-Windows-Setup.exe` or extract `Party-Windows-Portable.zip` before launching Party.
- Sign in with the same account created on **https://65.109.219.246:8443**. Registration remains invite-only.

## Fixed

The first native alpha could authenticate successfully but then show **Connection lost**: the gateway fallback discarded the instance's custom port and path. Party now uses the complete discovered gateway (`wss://65.109.219.246:8443/gateway`) and also repairs the missing gateway configuration of saved alpha sessions. Discovery results are checked against the selected instance before use.

## Build provenance

Packages come from [build 47034521156](https://github.com/amirX01/party-platform/actions/runs/47034521156), source `07de160d8206c1180303387bf1205301cb9b466a`. Windows and Android builds and Party endpoint/gateway regression tests passed. Windows passed its process-startup check. APK signature and checksum metadata accompany the downloads. The ARM64 package preserves the universal build's Dart code and resources, removes other architectures' libraries, and is signed with the same project key.

## Remaining limits

This is still an early playtest. No physical Pixel 8 acceptance test, native call-quality test, battery benchmark, or full feature-parity claim is included. Android background push requires a UnifiedPush distributor. Windows binaries are not Authenticode-signed. Updates remain manual through GitHub Releases. Existing server capacity and network-reachability limits in [validation](https://github.com/amirX01/party-platform/blob/main/docs/VALIDATION.md) still apply.
