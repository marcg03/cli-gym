#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ "$(prop StateDirectory)" = app ] || fail "StateDirectory is not app"
[ "$(stat -c %U /var/lib/app 2>/dev/null)" = appuser ] || fail "/var/lib/app is not owned by appuser"
sleep 3
[ -n "$(find /var/lib/app/beat -newermt '3 seconds ago' 2>/dev/null)" ] || fail "app does not write /var/lib/app/beat"
echo right
