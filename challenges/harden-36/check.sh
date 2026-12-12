#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
list=$(systemd-analyze security --no-pager 2>/dev/null | awk 'NR > 1 && $2 ~ /^[0-9.]+$/ { print $2, $1 }')
low=$(echo "$list" | sort -n | head -1 | cut -d' ' -f1)
got=$(cat out.txt 2>/dev/null)
[ -n "$got" ] && echo "$list" | grep -qx "$low $got" || fail "out.txt does not name a service with the lowest score ($low)"
echo right
