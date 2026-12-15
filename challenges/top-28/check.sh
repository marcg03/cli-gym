#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -z "$(pid_of indexer)" ] || fail "the indexer, holding the most memory, still runs"
[ -n "$(pid_of cruncher)" ] || fail "the cruncher was stopped instead"
echo right
