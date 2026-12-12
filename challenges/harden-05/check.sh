#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ "$(prop RuntimeDirectory)" = app ] || fail "RuntimeDirectory is not app"
[ -d /run/app ] || fail "/run/app is missing while app runs"
systemctl stop app; gone=yes; [ -d /run/app ] && gone=no; systemctl start app
[ $gone = yes ] || fail "/run/app stays after app stops"
echo right
