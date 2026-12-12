#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
uid=$(awk '/^Uid:/ { print $2 }' /proc/$pid/status)
[ "$uid" -ge 61184 ] && [ "$uid" -le 65519 ] || fail "app runs as uid $uid, not a dynamic user"
grep -q "^app:" /etc/passwd && fail "app is a user in /etc/passwd"
echo right
