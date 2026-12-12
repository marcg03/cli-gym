#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(ls /sys/class/net | sort)
[ "$(sort out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list the interfaces"
echo right
