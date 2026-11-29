# Contributing to Eight.ly LXC Apps

Thanks for helping. This repo is **generated**: the converter in the Eight.ly OS repo rebuilds it from the
community-scripts apps, so an edit made here by hand is lost on the next rebuild. How to help instead:

## An app fails to install or run on Eight.ly

Open an issue with the **"An app doesn't work"** form. Name the app, your Eight.ly version, and paste what the
install showed. We reproduce it on a test box and fix it in the converter, and the fix reaches every box with the
next set (see [making a new set](docs/making-a-new-set.md)).

## The app itself has a bug, or you want a new app

Apps and their install steps come from [community-scripts/ProxmoxVE](https://github.com/community-scripts/ProxmoxVE).
Report app bugs and request new apps there; once an app is in community-scripts and passes our box test, it appears
here.

## Documentation

Fixes to the README and `docs/` are welcome as pull requests. Keep the same plain style and the diagrams working.

## Security

Never report a security problem in a public issue. See [SECURITY.md](SECURITY.md).
