#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '^top - ' out.txt || fail "out.txt is not a top snapshot"
rows | grep -q . || fail "no processes listed"
other=$(rows | awk '$2 != "alice" {print $2}' | sort -u | tr '\n' ' ')
[ -z "$other" ] || fail "processes of other users are listed: $other"
echo right
