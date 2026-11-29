# What the conversion changes

The converter (`tools/eos-agent/transform.py` in the Eight.ly OS repo) reads our copy of upstream and writes
this repo.

```mermaid
flowchart LR
  A[upstream ct + install scripts] --> B[strip upstream's loader lines]
  B --> C[PVE_* settings become EOS_*]
  C --> D[pct, pvesh, pvesm become native LXC]
  D --> E[menus become settings with defaults]
  E --> F[engine shipped in misc/, telemetry off]
  F --> G[password prompts answered from the install form]
  G --> H[categories and icons from the Docker App Store]
  H --> I{seal: any upstream fetch left?}
  I -- none --> J[set ready for the test box]
  I -- found --> K[build fails, naming the file]
```

What it never changes: what each app installs, from which project, or how. An app behaves as upstream wrote it.
