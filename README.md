# Party

A community communication platform for gamers and communities, with a self-hosted server and customized Windows/Android clients. Party is an independent product with its own branding, deployment, and roadmap.

**Status: private-playtest alpha.** Download the newest published alpha from [Releases](https://github.com/amirX01/party-platform/releases). This source tree is prepared as v0.1.4-alpha.1. This is a private-playtest integration, not a claim of Discord feature parity or production readiness.

**Known issue in v0.1.0-alpha.1, fixed in v0.1.1-alpha.1:** the 0.1.0 apps sign in and then cannot reach the gateway. Both packages were built with an explicit API address, which left the gateway address empty; the SDK's fallback keeps only the hostname and drops port 8443 and the `/gateway` path. The **Android real APK login smoke** workflow is set up to reproduce this on the released APK. Commit `07de160d` fixes it for new and already-saved sessions (`clients/native/test/party/party_gateway_test.dart`); update to 0.1.1 or later.

- Target instance: `https://65.109.219.246:8443`
- Windows and Android downloads: [Releases](https://github.com/amirX01/party-platform/releases)
- `platform/`: pinned server, web, and desktop platform source, with a few declared Party changes to the web app.
- `clients/native/`: customized Party client source, retaining other platform targets.
- `deploy/`: bounded initial deployment behind the existing reverse proxy.
- `upstream.lock.json`: exact upstream provenance and the initial server release.

## Join the playtest

Registration is invitation-only. Open the operator-provided registration link in a browser, create your username/password, then use that account in the apps. The private friend link joins **Party Playtest**, with a `general` text channel and `Lobby` voice channel. Download the ARM64 APK for a modern 64-bit Android phone; the universal APK supports ARM32/x86_64 as well. Android 7.0+ and Windows x64 are the initial package targets.

Release notes: [v0.1.4-alpha.1](docs/RELEASE-v0.1.4-alpha.1.md) (gamer features), [v0.1.3-alpha.1](docs/RELEASE-v0.1.3-alpha.1.md) (web notifications), [v0.1.2-alpha.1](docs/RELEASE-v0.1.2-alpha.1.md), [v0.1.1-alpha.1](docs/RELEASE-v0.1.1-alpha.1.md) (gateway fix) and [v0.1.0-alpha.1](docs/RELEASE-v0.1.0-alpha.1.md). See also [validation](docs/VALIDATION.md), [operations](docs/OPERATIONS.md), [decision records](docs/decisions/) and the [decisions that wait for the owner](docs/OPEN-DECISIONS.md). The playtest runs under draft [terms](docs/TERMS.md) and a draft [privacy notice](docs/PRIVACY.md).

## For gamers

The client has features for playing while you talk: Game mode, which lets only calls, DMs and mentions through during a match; mute, deafen and push-to-talk keys that work while a game has focus (Windows); a narrow side-column layout; a quieter app in the tray; voice rejoin after a crash; and catch-up after a match. Most settings are in **Settings > Gaming**. [docs/GAMING.md](docs/GAMING.md) describes each feature, its default, its keys and its platforms. These features first ship in v0.1.4-alpha.1; no earlier package has them. None of them has been run on a real device with a real game yet; the guide lists what needs a check.

## Source checkout

```sh
git clone --recurse-submodules https://github.com/amirX01/party-platform.git
cd party-platform
```

The native client requires both pinned upstream submodules. Their source identity and licenses are preserved; Party-owned branding and deployment configuration are applied around them. The Flutter build's Fluxer submodule intentionally differs from the platform snapshot because its native build hooks depend on that revision.

## Build and release

The manually triggered **Build Party apps** GitHub workflow builds the Windows app and Android APK. Release publishing is a separate step after build and smoke-test review; the order and what each workflow verifies are in [operations](docs/OPERATIONS.md#releases). The workflows act on the repository they run in, so a fork needs its own signing and QA secrets.

Android release signing uses this repository's private signing secrets; signing keys do not belong in Git. The first Android build uses the upstream OSS/UnifiedPush profile, without third-party Firebase, billing, or telemetry credentials. Reliable push while the app is not running requires a configured UnifiedPush distributor, or a later push integration owned by this project.

Windows binaries initially have no commercial Authenticode signing certificate. They will be distributed with SHA-256 checksums; Windows may show an unknown-publisher prompt. Android packages are signed with a project-specific key.

## Verifying the Android package

Party's APKs are signed with Party's own key, not with the Fluxer certificate listed in `clients/native/README.md` (that page describes upstream Fluxer's distribution). An APK signed with Fluxer's key, or any key other than Party's, is not a Party build.

Party's certificate fingerprint is not recorded in this repository yet. To read the fingerprint of a downloaded APK, use the Android SDK build-tools:

```sh
apksigner verify --print-certs Party-Android.apk   # "Signer #1 certificate SHA-256 digest"
keytool -printcert -jarfile Party-Android.apk       # "SHA256:" line, colon-separated
```

The `android-signature.txt` attached to a release is produced from the APK in that same release, so it cannot vouch for it. Until the fingerprint is published here, compare it with the one of an earlier Party APK you already trust: Android itself refuses to update an installed Party app with an APK signed by another key. Operators publish the fingerprint by reading it from the private keystore (`keytool -list -v -keystore <keystore> -alias <alias>`) and committing it to this section in a change of its own, separate from any release.

## Initial server

Copy `deploy/fluxer.env.example` to the ignored `deploy/fluxer.env` and `deploy/.env.example` to the ignored `deploy/.env` (it pins `FLUXER_VERSION`), then review the addresses and free ports before starting Compose. The initial deployment uses the upstream release image with Party configuration; `platform/` is provided for subsequent development and source builds.

The example has a 1.5 GiB memory cap and one CPU because the pilot host also runs other services. These are pilot constraints, not production sizing recommendations. Preserve the named data volume and keep off-host backups. Complete the first-run setup before inviting users.

## Checks

Every push to `main` and every pull request runs the **Checks** workflow. It does not build the apps. It covers the parts of the release and deployment path that are otherwise only exercised by hand:

- `platform/` still hashes to the tree recorded in `upstream.lock.json`, and the native submodules point at the recorded commits.
- Unit tests for the release scripts, and policy tests for the workflows: actions pinned to full commits, no token left in a checkout, no workflow input pasted into a shell.
- `deploy/party-firewall.sh` against real iptables, in a throwaway network namespace.
- The Compose file with the example settings, shell lint and workflow syntax.

The same checks run locally with Python 3, Git and (for the firewall test) root:

```sh
python3 scripts/check_upstream_lock.py
python3 -m unittest discover -s tests
sudo bash tests/firewall_test.sh
```

## Upstream and licensing

Party includes code from [Fluxer](https://github.com/fluxerapp/fluxer) and [Fluxer Mobile/Oxygen](https://github.com/fluxerapp/flutter_client). Their license texts, copyright notices and third-party notices remain in their source directories. Read `platform/LICENSE`, `clients/native/LICENSE`, and `clients/native/LICENSE-APPSTORE-EXCEPTION`. Party is an independent deployment and derivative, not the official Fluxer service.

`platform/` is the pinned upstream commit plus a small set of Party changes to the web app: its name, web push registration and its tests, and message wrapping. `upstream.lock.json` declares this with `"pristine": false`, the upstream tree hash (`platform.tree`) and the hash of the changed tree (`platform.local_tree`), and every push checks it. `git diff $(jq -r .platform.tree upstream.lock.json) HEAD:platform` lists the changes. Every further edit in `platform/` must update `local_tree` (`git rev-parse HEAD:platform`), so no difference is silent. To import a newer platform snapshot, replace `platform/`, record the new commit and tree hash in the lock, then put Party's changes back and record `local_tree` again. The deployed server image does not contain these web changes: it is the upstream release image. Party's changes to the client live in `clients/native/`.

### Name and marks

Party's mark is [`assets/party-icon.svg`](assets/party-icon.svg). The Windows and Android launcher icons, the Android splash, themed-icon and notification icons, the desktop tray icons and the in-app brand mark are drawn from it: the vector resources copy its coordinates, and `python3 assets/render_party_icons.py` (needs Pillow) renders the tray rasters. With no wordmark configured on the server, the sign-in and app-lock screens show the instance's product name ("Party" by default) as text, and the desktop title bar shows "Party". Android's alternative launcher icons are Fluxer artwork, so Party does not offer them; every launcher entry shows Party's icon. Fluxer's name and logos remain in upstream sources, their documentation and some interface text, which still names Fluxer.

Project-authored integration code is licensed under AGPL-3.0-or-later. Upstream components retain their respective licenses.
