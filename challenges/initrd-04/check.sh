#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(3cpio -t "/boot/initramfs-$(uname -r).img" 2>/dev/null | grep -c '\.ko')
[ "${want:-0}" -gt 0 ] || fail "could not read the running kernel's initrd (this is a bug in the drill)"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the number of modules in the running kernel's initrd"
echo right
