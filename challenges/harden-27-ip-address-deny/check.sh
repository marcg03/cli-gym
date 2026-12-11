#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

prop() { systemctl show -p "$1" --value app; }
systemctl is-active --quiet app || fail "app is $(systemctl is-active app)"
pid=$(systemctl show -p MainPID --value app)
inside() { nsenter -t "$pid" -m -- "$@"; }
prop IPAddressDeny | grep -q '0.0.0.0/0' || fail "app's traffic is not denied by default"
prop IPAddressAllow | grep -q '127.0.0.0/8' || fail "localhost is not allowed"
echo right
