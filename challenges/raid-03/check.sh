#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(mdadm --detail /dev/md0 | awk '/faulty/ { print $NF }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the failed disk"
echo right
