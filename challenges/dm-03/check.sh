#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

dmsetup table data | grep -q error && fail "data's table still has an error target"
dd if=/dev/mapper/data of=/dev/null bs=1M iflag=direct status=none 2>/dev/null || fail "reading /dev/mapper/data still fails"
[ "$(blockdev --getsz /dev/mapper/data)" = "$(blockdev --getsz /dev/vda)" ] || fail "data is not the size of vda"
echo right
