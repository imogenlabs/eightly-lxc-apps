# Changelog

Every set of LXC apps that reaches boxes is a release here, named `lxc-YYYY.MM.DD` (a second set the same day
adds `.2`). The newest release is what updates.eight.ly serves and what the OS image bakes. Each entry lists the
apps added, fixed, hidden and removed, and the converter commit that built it.

## lxc-2026.12.15

- Set `eos-agent-d196952bc837-703`, 703 apps, `catalog.json` sha256 `6f97d3b561ad…`. Every file is byte-identical to the
  sets the apps below were tested on; only the app list differs.
- Sources:
  - Converter: `imogenlabs/eightly` branch `fix/EOS-2977-held-apps` at `314706a6f` (15 Dec 2026, pull request 2447).
  - Upstream: the `pve-agent-scripts` fork at `1be77dbea`: `ace30b3ca` plus upstream's own fixes for 16 apps, taken
    file by file from `community-scripts/ProxmoxVE` `ac19951bfbc0`. Nothing else moved.
  - Engine: `community-scripts/core` at `e974fcad871e`, carried in `misc/core`.
- Box test: Eight.ly v3.0.1 on the test VM `eos-store-test-i9`, 15 Dec 04:03 to 06:05 UTC. Each app below was installed
  through the LXC store screen, one at a time, and removed through the Infrastructure screen afterwards.
- Shared files: `misc/eos-answers.func` changes only Pterodactyl Panel's three rows of the questions table (the code
  that reads the table is unchanged, and every other row is byte-identical), and `misc/addon/komodo.sh` is used only by
  komodo and alpine-komodo, which stay hidden. So the apps that use them were retested, not every app in the set.
- Back, installed and the app's web page answered (20): apache-guacamole, aurral, bookorbit, bunkerweb, deconz,
  domain-monitor, dreeve, droppedneedle, fireshare, investbrain, koillection, musicgrabber, mysql, opencloud, ownfoil,
  pterodactyl-panel, romm, soulbeet, sure, tianji.
- Back, installed and running, no web page to check (1): openeuler, an operating system.
- Fixed: Komodo, Bunkerweb and Pterodactyl Panel follow upstream's December scripts. Investbrain gets git, Ownfoil a C
  compiler, and Tianji installs Apprise as a uv tool. openEuler uses 24.03, the release the image server has. Domain
  Monitor uses PHPMailer 7.4: every 6.x has known security holes, and the check stays on. Fireshare's web server gets
  the cache folder its settings name.
- Newly hidden (7): anytype-server, checkmate, graylog, librechat, nightscout, omada, your-spotify. They install
  MongoDB 8, which refuses to start on the Linux kernel Eight.ly 3.0.1 ships: MongoDB names 6.19 to 7.0.13 as
  incompatible, and 3.0.1 runs 7.0.13. Their front pages answered on 14 Dec, but their database never ran. They come
  back once boxes run the next Eight.ly release, whose kernel is 7.2.15. Their scripts still ship, so an installed
  copy keeps updating.
- Still hidden (6):
  - kasm: its installer turns on swap for the whole box. It comes back once boxes have the OS release that stops that.
  - nextcloudpi: its maker's installer needs a newer libpcre2 than Debian 13 has. It failed again on 15 Dec.
  - nxwitness: its package setup fails in a privileged container.
  - nodebb, komodo, alpine-komodo: they need MongoDB 8, as above.
- Added: none. Removed: none.

## lxc-2026.12.14

- Set `eos-agent-d3e18302174c-689`, 689 apps, `catalog.json` sha256 `114e61f7e133…`. Every file of the 689 apps and
  the engine is byte-identical to the set that was tested.
- Sources:
  - Converter: `imogenlabs/eightly` branch `fix/EOS-2977-lxc-finish` at `e3ec56fd6` (14 Dec 2026).
  - Upstream: the `pve-agent-scripts` fork at `ace30b3ca`, current with `community-scripts/ProxmoxVE` on 28 Nov 2026.
  - Engine: `community-scripts/core` at `e974fcad871e`, carried in `misc/core`.
- Box test: Eight.ly v3.0.1 on the test VM `eos-store-test-i9`, 13 Dec 05:35 to 14 Dec 14:31 UTC. Every one of the
  716 apps was installed once through the LXC store screen, on one frozen build (`eos-agent-388971ce8a6b-716`), one
  app at a time, and removed through the Infrastructure screen afterwards.
  - Installed and the app's web page answered (613).
  - Installed and running, but no web page answered for the test to check (76). Many have none: operating systems,
    databases, agents, tunnels and bridges. almalinux, alpine, alpine-borgbackup-server, amazonlinux, archlinux,
    asterisk, centos, cleanuparr, cloudflare-ddns, cloudflared, comfyui, configarr, cross-seed, ddclient, debian,
    devuan, dietpi, docker, ebusd, ersatztv, factorio, fedora, foldingathome, forgejo-runner, gentoo, gitea-runner,
    github-runner, gluetun, gwn-manager, headscale, hermesagent, homer, honcho, ironclaw, isponsorblocktv, kalilinux,
    linuxmint, lubelogger, mariadb, matter-hub, medusa, mongodb, mqtt, netbird, newt, oauth2-proxy, openobserve,
    openproject, opensuse, openziti-controller, openziti-tunnel, oraclelinux, pelican-wings, podman,
    protonmail-bridge, ps5-mqtt, pterodactyl-wings, pve-ups, rclone, rdtclient, recyclarr, redis, rockylinux, shoko,
    sqlserver2022, sqlserver2025, telegraf, tor-snowflake, twingate-connector, ubuntu, umlautadaptarr, usesend, vllm,
    wireguard, woodpecker-ci, zigbee2mqtt.
  - Did not install (27). These are held out of the store, each with its reason in the converter's
    `tools/eos-agent/held.json`, and come back one by one once a fix is proven by an install:
    - Fixed upstream after our 28 Nov copy (16): alpine-komodo, komodo, aurral, bookorbit, bunkerweb, deconz, dreeve,
      droppedneedle, koillection, musicgrabber, mysql, opencloud, pterodactyl-panel, romm, soulbeet, sure.
    - Ours to fix in the converter (8): fireshare (fix made, not yet proven), investbrain, openeuler, ownfoil, tianji,
      nodebb, nxwitness, domain-monitor.
    - Needs an Eight.ly OS fix (1): kasm, whose own installer turns on swap for the whole box.
    - To install again on their own (2): apache-guacamole (its build failed while the test box was short of disk) and
      nextcloudpi (its maker's installer clashes with Debian 13's PHP packages).
- Fixed: casaos, fumadocs, kimai and unbound install; an app's install screen fills in the values it needs; the store
  can tell a working build from a stuck one.
- Hidden (27): the apps above that did not install. Their scripts still ship, so an installed copy keeps updating.
- Added: none. Removed: none.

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
