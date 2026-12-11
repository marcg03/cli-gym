#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ -n "$(ls -A /srv)" ] || fail "/srv lost its files on the machine"
[ -z "$(inside ls -A /srv)" ] || fail "app still sees files in /srv"
[ "$(inside findmnt -n -o FSTYPE /srv)" = tmpfs ] || fail "/srv is not a tmpfs for app"
inside touch /srv/.gym-probe 2>/dev/null && fail "app can write /srv"
echo right
