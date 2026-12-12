#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
rm -f /run/app.probe; sleep 3
probe=$(cat /run/app.probe 2>/dev/null)

echo "$probe" | grep -q 'Address family' || fail "app can still open IP sockets"
echo right
