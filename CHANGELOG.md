# Changelog

Every set of LXC apps that reaches boxes is a release here, named `lxc-YYYY.MM.DD` (a second set the same day
adds `.2`). The newest release is what updates.eight.ly serves and what the OS image bakes. Each entry lists the
apps added, fixed, hidden and removed, and the converter commit that built it.

## lxc-2026.11.23 — served to every box since 23 Nov 2026, 03:35 EST

- Set `eos-agent-4ed4dbeeb684-561`, commit `1cf96c8`, branch `release/EOS-2949-v3.0.0-catalog-format-2`, 561 apps.
- Built from the July 2026 upstream scripts with the EOS-2949 converter (`imogenlabs/eightly` dev).
- Fixed: credential apps install through the one fixed install line (EOS-2962); in-container updates run from the
  sealed copy; the network wait reads the default route; nothing downloads from upstream at install.
- Added: `catalog_format: 2` stamp, so a v3 box can refuse an older downloaded set.
- Baked into the OS image by commit pin in `imogenlabs/eightly` `.github/workflows/build-iso.yml`.
- Next: the 724-app set built from current upstream (EOS-2977), being tested on a v3.0.1 box; it becomes the next
  release when its apps pass.
