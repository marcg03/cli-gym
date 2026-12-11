#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ "$(prop DynamicUser)" = yes ] || fail "app no longer runs as a dynamic user"
[ -d /var/lib/private/app ] || fail "/var/lib/private/app does not exist"
c=$(cat /var/lib/app/count 2>/dev/null); sleep 3
[ "$(cat /var/lib/app/count 2>/dev/null)" != "$c" ] || fail "app does not update /var/lib/app/count"
echo right
