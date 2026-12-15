#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q 'ssh' report.sh || fail "report.sh should still use ssh"
[ "$(cat out.txt)" = "$(printf 'localhost ops\n127.0.0.1 ops\n127.0.0.2 ops')" ] || { echo "failed: out.txt should have one line per host. It holds:"; cat out.txt; exit 1; }
echo right
