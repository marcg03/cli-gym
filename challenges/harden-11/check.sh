#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
[ -e /dev/kmsg ] || fail "the machine has no /dev/kmsg"
inside test -e /dev/kmsg && fail "app still sees the machine's devices, like /dev/kmsg"
inside test -e /dev/null || fail "app has no /dev/null"
echo right
