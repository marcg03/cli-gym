#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f binds.sh ] || fail "binds.sh does not exist"
grep -q '/dev/' binds.sh && fail "binds.sh names a device"
dev=$(findmnt -n -o SOURCE /persist)
want=$(findmnt -rn -S "$dev" -o TARGET,FSROOT | awk '$2 != "/" { print $1 }' | sort)
got=$(bash binds.sh 2>/dev/null | sort)
[ -n "$got" ] || fail "binds.sh prints nothing"
[ "$got" = "$want" ] || fail "binds.sh does not print the folders bound from /persist's device"
echo right
