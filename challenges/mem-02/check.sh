#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(fincore -nbo RES /data/big | tr -d ' ')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold how much of /data/big is cached"
echo right
