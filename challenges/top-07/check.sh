#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '^top - ' out.txt || fail "out.txt is not a top snapshot"
pool=$(pid_of pool)
for t in /proc/"$pool"/task/*; do
  tid=${t##*/}
  rows | awk -v t="$tid" '$1==t {f=1} END {exit !f}' || fail "thread $tid of pool has no row"
done
echo right
