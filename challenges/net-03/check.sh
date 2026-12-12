#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(ip route show 172.30.0.0/16 | awk '{ print $3 }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the gateway for 172.30.0.0/16"
echo right
