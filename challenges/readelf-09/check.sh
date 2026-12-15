#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(readelf -p .comment app | sed -n 's/^ *\[ *[0-9a-f]*\] *//p' | grep '^GCC')
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(head -c 300 out.txt)"
echo right
