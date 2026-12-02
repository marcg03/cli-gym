#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(file -L /run/booted-system/initrd | grep -q Zstandard && zstd -dc /run/booted-system/initrd | cpio -t 2>/dev/null | grep -c '\.ko' \
  || (zcat -f /run/booted-system/initrd 2>/dev/null || xz -dc /run/booted-system/initrd) | cpio -t 2>/dev/null | grep -c '\.ko')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the number of modules in the initrd"
echo right
