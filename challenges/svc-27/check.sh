#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
[ "$(act alpha)" = active ] || fail "alpha should run"
[ "$(systemctl show -p ActiveEnterTimestampMonotonic --value alpha)" != "$(cat /run/alpha.t0)" ] || fail "alpha has not been restarted"
[ "$(act beta)" = inactive ] || fail "beta was stopped and should stay stopped"
echo right
