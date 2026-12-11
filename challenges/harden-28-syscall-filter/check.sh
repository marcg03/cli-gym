#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
f=$(prop SystemCallFilter)
echo "$f" | grep -qw read || fail "app has no allow list of system calls"
echo "$f" | grep -qw reboot && fail "app may still call reboot"
echo right
