# Pilot operations

Public origin: `https://65.109.219.246:8443`. Deployment directory on the Finland host: `/opt/party-platform/deploy`. Compose project: `party-platform`; container: `party-platform-party-1`; data volume: `party-platform_party-data`.

The service uses host networking and loopback `127.0.0.2` to avoid collisions with existing services. Caddy forwards the public HTTPS endpoint to `127.0.0.1:19080`. TCP 8443/7881 and UDP 7882 are opened by `party-firewall.service`. Do not replace the machine's firewall or reverse-proxy configuration wholesale: this host also runs unrelated applications.

```sh
cd /opt/party-platform/deploy
docker compose ps
docker exec party-platform-party-1 fluxerd health
docker exec party-platform-party-1 fluxerd ps
curl -fsS https://65.109.219.246:8443/_health
```

The initial image is `ghcr.io/fluxerapp/fluxer:2026.1128.174943`. Preserve the named volume during upgrades; do not run `docker compose down -v`. The repository's platform source is a separately pinned snapshot, documented in `upstream.lock.json`.

## Accounts

The initial operator account uses username authentication. Its password, recovery kit and limited-use registration URL are held in the operator's local ignored `.private/` directory, never in this public repository. In instance administration, create another registration URL when needed. Public signup is closed; the initial friend registration URL has a five-use limit and includes the playtest community invite. Community invite expiry is independent of the registration URL's use count.

## Backup

Run during a maintenance window: the supported backup command briefly stops and starts services to capture consistent volumes.

```sh
docker exec party-platform-party-1 fluxerd backup --dir /var/lib/fluxer/backups
docker exec party-platform-party-1 fluxerd restore --check /var/lib/fluxer/backups/ARCHIVE.tar.zst
```

Copy backups off the host and protect them as secrets. Backup validation is not the same as a full restore rehearsal. Automated off-host backup scheduling is not configured in this alpha.

## Clients

Android signing material is stored in GitHub Actions secrets and the operator's private local key directory. Keep the same key for subsequent updates. Windows has no commercial Authenticode certificate. Updates are manual through GitHub Releases; upstream automatic updates are disabled. The Android OSS profile needs a UnifiedPush distributor for background push.

## Network limits

The certificate covers the public IP and Caddy renews its short-lived certificate. Check renewal and reachability regularly. Some tested direct Iran network paths reset IP-based TLS. An IP endpoint cannot guarantee access through every ISP. A domain and an evaluated connectivity/TURN strategy remain follow-up production work. Do not disable TLS verification to work around connectivity problems.
