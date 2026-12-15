#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
r=$(ip route show 192.168.50.0/24)
[ "$(echo $r)" = "192.168.50.0/24 via 10.1.2.254 dev lo" ] || fail "the route is: ${r:-(none)}"
echo right
