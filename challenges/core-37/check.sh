#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
bt=$(gdb -q -batch -iex 'set debug-file-directory /root/debug' -ex bt ./route core 2>/dev/null)
echo "$bt" | grep -q 'in geo_dist (' || fail "gdb does not find the library's debug info"
echo "$bt" | grep -q 'in route_length (' || fail "gdb does not find route's debug info"
echo right
