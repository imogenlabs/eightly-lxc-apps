# Architecture

Every part of the LXC store, from upstream to a running app.

```mermaid
flowchart TB
  subgraph Upstream
    U[community-scripts/ProxmoxVE<br/>ct + install scripts]
    K[community-scripts/core<br/>install engine]
  end
  subgraph Build["Build (Eight.ly OS repo, daily job)"]
    F[pve-agent-scripts<br/>upstream merged daily]
    C[converter<br/>tools/eos-agent/transform.py]
    S{seal<br/>anything fetched from upstream?}
  end
  subgraph Prove
    T[test box on the current Eight.ly release<br/>each app installed through the App Store]
  end
  subgraph Deliver
    M[eos-agent-scripts main<br/>pull request only]
    R[GitHub release + CHANGELOG]
    P["updates.eight.ly<br/>publish-only key, keeps the previous set"]
  end
  subgraph Box["An Eight.ly box"]
    D["/var/lib/eightly/eos-agent<br/>the set, refreshed daily"]
    A["App Store → LXC"]
    E["eos-agent create"]
    X["LXC container<br/>app + /root/.eos sealed copy"]
  end
  U --> F --> C
  K --> C
  C --> S
  S -- no --> T
  S -- yes: build fails --> C
  T -- apps that pass --> M
  M --> R
  M --> P --> D
  A --> E
  D --> E --> X
```

## What is in this repo

| Path | What it is |
|------|------------|
| `catalog.json` | every app the store shows: name, category, icon, CPU, memory, disk, OS |
| `ct/<app>.sh` | one app's settings |
| `install/<app>-install.sh` | what runs inside the container to install the app |
| `misc/eos-build.func` | creates the container with native LXC, no prompts |
| `misc/*.func`, `misc/addon/` | the install engine and add-ons, shipped so nothing is fetched |
| `misc/eos-update.sh` | how an installed app updates itself |
| `eos-agent` | the command the box runs: list, search, info, create, update, catalog |

The OS image also bakes one pinned commit of this repo, so a new box has apps before its first daily check.
