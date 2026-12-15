#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(b=$(gdb -q -batch -ex 'info proc mappings' ./walk core 2>/dev/null | awk '$5 ~ /\/walk$/ {print $1; exit}'); gdb -q -batch -ex "p/x \$pc - $b" ./walk core 2>/dev/null | sed -n 's/^[$]1 = //p')
[ "$(cat out.txt)" = "$want" ] || fail "out.txt holds: $(head -c 300 out.txt)"
echo right
