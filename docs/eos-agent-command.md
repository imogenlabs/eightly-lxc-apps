# The eos-agent command

```bash
./eos-agent list                 # every app
./eos-agent search media         # by name, tag or OS
./eos-agent info adguard         # one app's details
./eos-agent create adguard       # create a container with the app's defaults
./eos-agent create plex --cpu 4 --ram 4096 --disk 16 --hostname plex-server
./eos-agent --json create adguard --dry-run   # --json goes before the command
./eos-agent update adguard --name adguard-ct
./eos-agent catalog              # counts
```

## Settings

Everything is set with `EOS_*` variables; there are no prompts.

| Variable | What it sets | Default |
|----------|--------------|---------|
| `EOS_CPU`, `EOS_RAM`, `EOS_DISK` | CPU cores, memory (MB), disk (GB) | the app's own |
| `EOS_HOSTNAME` | container name | app name |
| `EOS_OS`, `EOS_VERSION` | base OS and version | the app's own |
| `EOS_NET`, `EOS_GATEWAY`, `EOS_BRIDGE`, `EOS_VLAN`, `EOS_MTU`, `EOS_MAC` | network | DHCP |
| `EOS_IPV6`, `EOS_IPV6_ADDR`, `EOS_IPV6_GW` | IPv6 | none |
| `EOS_PASSWORD` | root password | made for you |
| `EOS_SSH`, `EOS_SSH_KEY` | SSH into the container | off |
| `EOS_GPU`, `EOS_GPU_DEVICES` | GPU passthrough | off |
| `EOS_TUN`, `EOS_FUSE` | TUN and FUSE devices | off |
| `EOS_UNPRIVILEGED` | 1 unprivileged, 0 privileged | the app's own |
| `EOS_TAGS` | extra tags | none |
| `EOS_STORAGE`, `EOS_TEMPLATE_STORAGE` | where the container lives | found automatically |
| `EOS_JSON`, `EOS_DRY_RUN`, `EOS_VERBOSE` | output | off |
