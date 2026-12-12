#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
prop SystemCallErrorNumber | grep -qE '^(EPERM|1)$' || fail "SystemCallErrorNumber is not EPERM"
prop SystemCallFilter | grep -q sethostname || fail "the filter no longer covers sethostname"
[ "$(hostname)" != app-host ] || fail "app renamed the machine"
echo right
