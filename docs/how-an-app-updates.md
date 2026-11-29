# How an app updates

```mermaid
sequenceDiagram
  actor Owner
  participant CT as container
  participant Copy as /root/.eos (sealed copy)
  Owner->>CT: run update (or eos-agent update <app> on the box)
  CT->>Copy: eos-update.sh
  Copy->>CT: the app's own update step, with the engine it was installed with
  CT->>CT: update the app from its own project
  CT-->>Owner: done (exit 0) or the step that failed
```

An installed app never fetches our scripts from the internet: it updates with the copy it was installed with.
A newer set reaches boxes through the store; a container picks it up when it is reinstalled.
