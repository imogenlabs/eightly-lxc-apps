# Changelog

Every set of LXC apps that reaches boxes is a release here, named `lxc-YYYY.MM.DD` (a second set the same day
adds `.2`). The newest release is what updates.eight.ly serves and what the OS image bakes. Each entry lists the
apps added, fixed, hidden and removed, and the converter commit that built it.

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
- Next: the 724-app set built from current upstream (EOS-2977), being tested on a v3.0.1 box; it becomes the next
  release when its apps pass.
