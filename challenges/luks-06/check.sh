#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(cryptsetup luksDump /dev/vda | awk '$1 == "cipher:" { print $2; exit }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the cipher of /dev/vda"
echo right
