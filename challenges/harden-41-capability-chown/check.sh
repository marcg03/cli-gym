#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ "$(awk '/^CapBnd:/ { print $2 }' /proc/$pid/status)" = 0000000000000401 ] || fail "app's bounding set is not cap_net_bind_service plus cap_chown"
[ "$(stat -c %U /srv/data/f)" = nobody ] || fail "/srv/data/f is not owned by nobody"
echo right
