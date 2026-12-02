#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

a=no; [ -d /sys/module/veth ] && a=yes
b=no; [ -d /sys/module/bridge ] && b=yes
[ "$(cat out.txt 2>/dev/null)" = "$(printf '%s\n%s' $a $b)" ] || fail "out.txt is not two lines, yes or no for veth then for bridge, matching lsmod"
echo right
