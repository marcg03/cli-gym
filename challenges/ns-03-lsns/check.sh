#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(lsns -t net -n -o NS,PID | awk -v h="$(readlink /proc/1/ns/net | tr -dc 0-9)" '$1 != h { print $2 }' | head -1)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the PID of the process in its own network namespace"
echo right
