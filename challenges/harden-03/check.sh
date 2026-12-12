#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ "$(prop ProtectSystem)" = strict ] || fail "the file system is no longer read-only for app"
inside touch /var/.gym-probe 2>/dev/null && { rm -f /var/.gym-probe; fail "app can write more than /srv/data"; }
n=$(wc -l < /srv/data/out.log); sleep 3
[ "$(wc -l < /srv/data/out.log)" -gt "$n" ] || fail "app does not write /srv/data/out.log"
echo right
