#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(busctl get-property org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager Version | sed 's/^s "//; s/"$//')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the manager's Version"
echo right
