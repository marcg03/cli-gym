#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(findmnt -rn -O ro -o TARGET | sort)
[ -n "$(cat out.txt 2>/dev/null)" ] || fail "out.txt is empty"
[ "$(sort out.txt)" = "$want" ] || fail "out.txt does not list the read-only mount points"
echo right
