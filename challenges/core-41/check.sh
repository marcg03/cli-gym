#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(id=$(gym-toolchain eu-unstrip -n --core core | awk '$NF ~ /\/walk$/ {print $2}' | cut -d@ -f1); [ -n "$id" ] && echo "debug/.build-id/${id:0:2}/${id:2}.debug")
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(head -c 300 out.txt)"
echo right
