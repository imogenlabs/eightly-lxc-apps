# How an install works

```mermaid
sequenceDiagram
  actor Owner
  participant Store as App Store → LXC
  participant Agent as eos-agent
  participant Host as Eight.ly box
  participant CT as new container
  Owner->>Store: Install (form: name, CPU, memory, disk, network, any passwords)
  Store->>Agent: create <app> with EOS_* settings
  Agent->>Agent: read catalog.json and ct/<app>.sh
  Agent->>Host: lxc-create from the app's base OS, apply CPU, memory, disk, GPU/TUN if asked
  Host->>CT: start
  Agent->>CT: wait for its network (default route), DHCP and DNS
  Agent->>CT: copy in the engine, the answers and install/<app>-install.sh (to /root/.eos)
  CT->>CT: install the app (packages from the OS and the app's own project)
  Agent-->>Store: result: address, root password if one was made
  Store-->>Owner: the app's card, with its address
```

- **No prompts:** every choice is an `EOS_*` setting or the app's default ([settings](eos-agent-command.md)).
- **No upstream fetch:** our scripts and engine come from the box's copy of this repo; the app itself still
  downloads from its own project, as it would anywhere.
- **Network:** the box sets up the bridge, DHCP and DNS, so a new container reaches the internet at once.
- **Passwords:** answered from the install form; if no root password is given, a random one is made and returned.
