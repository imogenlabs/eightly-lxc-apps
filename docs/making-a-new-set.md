# Making a new set

Nothing reaches boxes untested.

**What gets tested:** when the install engine or the shared helpers (`misc/`) change, every app in the set; otherwise
every new or changed app. Each release's CHANGELOG entry records the exact upstream, core-engine and converter commits
it was built from, the Eight.ly release it was tested on, and the result per app (with any app left out and why).

```mermaid
sequenceDiagram
  participant Job as daily sync job (Eight.ly OS repo)
  participant Fork as pve-agent-scripts
  participant Test as test box
  participant Repo as eos-agent-scripts main
  participant Server as updates.eight.ly
  Job->>Fork: merge upstream (upstream's files take upstream's version)
  Job->>Job: convert, seal (0 breaches or stop)
  Job-->>Test: the new set, as a build artifact
  Test->>Test: install the apps the rule above names, through the App Store
  Test-->>Repo: pull request with the apps that passed + a CHANGELOG entry
  Repo->>Repo: release lxc-YYYY.MM.DD, made automatically from that entry
  Repo->>Server: publish (keeps the previous set, restores it if the refresh fails)
  Server-->>Test: every box picks it up on its daily check
```

## By hand

From the Eight.ly OS repo:

```bash
python3 tools/eos-agent/transform.py \
  --pve-repo <pve-agent-scripts checkout> \
  --core-repo <community-scripts/core checkout> \
  --docker-catalog <eightly-templates checkout> \
  --output <this repo>
python3 tools/eos-agent/seal.py <this repo>     # must say 0 breaches
```

Then test on a box, open the pull request with a `## lxc-YYYY.MM.DD` CHANGELOG entry, and publish once it merges.
`main` changes only through a pull request.
