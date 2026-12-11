#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(systemctl show -p MainPID --value vault)
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$(nsenter -t "$pid" -m cat /tmp/key)" ] || fail "out.txt does not hold vault's key"
echo right
