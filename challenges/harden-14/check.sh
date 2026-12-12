#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
grep -q '4294967295' /proc/$pid/uid_map && fail "app shares the machine's user namespace"
[ "$(prop PrivateUsers)" = yes ] || fail "PrivateUsers is not yes"
echo right
