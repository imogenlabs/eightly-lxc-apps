# Eight.ly LXC Apps

The LXC app store for [Eight.ly OS](https://eight.ly). Every app is a
[community-scripts](https://github.com/community-scripts/ProxmoxVE) Proxmox app, converted to install on
Eight.ly with no prompts, nothing fetched from upstream while installing, and no tracking. Every set is
installed on a real Eight.ly box before it is released to anyone.

This repo is generated: the converter in the Eight.ly OS repo rebuilds it from upstream, so a hand edit here
is lost on the next rebuild.

## How it fits together

```mermaid
flowchart LR
  U[community-scripts/ProxmoxVE<br/>upstream apps] -->|merged daily| F[pve-agent-scripts<br/>our copy of upstream]
  K[community-scripts/core<br/>upstream install engine] --> T
  F --> T[converter<br/>Eight.ly OS repo]
  T -->|sealed set| B[test box<br/>every app installed]
  B -->|apps that pass, by pull request| M[eos-agent-scripts main<br/>this repo]
  M --> R[release + changelog]
  M -->|publish| S[updates.eight.ly]
  S -->|daily check| X[every Eight.ly box]
```

## Quick start (on an Eight.ly box)

Owners install from **App Store → LXC** in the dashboard. The same thing from a shell:

```bash
eos-agent list                     # every app
eos-agent search media             # by name, tag or OS
eos-agent info adguard             # one app's defaults
eos-agent create adguard           # create the container and install the app
eos-agent update adguard --name adguard-ct
```

## What this repo adds to upstream

| Upstream | Eight.ly |
|----------|----------|
| menus (whiptail) for every choice | no prompts: every choice is an `EOS_*` setting with the app's default |
| Proxmox commands (`pct`, `pvesh`) | native LXC (`lxc-create`, `lxc-start`, `lxc-attach`) |
| downloads its engine while installing | the engine ships inside the set; a check (the seal) fails the build if anything would be fetched from upstream |
| install telemetry | turned off |
| updates fetch the newest scripts | a container updates from the copy it was installed with |
| passwords asked in a prompt | answered from the Eight.ly install form |
| a flat list of apps | categories and icons shared with the Eight.ly Docker App Store |
| `build.func` | `misc/eos-build.func`, and the `eos-agent` command |

## More

- [Architecture](docs/architecture.md): every part, from upstream to a running container.
- [How an install works](docs/how-an-install-works.md)
- [How an app updates](docs/how-an-app-updates.md)
- [What the conversion changes](docs/what-the-conversion-changes.md)
- [Making a new set](docs/making-a-new-set.md): build, test, release, publish.
- [The eos-agent command](docs/eos-agent-command.md): commands and settings.
- [Changelog](CHANGELOG.md) and [releases](https://github.com/smashingtags/eos-agent-scripts/releases): what boxes have.

## Credits and license

[tteck](https://github.com/tteck) (RIP) created the Proxmox VE Helper Scripts; the
[community-scripts](https://github.com/community-scripts/ProxmoxVE) maintainers keep them. Eight.ly conversion
by Imogen Labs. MIT, same as upstream: [LICENSE](LICENSE), upstream's notice in
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
