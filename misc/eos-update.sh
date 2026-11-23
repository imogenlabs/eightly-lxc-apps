#!/usr/bin/env bash
# Eight.ly OS: update this LXC app from the scripts it was installed with (EOS-2949).
EOS_APP="${1:-$(cat /root/.eos/app 2>/dev/null)}"
[ -n "$EOS_APP" ] || { echo "This container does not say which app it holds. Reinstall the app." >&2; exit 1; }
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin HOME=/root
for f in /root/.eos/eos-build.func "/root/.eos/ct/${EOS_APP}.sh"; do
  [ -s "$f" ] || { echo "This container has no update scripts ($f). Reinstall the app to get them." >&2; exit 1; }
done
source /root/.eos/eos-build.func
# The app script ends by building a container; inside one, it only updates.
build_container() { exit 0; }
description() { :; }
# The converter already removed the script's upstream build.func line.
source "/root/.eos/ct/${EOS_APP}.sh"
