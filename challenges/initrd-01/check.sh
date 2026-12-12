#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

# Read through stdin: zstd ignores symlinked file arguments without -f.
img=/run/booted-system/initrd
if file -L "$img" | grep -q Zstandard; then
  want=$(zstd -dc < "$img" | cpio -t 2>/dev/null | grep -c '\.ko')
else
  want=$( (zcat -f < "$img" 2>/dev/null || xz -dc < "$img") | cpio -t 2>/dev/null | grep -c '\.ko')
fi
[ "${want:-0}" -gt 0 ] || fail "could not read the initrd (this is a bug in the drill)"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the number of modules in the initrd"
echo right
