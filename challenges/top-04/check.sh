#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '^top - ' out.txt || fail "out.txt is not a top snapshot"
n=$(grep -c '^top - ' out.txt)
[ "$n" = 4 ] || fail "out.txt holds $n snapshots, not 4"
secs() { awk -F'[ :]+' '{print $3*3600 + $4*60 + $5}'; }
first=$(grep '^top - ' out.txt | head -1 | secs)
last=$(grep '^top - ' out.txt | tail -1 | secs)
[ $((last - first)) -le 3 ] || fail "the snapshots span $((last - first)) seconds; half a second apart they span less than 2"
echo right
