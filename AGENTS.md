# AGENTS.md: Eight.ly LXC Apps

The LXC app store set that Eight.ly OS serves: about 700 community-scripts Proxmox apps,
converted to install on Eight.ly with no prompts, the install engine shipped inside the set
("sealed") and no tracking. Shell scripts: `ct/` (one per app), `install/` (the app's
install steps), `misc/` (shared engine and helpers), `eos-agent` (the installer command),
`catalog.json` (the app list). Built by Imogen Labs. Nothing in this file is secret.

## This repo is generated

The converter in the Eight.ly OS repo rebuilds this repo from upstream, so a hand edit to
`ct/`, `install/`, `misc/`, `eos-agent` or `catalog.json` is lost on the next rebuild.
Fix an app in the converter instead, and bring the result here by pull request. Hand
changes here are for documentation only.

## Commands

This repo has no build, test or lint command and its CI runs none. The only workflow is
`.github/workflows/release.yml`, which makes a release when a change to the apps reaches
`main`. The checks that matter run in the converter repo and on a test box (see
`docs/making-a-new-set.md`): the sealing check must report 0 breaches, and each app is
installed through the App Store on a real Eight.ly box before it is released.

## Rules

- Never edit an app script by hand to make something pass; change the converter.
- Never change a test result or a CHANGELOG record to make a set look better. List an app
  that failed, and why.
- A set that changes apps needs a new `## lxc-YYYY.MM.DD` entry at the top of
  `CHANGELOG.md` (a second set the same day adds `.2`) with its sources and box-test
  result. The release workflow fails without one, and fails if that tag already exists.
- Nothing reaches boxes untested. A documentation-only change makes no release.
- Keep the diagrams in the docs rendering on GitHub. Keep the text plain.
- Keep upstream's MIT notice (`THIRD-PARTY-NOTICES.md`) and the credits in the README.

## Branches and pull requests

- `main` is the set boxes are served and changes only through a pull request. Branch from
  `main`, one change per branch: `type/KEY-short-slug`, title `type: KEY imperative
  subject`. Merged pull requests here all go to `main`.
- No `Co-Authored-By` lines. Never push to `main` without the owner's yes.

## Forbidden outright

- Any recursive force delete, in any spelling.
- `git stash`, or any git command that throws away uncommitted work.

## Read when

| When you are about to...                  | Read                                |
|-------------------------------------------|-------------------------------------|
| Learn how the parts fit                   | docs/architecture.md                |
| Build, test and release a new set         | docs/making-a-new-set.md            |
| Change what an install does               | docs/how-an-install-works.md        |
| Change how an installed app updates       | docs/how-an-app-updates.md          |
| Learn what the conversion changes         | docs/what-the-conversion-changes.md |
| Use or change the eos-agent command       | docs/eos-agent-command.md           |
| Report a security problem                 | SECURITY.md                         |
