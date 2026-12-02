#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(pkaction --verbose --action-id org.freedesktop.systemd1.manage-units | awk -F': *' '/implicit active/ { print $2 }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the implicit active authorization"
echo right
