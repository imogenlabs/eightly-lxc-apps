# Making a new set

A new set is built from current upstream, checked, tested on a real box, then published. Nothing reaches boxes
untested.

```mermaid
flowchart TD
  A[Merge upstream into pve-agent-scripts] --> B[Run the converter]
  B --> C{seal.py: 0 breaches?}
  C -- no --> B
  C -- yes --> D[Install the apps on a test box]
  D --> E[PR the passing set into main]
  E --> F[Publish to updates.eight.ly + release + CHANGELOG entry]
```

## By hand (works today)

From the Eight.ly OS repo:

```bash
python3 tools/eos-agent/transform.py \
  --pve-repo <pve-agent-scripts checkout> \
  --core-repo <community-scripts/core checkout> \
  --docker-catalog <eightly-templates checkout> \
  --output <this repo>
python3 tools/eos-agent/seal.py <this repo>     # must say 0 breaches
```

Then install the apps on a test box running the current Eight.ly release, open a PR into `main` with the
passing set, and publish it to the update server (the publish key can only send a sealed set and refresh the
catalogue; it keeps the previous set and puts it back if anything fails). Add a `## lxc-YYYY.MM.DD` CHANGELOG entry in the same PR: when the set lands on the served branch, the release
is created from that entry automatically (`.github/workflows/release.yml`).

## Automatically

The daily sync job in the Eight.ly OS repo (`.github/workflows/lxc-catalog-sync.yml`) does the same: merge
upstream, convert, check, and push the new set for testing. Publishing to boxes still waits for the box test.
