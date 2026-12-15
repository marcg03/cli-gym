#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
rows() { awk '/^ *PID /{p=1; next} p && NF' "${1:-out.txt}"; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '^top - ' out.txt || fail "out.txt is not a top snapshot"
grep -qF '/tmp/zoo/worker 4343' out.txt || fail "the command line of worker 4343 is not in it whole"
grep -qF 'b = bytearray(64 << 20); time.sleep(1e9)' out.txt || fail "the indexer's command line is cut"
echo right
