# Pilot operations

Public origin: `https://65.109.219.246:8443`. Deployment directory on the Finland host: `/opt/party-platform/deploy`. Compose project: `party-platform`; service: `party`; container: `party-platform-party-1`; data volume: `party-platform_party-data`. The upstream operator guide (`platform/fluxer_docs/src/content/docs/operator/`) calls these `fluxer` and `fluxer-data`: substitute the names above in every command copied from it.

The container runs on its own Docker network, as in upstream's proxy-mode layout. The API, gateway, admin panel, media proxy, PostgreSQL, NATS, search and the LiveKit API listen only on the container's loopback, so other accounts, services and host-network containers on this shared host cannot reach them. Docker publishes three ports: the edge on `127.0.0.1:19080` (container port 8080) for the host Caddy, which forwards the public HTTPS endpoint to it, and the voice ports TCP 7881 and UDP 7882 on every address. Docker opens the voice ports with its own NAT and forwarding rules, which do not pass through the `INPUT` chain; `party-firewall.service` still has to open TCP 8443 for Caddy. Do not replace the machine's firewall or reverse-proxy configuration wholesale: this host also runs unrelated applications.

What stays reachable from the host: the edge, on `127.0.0.1:19080` and on the container's address on the Docker network. The edge trusts `X-Forwarded-For` from private addresses, as every proxy-mode install does, so a local process that talks to it can still choose the visitor address recorded for its own requests. It cannot get past the edge's block on internal paths or reach the services behind it. Keep accounts you do not trust off this host, and remember that membership of the `docker` group is equivalent to root.

```sh
cd /opt/party-platform/deploy
docker compose ps
docker exec party-platform-party-1 fluxerd health
docker exec party-platform-party-1 fluxerd ps
curl -fsS https://65.109.219.246:8443/_health
curl -fsS https://65.109.219.246:8443/.well-known/fluxer-client-ip   # from your own machine: prints your public address
```

The deployed image is `ghcr.io/fluxerapp/fluxer:2026.1128.174943`, pinned through `FLUXER_VERSION` in the ignored `deploy/.env` (template: `deploy/.env.example`). Preserve the named volume during upgrades; do not run `docker compose down -v`. The repository's platform source is a separately pinned snapshot, documented in `upstream.lock.json`.

### Moving from host networking

Until this version the container used host networking, and its internal services listened on `127.0.0.2`, where every process on the host could call the API directly and set the visitor address it records. To move an existing install:

1. Take a backup and copy it off the host (see [Backup](#backup)).
2. Before changing anything, check that Docker manages its own firewall rules: `sudo iptables -t nat -S DOCKER` lists rules, and `sudo iptables -S DOCKER-USER` has nothing that drops TCP 7881 or UDP 7882. If Docker runs with `"iptables": false`, do not move: keep the previous `compose.yaml`, and treat every account on the host as able to call the API directly.
3. Update the checkout, then delete `FLUXER_EDGE_BIND`, `FLUXER_LOOPBACK_ADDRESS` and any `FLUXER_EDGE_TRUSTED_PROXIES` line from `deploy/fluxer.env`. `compose.yaml` sets the edge address itself, and a trusted-proxy list of `127.0.0.1/32` would record the Docker gateway as every visitor's address.
4. Run `docker compose up -d`, which recreates the container on the new network with the same volume.
5. Run the checks above. `curl -fsS https://65.109.219.246:8443/.well-known/fluxer-client-ip` from your own machine has to print your public address, not a `172.` address, and `curl -m 3 http://127.0.0.2:18080/_health` on the host has to fail. Then make a voice call.

To go back, check out the previous `deploy/compose.yaml`, put the three lines back and run `docker compose up -d`.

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

netfilter-persistent restores its saved ruleset, without Party's rules, whenever it starts or restarts; the unit follows it and runs again. After any other `iptables-restore` run `sudo systemctl restart party-firewall`, then `--check`.

Both also replace the rules Docker made for its containers (published ports, forwarding and outbound access), which neither the unit nor `--check` looks at. Voice and the container's own connections can then fail while `--check` reports that all is well. So after netfilter-persistent restarts, or after any `iptables-restore`, run these in order, then try a voice call from outside the host:

```sh
sudo systemctl restart docker           # puts Docker's rules back; restarts every container on this host unless live-restore is on
sudo systemctl restart party-firewall
sudo bash /opt/party-platform/deploy/party-firewall.sh --check
```

On a host set up with an earlier unit file, install the new one, then run `sudo systemctl daemon-reload` and `sudo systemctl reenable party-firewall` once.

Run `--check` once on the pilot host. Until this version the script looked for the UDP drop rule by protocol name in `iptables -L -n`; current iptables prints the protocol number there, so the UDP 7882 rule could be appended behind the drop rule, where it never matches and media is left with the TCP 7881 fallback. A plain run moves the rule into place.

## Releases

The workflows are started by hand, in this order, and act on the repository they run in. They need the `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`, `PARTY_QA_USERNAME` and `PARTY_QA_PASSWORD` secrets.

1. **Build Party apps** (`version`, as `MAJOR.MINOR.PATCH`) runs only the `test/party` client tests, builds and signs the Android APK and packages Windows. Note the run ID and the commit it built. That commit also needs a successful **Client checks** run (the whole client suite, analysis and generated code) and a successful **Checks** run, both on `main`. Client checks runs on a push only when the client changed, so if it has no run at the commit, start it by hand while `main` is still at that commit, together with Build Party apps. A later push to `main` cancels the earlier commit's Checks run; re-run that run (`gh run rerun RUN_ID`) instead of building a newer commit.
2. **Android real APK login smoke** (`build_run`) installs that run's APK on an Android 14 emulator and signs in with the QA account. With `expect: auto` a build run has to reach the chat UI with a ready gateway, and reconnect its saved session after the app is stopped and started; with no build run it tests v0.1.0-alpha.1 and has to reproduce that release's gateway failure. The uploaded evidence is sanitized, and a screenshot is withheld whenever the QA account name is on screen.
3. **Publish reviewed alpha** (`build_run`, `build_sha`, `tag`, `notes_file`) stops before downloading anything unless the notes file exists, no published release has that tag, the run is a successful **Build Party apps** run of exactly that commit, and Client checks and Checks both passed at that commit in a push or hand-started run on `main`. It then re-checks every checksum, the Windows startup evidence and the APK signature, and publishes the prerelease at that commit. If you prepared a draft release with that tag, the run uploads the build's files into it, replaces its title and text from the notes file, and publishes it; a draft with a file this build did not make is refused, because that file would become public with it. Write `docs/RELEASE-<tag>.md` and merge it first.
4. **Package reviewed Android ARM64 alpha** (`build_run`, `tag`) accepts the run only if its universal APK is the one already published under that tag, then derives, signs and uploads the ARM64 package.

## Accounts

The initial operator account uses username authentication. Its password, recovery kit and limited-use registration URL are held in the operator's local ignored `.private/` directory, never in this public repository. In instance administration, create another registration URL when needed. Public signup is closed; the initial friend registration URL has a five-use limit and includes the playtest community invite. Community invite expiry is independent of the registration URL's use count.

## Backup

A backup is one `.tar.zst` file with the database, uploads, search index, the settings kept in the instance and every password and key the instance made on its first start. It does not hold `deploy/fluxer.env` or `deploy/.env`: both stay on the host, outside the container and outside Git, so save them too, as below. Run it in a maintenance window: Fluxer shows a maintenance page and briefly stops and starts its services while it copies the volumes.

Take the backup into the data volume, check it, then encrypt it on its way out of the container and copy it to another machine. A backup holds every secret of the instance unencrypted, so never let a plain copy leave the host. The commands use [age](https://age-encryption.org); keep its identity file off this host except while restoring.

```sh
cd /opt/party-platform/deploy
docker compose exec -T party fluxerd backup --dir /var/lib/fluxer/backups   # prints the archive's path
docker compose exec -T party fluxerd restore --check /var/lib/fluxer/backups/ARCHIVE.tar.zst
docker compose exec -T party cat /var/lib/fluxer/backups/ARCHIVE.tar.zst | age -r AGE_RECIPIENT > ARCHIVE.tar.zst.age
tar -C /opt/party-platform/deploy -c fluxer.env .env | age -r AGE_RECIPIENT > party-settings.tar.age
scp ARCHIVE.tar.zst.age party-settings.tar.age OFF_HOST_DESTINATION
sha256sum ARCHIVE.tar.zst.age party-settings.tar.age   # compare with the same command on the other machine
```

Once the sums match, remove this backup from the host. Nothing else does: `FLUXER_BACKUP_KEEP` and the automatic pruning never count a backup made by hand, and a full disk stops the next backup. Name the one file, never a wildcard, because the pre-upgrade backups a [rollback](#rollback) needs are in the same folder.

```sh
docker compose exec -T party rm /var/lib/fluxer/backups/ARCHIVE.tar.zst
rm ARCHIVE.tar.zst.age party-settings.tar.age
```

`fluxerd restore --check` reads the archive and confirms it fits this instance without changing anything. It is not a restore rehearsal: every few months, restore the newest off-host copy on a spare machine as the upstream guide describes (`backups.mdx`, Test a restore).

Scheduled backups (`FLUXER_BACKUP_SCHEDULE`, commented out in `deploy/fluxer.env.example`) and the automatic pre-upgrade backups go to the same folder, which is `/var/lib/docker/volumes/party-platform_party-data/_data/backups/` on the host; copy them out the same way. Scheduled backups have not been tried on the pinned image and do not replace the off-host copy. Automated off-host backup is not configured in this alpha.

## Restore

A restore replaces the database, uploads, search index, passwords and keys with those in the archive; everything posted since is gone. The archive must come from the release in `deploy/.env` or an earlier one. Take a backup of the current state first if you might want it back.

On a new host put `fluxer.env` and `.env` back first, from the settings file saved next to the backup; Compose does not start without them:

```sh
cd /opt/party-platform/deploy
(umask 077; age -d -i key.txt party-settings.tar.age | tar -x)
```

Then skip the `restore --check` line below: it needs a running container, and a new host has none yet.

The decrypted archive holds every secret of the instance, so only its owner may read it, and it has to go even when a later step fails. Keep `key.txt` at mode 0600 while it is here.

```sh
cd /opt/party-platform/deploy
(umask 077; age -d -i key.txt -o party-2026-12-01.tar.zst party-2026-12-01.tar.zst.age)   # then remove key.txt from the host
docker compose exec -T party fluxerd restore --check - < party-2026-12-01.tar.zst
docker compose stop
docker compose run --rm -T party restore - < party-2026-12-01.tar.zst
docker compose up -d
docker exec party-platform-party-1 fluxerd health
rm party-2026-12-01.tar.zst
```

`docker compose run` starts a one-off container from the same image and volume that runs only the restore; it publishes no ports.

## Upgrade

Upgrade only to a release you have read the notes of, and only after a full backup: the backup Fluxer makes by itself before upgrading has the database, passwords and keys but not uploads, and an upgraded database cannot be opened by the older release.

1. Take a backup and copy it off the host, as above.
2. Set the new version in `deploy/.env` (`FLUXER_VERSION=...`). Keep the old value at hand for a rollback.
3. Pull and start it, then watch the log until the instance is ready. The log names the pre-upgrade backup (`backed up the database of Fluxer ... to /var/lib/fluxer/backups/...`); note that path.

   ```sh
   cd /opt/party-platform/deploy
   docker compose pull && docker compose up -d
   docker compose logs -f party
   docker exec party-platform-party-1 fluxerd health
   docker exec party-platform-party-1 fluxerd version
   curl -fsS https://65.109.219.246:8443/_health
   ```

4. Sign in with a client and check messages and a voice call. Then update `deploy/.env.example` and the deployed image named near the top of this file in the same commit.

## Rollback

An older release does not start on a database that a newer one has upgraded. It stays up but not ready, and its log names the backup to restore.

```sh
cd /opt/party-platform/deploy
# Put the previous FLUXER_VERSION back in deploy/.env, then:
docker compose up -d
docker compose logs party   # "... can't run on it ... fluxerd restore /var/lib/fluxer/backups/ARCHIVE"
docker compose exec party fluxerd restore /var/lib/fluxer/backups/ARCHIVE
docker exec party-platform-party-1 fluxerd health
```

Everything posted after the upgrade is lost. The automatic pre-upgrade backup leaves uploads out; if uploads have to go back to the earlier state as well, restore the full backup from step 1 of the upgrade instead, as under [Restore](#restore).

## Clients

Android signing material is stored in GitHub Actions secrets and the operator's private local key directory. Keep the same key for subsequent updates. Windows has no commercial Authenticode certificate. Updates are manual through GitHub Releases; upstream automatic updates are disabled. The Android OSS profile needs a UnifiedPush distributor for background push.

## Network limits

Some tested direct Iran network paths reset IP-based TLS. An IP endpoint cannot guarantee access through every ISP. A domain and an evaluated connectivity/TURN strategy remain follow-up production work. Do not disable TLS verification to work around connectivity problems.

### Certificate renewal

The certificate covers the public IP and comes from Let's Encrypt's short-lived profile, so it lasts about six days and Caddy renews it every few days. A certificate authority checks control of an IP address only with HTTP-01 on port 80 or TLS-ALPN-01 on port 443 of that address, never on 8443, and DNS validation is not available for addresses. Renewal therefore depends on the host Caddy that serves the 8443 site also receiving ports 80 or 443 of `65.109.219.246` from the internet, with the host firewall letting them in. `party-firewall.service` does not open them, because they belong to the shared host configuration. If another proxy takes over 80 and 443, or a firewall change closes them, renewal fails and every client gets TLS errors within days.

Check the expiry date after any change to the host's proxy or firewall, and at least weekly. `-checkend` exits non-zero when fewer than three days remain, so the second line can run from cron or a systemd timer that alerts:

```sh
echo | openssl s_client -connect 65.109.219.246:8443 2>/dev/null | openssl x509 -noout -enddate
echo | openssl s_client -connect 65.109.219.246:8443 2>/dev/null | openssl x509 -noout -checkend 259200 || logger -p user.err 'Party certificate expires within 3 days'
```

Caddy logs failed renewals (`journalctl -u caddy` or the host Caddy's own log). Reloading the host Caddy keeps Party's WebSockets open for up to five minutes (`stream_close_delay` in `deploy/party.Caddyfile`); a full restart of Caddy still drops them, and clients reconnect.
