#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

res=$(fincore -nbo RES /data/big | tr -d ' ')
[ "$res" = 0 ] || fail "$res bytes of /data/big are still cached (see fincore)"
echo right
