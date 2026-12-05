# Party

A community communication platform for gamers and communities, with a self-hosted server and customized Windows/Android clients. Party is an independent product with its own branding, deployment, and roadmap.

**Status: private-playtest alpha.** The current release is [v0.1.2-alpha.1](https://github.com/amirX01/party-platform/releases/tag/v0.1.2-alpha.1). This is a private-playtest integration, not a claim of Discord feature parity or production readiness.

- Target instance: `https://65.109.219.246:8443`
- Windows and Android downloads: [Releases](https://github.com/amirX01/party-platform/releases)
- `platform/`: pinned server, web, and desktop platform source.
- `clients/native/`: customized Party client source, retaining other platform targets.
- `deploy/`: bounded initial deployment behind the existing reverse proxy.
- `upstream.lock.json`: exact upstream provenance and the initial server release.

## Join the playtest

Registration is invitation-only. Open the operator-provided registration link in a browser, create your username/password, then use that account in the apps. The private friend link joins **Party Playtest**, with a `general` text channel and `Lobby` voice channel. Download the ARM64 APK for a modern 64-bit Android phone; the universal APK supports ARM32/x86_64 as well. Android 7.0+ and Windows x64 are the initial package targets.

See [release notes](docs/RELEASE-v0.1.1-alpha.1.md), [validation](docs/VALIDATION.md) and [operations](docs/OPERATIONS.md).

## Source checkout

```sh
git clone --recurse-submodules https://github.com/amirX01/party-platform.git
cd party-platform
```

The native client requires both pinned upstream submodules. Their source identity and licenses are preserved; Party-owned branding and deployment configuration are applied around them.

## Build and release

The manually triggered **Build Party apps** GitHub workflow builds the Windows app and Android APK. Release publishing is a separate step after build and smoke-test review.

Android release signing uses this repository's private signing secrets; signing keys do not belong in Git. The first Android build uses the upstream OSS/UnifiedPush profile, without third-party Firebase, billing, or telemetry credentials. Reliable push while the app is not running requires a configured UnifiedPush distributor, or a later push integration owned by this project.

Windows binaries initially have no commercial Authenticode signing certificate. They will be distributed with SHA-256 checksums; Windows may show an unknown-publisher prompt. Android packages are signed with a project-specific key.

## Initial server

Copy `deploy/fluxer.env.example` to the ignored `deploy/fluxer.env`, set a pinned upstream image version in `deploy/.env`, and review the addresses and free ports before starting Compose. The initial deployment uses the upstream release image with Party configuration; `platform/` is provided for subsequent development and source builds.

The example has a 1.5 GiB memory cap and one CPU because the pilot host also runs other services. These are pilot constraints, not production sizing recommendations. Preserve the named data volume and keep off-host backups. Complete the first-run setup before inviting users.

## Upstream and licensing

Party includes code from [Fluxer](https://github.com/fluxerapp/fluxer) and [Fluxer Mobile/Oxygen](https://github.com/fluxerapp/flutter_client). Their license texts, copyright notices and third-party notices remain in their source directories. Read `platform/LICENSE`, `clients/native/LICENSE`, and `clients/native/LICENSE-APPSTORE-EXCEPTION`. Party is an independent deployment and derivative, not the official Fluxer service.

Project-authored integration code is licensed under AGPL-3.0-or-later. Upstream components retain their respective licenses.
