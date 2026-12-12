#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f etc/app/app.conf ] || fail "etc/app/app.conf is not unpacked yet"
[ -f etc/app/conf.d/extra.conf ] || fail "etc/app/conf.d/extra.conf is not unpacked yet"
[ "$(cat etc/app/app.conf)" = port=80 ] || fail "etc/app/app.conf does not hold what the archive has"
for f in etc/app/README etc/app/run.sh; do
  [ -e "$f" ] && fail "$f is not a .conf file: unpack only the .conf files (rm -rf etc to retry)"
done
echo right
