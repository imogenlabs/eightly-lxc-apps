# Eight.ly LXC Apps

The LXC apps that Eight.ly OS installs from its App Store's LXC tab. Every app here is converted from the
[community-scripts](https://github.com/community-scripts/ProxmoxVE) project so it runs on Eight.ly with no
prompts, downloads nothing from upstream at install, and sends no telemetry.

**This repo is generated. Don't edit files here by hand**: they are rebuilt from upstream by the converter in
the Eight.ly OS repo, and hand edits are lost.

## How the apps reach a box

```mermaid
flowchart LR
  A[community-scripts<br/>upstream] -->|daily merge| B[pve-agent-scripts<br/>our copy of upstream]
  B -->|converter in the OS repo<br/>tools/eos-agent| C[eos-agent-scripts<br/>this repo]
  C -->|tested on a box,<br/>then published| D[updates.eight.ly]
  D -->|daily check| E[Every Eight.ly box]
  C -->|pinned copy baked in| F[OS image]
```

- **What boxes have right now** = the newest [release](https://github.com/smashingtags/eos-agent-scripts/releases).
  Every set that reaches boxes is a release, listed in [CHANGELOG.md](CHANGELOG.md).
- **Branches:** `main` holds the newest proven set. `release/EOS-2949-v3.0.0-catalog-format-2` is the set the
  update server serves, and the OS image bakes one pinned commit of it.

## What's in it

| Path | What it is |
|------|------------|
| `catalog.json` | the list of apps the store shows (name, category, icon, CPU, memory, disk) |
| `ct/<app>.sh` | one app's settings |
| `install/<app>-install.sh` | what runs inside the container to install the app |
| `misc/` | the shared install engine every app uses |
| `eos-agent` | the command the box runs to create, update and list apps |

## More

- [How an install works](docs/how-an-install-works.md): what happens when someone clicks Install.
- [Making a new set](docs/making-a-new-set.md): convert, check, test on a box, publish.
- [The eos-agent command](docs/eos-agent-command.md): commands and settings.

## License

MIT ([LICENSE](LICENSE)). The app scripts are converted from community-scripts, also MIT: see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
