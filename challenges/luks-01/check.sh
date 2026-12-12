#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(for d in /dev/vda /dev/vdb; do cryptsetup isLuks $d && echo $d; done)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not name the encrypted disk"
echo right
