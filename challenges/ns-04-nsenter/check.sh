#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(systemctl show -p MainPID --value isolated)
want=$(nsenter -t "$pid" -n ip -o link | awk -F': ' '{ sub(/@.*/, "", $2); print $2 }' | sort)
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list the interfaces inside isolated's namespace"
echo right
