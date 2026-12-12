#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(findmnt -n -o FSTYPE /run/gym-net 2>/dev/null)" = nsfs ] || fail "/run/gym-net does not hold a namespace"
[ "$(nsenter --net=/run/gym-net readlink /proc/self/ns/net)" != "$(readlink /proc/1/ns/net)" ] || fail "/run/gym-net is the machine's own network"
echo right
