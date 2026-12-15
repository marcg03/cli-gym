#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '^top - ' out.txt || fail "out.txt is not a top snapshot"
cmd=$(rows | awk -v p="$(pid_of indexer)" '$1==p {print $12}')
[ -n "$cmd" ] || fail "the indexer process is not in the snapshot"
case $cmd in /*) ;; *) fail "the indexer row shows \"$cmd\", its short name";; esac
echo right
