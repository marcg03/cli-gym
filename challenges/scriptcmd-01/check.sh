#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f session.log ] || fail "session.log does not exist"
grep -q 'Script started' session.log || fail "session.log is not a script typescript"
grep -q inventory.txt session.log || fail "session.log does not show the output of ls"
grep -q 'Script done' session.log || fail "the recording is not finished: exit the recorded shell"
echo right
