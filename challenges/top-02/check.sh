#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '^top - ' out.txt || fail "out.txt is not a top snapshot"
first=$(rows | awk 'NR==1 {print $1}')
[ "$first" = "$(pid_of indexer)" ] || fail "the first process is PID $first, not the one holding the most memory"
echo right
