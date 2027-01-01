#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
want=$(lsblk -dn -o NAME)
[ -n "$want" ] || fail "lsblk sees no disks: the drill's VM is broken, please report it"
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$want" ] && { echo right; exit 0; }
echo "failed: out.txt does not hold exactly the top-level device names"
diff <(echo "$want") out.txt | head -n 8
exit 1
