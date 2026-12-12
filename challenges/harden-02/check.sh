#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
inside touch /var/.gym-probe 2>/dev/null && { rm -f /var/.gym-probe; fail "app can still write /var"; }
[ "$(prop ProtectSystem)" = strict ] || fail "ProtectSystem is not strict"
echo right
