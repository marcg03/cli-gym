#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(sed -n 's/^hosts:[[:space:]]*//p' /etc/nsswitch.conf)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the hosts sources"
echo right
