#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(awk -F: '$1 == "alice" { print $2 }' /etc/subuid)
[ "$(cat /home/alice/out.txt 2>/dev/null)" = "$want" ] || fail "/home/alice/out.txt does not hold the uid that uid 1 maps to"
echo right
