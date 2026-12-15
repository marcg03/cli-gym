#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(ip route get 172.20.1.1)
[ "$(cat out.txt)" = "$want" ] || { echo "failed: out.txt doesn't hold the kernel's answer yet. It holds:"; cat out.txt; exit 1; }
echo right
