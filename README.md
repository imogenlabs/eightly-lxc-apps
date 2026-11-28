# EOS Agent Scripts

Non-interactive LXC app catalog for Eight.ly OS. 509+ self-hosted apps deployable via CLI with zero interactive prompts. Uses native Linux `lxc-*` commands — no Proxmox dependency.

## Before you rebuild anything (updated 2026-11-28, EOS-2977)

**Rebuild only with a converter that has the EOS-2949 fixes** (no upstream downloads, working network wait,
in-container updates). They are on `imogenlabs/eightly` `dev` since 23 Nov. A converter without them erases
them silently, as the July 2026 rebuild erased EOS-835, EOS-842 and EOS-1623.

| Branch | What it is | Rebuild it with |
|--------|------------|-----------------|
| `release/EOS-2949-v3.0.0-catalog-format-2` | what updates.eight.ly serves to every box (v2.5.x and v3), and the exact set the OS image bakes: `imogenlabs/eightly` `.github/workflows/build-iso.yml` pins commit `1cf96c8` | `imogenlabs/eightly` `dev` (`tools/eos-agent/transform.py`) |
| `main` | the same set (merged 28 Nov, PR #13) plus docs; the next proven set lands here first | upstream's new engine needs `fix/EOS-2977-lxc-sync-current-upstream` until it merges into `dev` |

Retired 28 Nov: `release/EOS-2949-v3.0.0-fixed-set` (fully inside the served branch) and
`release/EOS-2949-v2.5.x-server-set` (not served since 23 Nov; kept as tag `archive/release-EOS-2949-v2.5.x-server-set`).

After any rebuild: `python3 tools/eos-agent/seal.py <output>` must report 0 breaches, `misc/eos-update.sh`
must exist, and the set must install and update on a box before it is published. Moving what boxes get means
both the update server copy and the pin in `build-iso.yml`.

## How This Repo Works

This repo is **generated output** — don't edit files here directly. The source of truth is:

1. **`smashingtags/pve-agent-scripts`** (public, MIT) — a fork of [community-scripts/ProxmoxVE](https://github.com/community-scripts/ProxmoxVE) that strips interactive prompts from 509+ LXC app scripts
2. **`smashingtags/eightly-os` → `tools/eos-agent/transform.py`** — a build tool that reads the public fork and rebrands everything for EOS

The transformer does:
- Renames all `PVE_*` environment variables to `EOS_*`
- Replaces Proxmox `pct` commands with native `lxc-create`, `lxc-start`, `lxc-attach`
- Replaces `pvesh`/`pvesm`/`pveam` with native LXC equivalents
- Strips all Proxmox branding, replaces with Eight.ly OS
- Copies ct/*.sh and install/*.sh scripts (these define apps + install logic)

## Updating from upstream

When the community-scripts project releases new apps or updates:

```bash
# 1. Pull upstream changes into the public fork
cd /path/to/pve-agent-scripts
git pull upstream main            # or however you sync the fork
python3 tools/convert.py          # regenerate catalog.json

# 2. Run the transformer from the eightly-os repo
cd /path/to/eightly-os
python3 tools/eos-agent/transform.py --pve-repo /path/to/pve-agent-scripts

# 3. Commit and push the output
cd tools/eos-agent/output          # this IS the eos-agent-scripts repo
git add -A
git commit -m "sync: pull upstream updates"
git push
```

## File Structure

```
eos-agent-scripts/
├── eos-agent                  # Python CLI (list, search, info, create, update, catalog)
├── catalog.json               # Machine-readable index of all 509 apps
├── ct/                        # 509 app definition scripts (set APP name, CPU, RAM, disk, tags)
│   ├── adguard.sh
│   ├── plex.sh
│   ├── sonarr.sh
│   └── ...
├── install/                   # 501 install scripts (run inside containers after creation)
│   ├── adguard-install.sh
│   ├── plex-install.sh
│   └── ...
└── misc/
    ├── eos-build.func         # Core build functions (non-interactive, native lxc-* commands)
    ├── core.func              # Utility functions (colors, spinners, validation)
    ├── error_handler.func     # Error handling and exit codes
    ├── install.func           # Post-creation install functions (Debian/Ubuntu)
    ├── alpine-install.func    # Post-creation install functions (Alpine)
    ├── tools.func             # Package management helpers
    ├── alpine-tools.func      # Alpine-specific package helpers
    └── api.func               # Telemetry/API functions (can be disabled)
```

## CLI Usage

```bash
# List all 509 apps
./eos-agent list

# Search by name, tag, or OS
./eos-agent search media
./eos-agent search docker
./eos-agent search alpine

# Get details for a specific app
./eos-agent info plex
./eos-agent info adguard

# Create a container with app defaults
./eos-agent create adguard

# Create with custom resources
./eos-agent create plex --cpu 4 --ram 4096 --disk 16 --hostname plex-server

# Dry run (show what would happen, don't create anything)
./eos-agent create adguard --dry-run

# JSON output (for programmatic consumption)
./eos-agent list --json
./eos-agent info adguard --json
./eos-agent create adguard --dry-run --json

# Show catalog stats
./eos-agent catalog

# Update an app inside an existing container
./eos-agent update adguard --name adguard-ct
```

## Environment Variables

All configuration via `EOS_*` environment variables — no interactive prompts.

| Variable | Description | Default |
|----------|-------------|---------|
| `EOS_CPU` | CPU cores | App default |
| `EOS_RAM` | RAM in MB | App default |
| `EOS_DISK` | Disk in GB | App default |
| `EOS_HOSTNAME` | Container name | App name |
| `EOS_OS` | OS type (debian, ubuntu, alpine) | App default |
| `EOS_VERSION` | OS version | App default |
| `EOS_BRIDGE` | Network bridge | vmbr0 |
| `EOS_NET` | Network config (CIDR or "dhcp") | dhcp |
| `EOS_GATEWAY` | Gateway IP | — |
| `EOS_VLAN` | VLAN tag | — |
| `EOS_MTU` | MTU | — |
| `EOS_MAC` | MAC address | — |
| `EOS_PASSWORD` | Root password | Auto-generated if not set |
| `EOS_SSH` | Enable SSH (yes/no) | no |
| `EOS_SSH_KEY` | SSH authorized key | — |
| `EOS_GPU` | GPU passthrough (yes/no) | no |
| `EOS_GPU_DEVICES` | Space-separated host device nodes to bind for GPU passthrough | Empty = bind every GPU node present |
| `EOS_TUN` | TUN device (yes/no) | no |
| `EOS_FUSE` | FUSE support (yes/no) | no |
| `EOS_UNPRIVILEGED` | Container type (0=priv, 1=unpriv) | App default |
| `EOS_TAGS` | Additional tags (semicolon-separated) | — |
| `EOS_IPV6` | IPv6 method (none/auto/dhcp/static) | none |
| `EOS_IPV6_ADDR` | IPv6 address (CIDR, for static) | — |
| `EOS_IPV6_GW` | IPv6 gateway (for static) | — |
| `EOS_STORAGE` | Container storage | Auto-detected |
| `EOS_TEMPLATE_STORAGE` | Template storage | Auto-detected |
| `EOS_JSON` | JSON output mode (1) | 0 |
| `EOS_DRY_RUN` | Dry run mode (1) | 0 |
| `EOS_VERBOSE` | Verbose output (yes) | no |

## How Container Creation Works

When you run `./eos-agent create <app>`:

1. CLI looks up the app in `catalog.json`
2. Finds the matching `ct/<app>.sh` script
3. Sources `misc/eos-build.func` (replaces the interactive build.func)
4. Strips the upstream `source` line from the ct script via `sed`
5. Runs the script — which calls `variables()`, `install_script()`, `build_container()`
6. `build_container()` in eos-build.func does:
   - `lxc-create -n <name> -t download -- -d <os> -r <version> -a amd64`
   - Applies resource limits to `/var/lib/lxc/<name>/config`
   - Configures GPU/TUN passthrough if requested
   - `lxc-start -n <name>`
   - Waits for network (20s poll)
   - Copies install script to container rootfs
   - `lxc-attach -n <name> -- sh /tmp/<app>-install.sh`

## Auto-Generated Passwords

When `EOS_PASSWORD` is not set, a random 16-character alphanumeric root password is generated automatically. The password is:
- Included in the JSON output (`root_password` field) when `EOS_JSON=1`
- Printed to stderr so it doesn't interfere with JSON on stdout

If you provide `EOS_PASSWORD`, that value is used instead.

## Container Networking

Containers get automatic network setup out of the box:

- **iptables rules**: FORWARD, INPUT, and NAT rules are configured for the LXC bridge so containers can reach the internet
- **DHCP**: A DHCP client runs synchronously after container start, blocking until the container has an IP
- **DNS**: Resolvers are configured from the host's upstream DNS servers (no hardcoded IPs)

This means containers have working internet access immediately after creation — no manual network configuration required.

## What the ct/*.sh Scripts Do

Each ct script (e.g., `ct/adguard.sh`) defines an app's metadata and calls shared functions:

```bash
APP="Adguard"
var_tags="adblock"
var_cpu="1"
var_ram="512"
var_disk="2"
var_os="debian"
var_version="13"
var_unprivileged="1"

# These call into eos-build.func
variables          # Apply EOS_* env overrides
install_script     # Pre-flight checks, pick defaults
build_container    # Create LXC, install app
description        # Set container description, output JSON result
```

The actual app installation logic lives in `install/<app>-install.sh` — these run inside the container after creation and install packages, configure services, etc.

## Integration (TBD)

How EOS consumes these scripts is not yet decided. Options include:
- EOS API endpoint that calls `eos-agent create` under the hood
- EOS UI "App Store" for LXC apps alongside the existing Docker app store
- Standalone CLI shipped with EOS

The EOS Go backend (`internal/lxc/`) already implements `ensureLXCBridgeRules()` and `setupContainerNetwork()` which provide the same automatic networking (iptables, DHCP, DNS) for API-driven container creation.

## License

Proprietary — Eight.ly, Inc.
