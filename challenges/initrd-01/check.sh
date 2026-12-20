#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

# 3cpio lists every archive in the file: the early microcode one and the main one.
want=$(3cpio -t /run/booted-system/initrd 2>/dev/null | grep -c '\.ko')
[ "${want:-0}" -gt 0 ] || fail "could not read the initrd (this is a bug in the drill)"
got=$(cat out.txt 2>/dev/null)
[ "$got" = 0 ] && fail "out.txt says 0: that is what the first archive in the file holds, not the whole initrd"
[ "$got" = "$want" ] || fail "out.txt does not hold the number of modules in the initrd"
echo right
