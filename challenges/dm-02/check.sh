#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

n=$(blockdev --getsz /dev/vda)
t=$(dmsetup table half 2>/dev/null) || fail "there is no device-mapper device half"
want="0 $((n / 2)) linear $(lsblk -ndo MAJ:MIN /dev/vda | tr -d ' ') 0"
[ "$t" = "$want" ] || fail "half's table is '$t', not the first half of vda"
echo right
