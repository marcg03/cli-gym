#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '^top - ' out.txt || fail "out.txt is not a top snapshot"
rows | awk -v p="$(pid_of cruncher)" '$1==p {f=1} END {exit !f}' || fail "the busy cruncher process is missing"
for n in indexer pool 'worker 4242'; do
  p=$(pid_of "$n")
  ! rows | awk -v p="$p" '$1==p {f=1} END {exit !f}' || fail "idle $n is still listed"
done
echo right
