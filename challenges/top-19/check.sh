#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
p=$(pid_of cruncher)
[ -n "$p" ] || fail "the cruncher is gone: it should keep running"
ni=$(ps -o ni= -p "$p" | tr -d ' ')
[ "$ni" = 10 ] || fail "the cruncher's nice value is $ni"
echo right
