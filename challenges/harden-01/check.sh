#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
touch /tmp/.gym-probe
inside test -e /tmp/.gym-probe && fail "app still sees the machine's /tmp"
[ "$(prop PrivateTmp)" = yes ] || fail "PrivateTmp is not set"
echo right
