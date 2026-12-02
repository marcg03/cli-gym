#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ip netns exec red ip -4 -o addr 2>/dev/null | grep -q 'inet 10.20.0.2/24' || fail "10.20.0.2/24 is not inside the namespace red"
ping -c1 -W1 10.20.0.2 >/dev/null 2>&1 || fail "the host can't ping 10.20.0.2"
echo right
