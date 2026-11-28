# How an install works

When someone installs an LXC app from the App Store, the box runs `eos-agent create <app>` from its copy of
this repo (`/var/lib/eightly/eos-agent`).

```mermaid
sequenceDiagram
  participant Store as App Store (Eight.ly OS)
  participant Agent as eos-agent
  participant LXC as New container
  Store->>Agent: create <app> (settings as EOS_* variables)
  Agent->>Agent: read the app from catalog.json and ct/<app>.sh
  Agent->>LXC: lxc-create from the OS image the app asks for, apply CPU, memory, disk
  Agent->>LXC: start, wait for its network (default route)
  Agent->>LXC: copy in the install engine and install/<app>-install.sh
  LXC->>LXC: install the app (no prompts, no upstream downloads of our files)
  Agent->>Store: result as JSON (address, root password if one was made)
```

- **No prompts:** every choice comes from `EOS_*` variables or the app's defaults.
- **Network:** the box sets up the bridge, DHCP and DNS, so a new container reaches the internet at once.
- **Passwords:** if no root password is given, a random one is made and returned in the JSON result.
- **Updates:** inside a container, `update` runs the app's own update step from the copy it was installed
  with (`/root/.eos/`), so an update never fetches our scripts from the internet.
