# Changelog

Every set of LXC apps that reaches boxes is a release here, named `lxc-YYYY.MM.DD` (a second set the same day
adds `.2`). The newest release is what updates.eight.ly serves and what the OS image bakes. Each entry lists the
apps added, fixed, hidden and removed, and the converter commit that built it.

## lxc-2026.11.30 — served to every box since 30 Nov 2026, 18:03 EST

- Set `eos-agent-dd08d468a7c7-716`, 716 apps, `catalog.json` sha256 `37742eba1f34…`. Published to updates.eight.ly exactly
  as tested: the 1,467 files here are byte-identical to the set on the test box.
- Sources:
  - Converter: `imogenlabs/eightly` branch `fix/EOS-2977-lxc-sync-current-upstream` at `452660cef` (29 Nov 2026).
  - Upstream: the `pve-agent-scripts` fork at `ace30b3ca`, current with `community-scripts/ProxmoxVE` on 28 Nov 2026.
  - Engine: `community-scripts/core` at `e974fcad871e`, carried in `misc/core`.
- Box test: Eight.ly v3.0.1 on the test VM `eos-store-test-i9`, 29-30 Nov 2026, every app installed through the LXC
  store screen. 723 apps were run: 636 passed and 87 did not. The set was rebuilt seven times while the test ran, so
  **247 apps passed on this exact build and 389 passed on an earlier build of the same day**; those 389 were not run
  again on the final build.
- The 87 that did not pass:
  - Work, but the test could not tick them (13): the plain operating systems alpine, centos, devuan, dietpi, fedora,
    gentoo, kalilinux, linuxmint, opensuse, oraclelinux, rockylinux, ubuntu; and teddycloud (slow first start).
  - Known not to install, our side (14): apache-tomcat, chirpstack, newt, nextdns, pocketid and tinyauth stop for a value
    the install screen does not ask for; casaos, runtipi, unbound, fumadocs, gluetun, authentik, powerdns, mumble.
  - Known not to install, broken upstream (11): dreeve, droppedneedle, mongodb, mysql, nxwitness, openeuler, ownfoil,
    shlink, soulbeet, tianji, telegraf.
  - Needs the owner's Zigbee adapter (1): zigbee2mqtt.
  - No result yet (40): almalinux, archlinux, homeassistant, tasmoadmin, amazonlinux, cyberchef; cloudflared, foldingathome,
    gitea-runner, hermesagent, tor-snowflake; alpine-borgbackup-server, alpine-komodo, factorio, honcho, matter-hub,
    openziti-tunnel, ps5-mqtt, pve-ups, shoko, sqlserver2022, sqlserver2025, tubearchivist, umlautadaptarr, usesend, vllm,
    wireguard, woodpecker-ci; cloudflare-ddns, dagu, elementsynapse, forgejo-runner, kometa, mediamanager, opencloud,
    pangolin, pterodactyl-panel, splunk-enterprise, twingate-connector; kasm.
  - In the run but not in this set (8): jellyseerr, overseerr, booklore, litellm, minio, hister, musicseerr, rwmarkable.
- Fixed: apps are created unprivileged (root inside the container is user 100000 on the box) with AppArmor kept on;
  the 19 that need a graphics card or other direct access stay privileged. An install onto pool storage gets the
  same helper files as one on the default path. PostgreSQL installs version 17 unless told otherwise.
- Added (196): 8mblocal, 9router, activepieces, aiostreams, airconnect, airtrail, almalinux, amazonlinux, anki-sync-server, anubis, anythingllm, archlinux, audiomuse-ai, aurral, bifrost, blinko, borg-ui, budget-board, budibase, bugsink, bulwark, bytechef, calagopus, casdoor, centos, certmate, chartdb, chatto, chatwoot, chevereto, chirpstack, chroma, cinephage, clamav, coder, colanode, convex, cookcli, cypht, databasement, decypharr, deemix, defguard, devuan, dietpi, directus, discourse, docspell, dokuwiki, downtify, dreeve, droppedneedle, elasticsearch, emdash, engram, espocrm, euro-office, factorio, faraday, fedora, firecrawl, firefox-syncserver, fleet, floppy, foldingathome, formbricks, freescout, gentoo, gitea-runner, gitlab, goatcounter, godoxy, gopeed, gotenberg, grimmory, hammer, haproxy, hatchet, hedgedoc, hometube, honcho, ideon, ignis, inngest, jdownloader, journiv, jumpserver, kalilinux, kaneo, keeper, kyoo, langflow, lemonade-server, libredbstudio, lidify, lingarr, linuxmint, listenarr, localai, logseq, mailpit, maintainerr, marimo, martin, mastodon, mathesar, matter-hub, mumble, musicgrabber, netalertx, netronome, networkoptimizer, new-api, newt, nextdns, nezha, nightingale, nogon, norish, notemark, ntopng, obsidian-livesync, omniroute, onetimesecret, openbao, openeuler, opengym, openlist, opensuse, openviking, oraclelinux, orb, owntracks-recorder, passwordpusher, peertube, pegaprox, pixelfed, portabase, poznote, pricebuddy, proxcenter, pve-ups, pyload, qbit-manage, rauthy, razzia, readmeabook, reconya, rockylinux, rss-bridge, rustfs, safebucket, scrutiny, seanime, securo, shiori, shoko, silo, simplelogin, solidinvoice, soulbeet, spacebot, stalwart, stash, streamystats, stump, subwave, suggestarr, super-productivity, surfsense, t3code, taskview, temporal, teslamate, tor-snowflake, trailbase, tvheadend, typecho, umbraco, unpackerr, unsloth, usesend, valhalla, vane, victorialogs, vllm, watchstate, weaviate, weblate, whisparr-eros, windmill, woodpecker-ci, yopass, your-spotify, youtarr, ytptube.
- Removed (41), all because upstream no longer provides them:
  - Alpine variants upstream removed (29): alpine-adguard, alpine-bitmagnet, alpine-caddy, alpine-docker, alpine-forgejo, alpine-garage, alpine-gatus, alpine-gitea, alpine-grafana, alpine-ironclaw, alpine-loki, alpine-mariadb, alpine-node-red, alpine-ntfy, alpine-postgresql, alpine-prometheus, alpine-rclone, alpine-redis, alpine-rustdeskserver, alpine-rustypaste, alpine-syncthing, alpine-teamspeak-server, alpine-tinyauth, alpine-traefik, alpine-transmission, alpine-valkey, alpine-vaultwarden, alpine-wireguard, alpine-zigbee2mqtt.
  - Removed upstream (5): coolify, jeedom, nocodb, readarr, swizzin.
  - Retired upstream into Seerr (2): jellyseerr, overseerr.
  - Upstream's script only says the app is no longer available, or has nothing to install (5): booklore, litellm,
    minio, musicseerr, rwmarkable.
  - An app already installed keeps working: each installed app has its own copy of its scripts.
- Still to do: the 14 that are ours, a result for the 40, and one run of every app on a single frozen build.

## lxc-2026.11.23 — served to every box since 23 Nov 2026, 03:35 EST

- Set `eos-agent-4ed4dbeeb684-561`, commit `1cf96c8`, branch `release/EOS-2949-v3.0.0-catalog-format-2`, 561 apps.
- Sources (backfilled 28 Nov 2026 from the records that exist):
  - Converter: `imogenlabs/eightly` commit `b8910c24f` (23 Nov 2026).
  - Upstream: the `pve-agent-scripts` fork as refreshed on 27 Jul 2026. The exact fork commit was not recorded.
  - Engine: upstream's engine as it stood in that fork (before it moved to `community-scripts/core`).
- Box test on record: Eight.ly v2.5.2 on `eightly-t320-a`, 21-22 Nov 2026, of the set one step before this commit
  (bundle `3ae3da7256e3`): 433 installed (417 answered on their port, 13 running, 3 unverified), 128 failed. The final fixes in this commit
  were not re-tested across the whole set. Releases from the next one on carry exact source commits and per-app
  results for the set itself.
- Fixed: credential apps install through the one fixed install line (EOS-2962); in-container updates run from the
  sealed copy; the network wait reads the default route; nothing downloads from upstream at install.
- Added: `catalog_format: 2` stamp, so a v3 box can refuse an older downloaded set.
- Baked into the OS image by commit pin in `imogenlabs/eightly` `.github/workflows/build-iso.yml`.
- Followed by `lxc-2026.11.30`, the set built from current upstream.
