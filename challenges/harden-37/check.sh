#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
s=$(systemd-analyze security app 2>/dev/null | grep -o 'Overall exposure level.*' | grep -oE '[0-9]+\.[0-9]+')
awk -v s="$s" 'BEGIN { exit !(s < 5) }' || fail "app's score is $s"
n=$(wc -l < /var/lib/app/log 2>/dev/null || echo 0); sleep 3
[ "$(wc -l < /var/lib/app/log 2>/dev/null || echo 0)" -gt "$n" ] || fail "app no longer writes /var/lib/app/log"
echo right
