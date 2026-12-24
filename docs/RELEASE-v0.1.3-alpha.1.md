# Party v0.1.3-alpha.1

This private-playtest alpha improves Party's web notification registration and Party-facing web identity.

## Included

- Web desktop notification permission now immediately attempts Web Push subscription registration.
- Web Push subscription-change messages trigger registration for supported web sessions, not only installed PWAs.
- Deterministic push-registration policy coverage was added.
- Web shell title, description, and generated app metadata use Party branding.
- Existing API endpoints, service-worker cache namespace, upstream technical identifiers, licenses, and provenance remain unchanged.

## Validation

- Android and Windows app build validation is performed by the reviewed GitHub Actions build.
- Windows packaged startup smoke, checksums, and Android signing/package checks are required before publication.
- Browser Web Push delivery still depends on browser support, permission, service-worker availability, VAPID configuration, and server reachability.
- Android background delivery still requires a configured UnifiedPush distributor.

## Known limitations

- This remains a private playtest and is not Discord feature parity.
- Physical-device background push, voice/video, and screen-sharing acceptance remain separate validation work.
- Updates are manual through the GitHub Release page.

## Upgrade

Install the Windows package or Android APK attached to this release. Keep the existing account and server configuration. Do not remove the server data volume during an upgrade.
