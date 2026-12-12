#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
img=/run/booted-system/initrd
if file -L "$img" | grep -q Zstandard; then dec() { zstd -dc < "$img"; }; else dec() { zcat -f < "$img" 2>/dev/null || xz -dc < "$img"; }; fi
target=$(dec | cpio -tv 2>/dev/null | awk '($9 == "init" || $9 == "./init") && $10 == "->" { print $11 }')
[ -n "$target" ] || fail "could not find /init in the initrd (this is a bug in the drill)"
[ "$(cat out.txt 2>/dev/null)" = "$(basename "$target")" ] || fail "out.txt does not hold the file name /init points to"
echo right
