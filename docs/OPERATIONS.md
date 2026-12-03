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

The initial image is `ghcr.io/fluxerapp/fluxer:2026.1128.174943`, pinned through `FLUXER_VERSION` in the ignored `deploy/.env` (template: `deploy/.env.example`). Preserve the named volume during upgrades; do not run `docker compose down -v`. The repository's platform source is a separately pinned snapshot, documented in `upstream.lock.json`.

## Firewall

`party-firewall.service` runs `deploy/party-firewall.sh` at boot. The script manages two `ACCEPT` rules tagged `party-platform` (TCP 8443/7881 and UDP 7882) and touches nothing else. It reads only the `INPUT` chain:

- A rule that drops or rejects everything, or everything of one protocol, gets Party's rules in front of it, and so do `LOG` rules right before it. So does a drop limited to an interface, unless a blocklist or an unrecognised rule follows it; then the drop is reported as unrecognised. Under policy `DROP`, Party's rules go in front of a final `LOG` rule and an unconditional `RETURN`.
- Rules that drop particular sources (`-s`, or an ipset `--match-set <set> src` as crowdsec and fail2ban use), hand them to another chain, or drop packets in state `INVALID`, stay ahead of Party's.
- Any other rule that may drop Party's traffic stays ahead, and the script reports it: a jump to another chain (`ufw`, for example), a drop aimed at ports or connection states, or a match it does not know. A plain run still installs the rules.

```sh
sudo bash /opt/party-platform/deploy/party-firewall.sh --check   # see below
sudo bash /opt/party-platform/deploy/party-firewall.sh           # add or reposition the rules
sudo bash /opt/party-platform/deploy/party-firewall.sh --remove  # delete only Party's rules
```

`--check` exits 0 when both rules are in place, 1 when a rule is missing, sits behind a rule that drops its traffic, or sits ahead of a blocklist rule or of a rule it cannot judge (a plain run moves it behind such rules), and 2 when it cannot tell because of a rule it reports. A plain run that ends in that case also exits 2, so the unit shows as failed: read the reported rules and make sure they let TCP 8443/7881 and UDP 7882 through. Any other status is an iptables error, printed above it. The script waits for the xtables lock as long as it takes. The only real test is from outside the host: a connection from the host itself goes over loopback and skips the public interface's rules.

netfilter-persistent restores its saved ruleset, without Party's rules, whenever it starts or restarts; the unit follows it and runs again. After any other `iptables-restore` run `sudo systemctl restart party-firewall`, then `--check`. On a host set up with an earlier unit file, install the new one, then run `sudo systemctl daemon-reload` and `sudo systemctl reenable party-firewall` once.

Run `--check` once on the pilot host. Until this version the script looked for the UDP drop rule by protocol name in `iptables -L -n`; current iptables prints the protocol number there, so the UDP 7882 rule could be appended behind the drop rule, where it never matches and media is left with the TCP 7881 fallback. A plain run moves the rule into place.

## Releases

The workflows are started by hand, in this order, and act on the repository they run in. They need the `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`, `PARTY_QA_USERNAME` and `PARTY_QA_PASSWORD` secrets.

1. **Build Party apps** (`version`, as `MAJOR.MINOR.PATCH`) runs the Party client tests, builds and signs the Android APK and packages Windows. Note the run ID and the commit it built.
2. **Android real APK login smoke** (`build_run`) installs that run's APK on an Android 14 emulator and signs in with the QA account. With `expect: auto` a build run has to reach the chat UI; with no build run it tests v0.1.0-alpha.1 and has to reproduce that release's gateway failure. The uploaded evidence is sanitized, and a screenshot is withheld whenever the QA account name is on screen.
3. **Publish reviewed alpha** (`build_run`, `build_sha`, `tag`, `notes_file`) stops before downloading anything unless the notes file exists, no release has that tag yet and the run is a successful **Build Party apps** run of exactly that commit. It then re-checks every checksum, the Windows startup evidence and the APK signature, and creates the prerelease at that commit. Write `docs/RELEASE-<tag>.md` and merge it first.
4. **Package reviewed Android ARM64 alpha** (`build_run`, `tag`) accepts the run only if its universal APK is the one already published under that tag, then derives, signs and uploads the ARM64 package.

## Accounts

The initial operator account uses username authentication. Its password, recovery kit and limited-use registration URL are held in the operator's local ignored `.private/` directory, never in this public repository. In instance administration, create another registration URL when needed. Public signup is closed; the initial friend registration URL has a five-use limit and includes the playtest community invite. Community invite expiry is independent of the registration URL's use count.

## Backup

Run during a maintenance window: the supported backup command briefly stops and starts services to capture consistent volumes.

```sh
docker exec party-platform-party-1 fluxerd backup --dir /var/lib/fluxer/backups
docker exec party-platform-party-1 fluxerd restore --check /var/lib/fluxer/backups/ARCHIVE.tar.zst
```

Copy backups off the host and protect them as secrets. Backup validation is not the same as a full restore rehearsal. Automated off-host backup scheduling is not configured in this alpha. The platform reference describes scheduled on-host backups (`FLUXER_BACKUP_SCHEDULE`, commented out in `deploy/fluxer.env.example`); they have not been tried on the pinned image and do not replace the off-host copy.

## Clients

Android signing material is stored in GitHub Actions secrets and the operator's private local key directory. Keep the same key for subsequent updates. Windows has no commercial Authenticode certificate. Updates are manual through GitHub Releases; upstream automatic updates are disabled. The Android OSS profile needs a UnifiedPush distributor for background push.

## Network limits

The certificate covers the public IP and Caddy renews its short-lived certificate. Check renewal and reachability regularly. Some tested direct Iran network paths reset IP-based TLS. An IP endpoint cannot guarantee access through every ISP. A domain and an evaluated connectivity/TURN strategy remain follow-up production work. Do not disable TLS verification to work around connectivity problems.
