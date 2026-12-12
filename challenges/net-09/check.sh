#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(systemctl show -p MainPID --value web)
want=$(ss -Hltnp | grep "pid=$pid," | awk '{ print $4 }' | sed 's/.*://' | head -1)
[ -n "$want" ] || fail "web is not listening yet: wait a second"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold web's port"
echo right
