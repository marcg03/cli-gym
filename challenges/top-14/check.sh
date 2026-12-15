#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ "$(cat out.txt 2>/dev/null)" = "$(pid_of indexer)" ] || fail "out.txt holds: $(cat out.txt 2>/dev/null)"
echo right
