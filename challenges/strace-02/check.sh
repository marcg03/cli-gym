#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty or missing"
grep -v -e "execve(" -e "+++ exited" -e "^[0-9]* *--- SIG" -e "resumed" out.txt | grep -q . && fail "trace only execve"
[ "$(grep "execve(" out.txt | awk "{print \$1}" | sort -u | wc -l)" -ge 3 ] || fail "child processes are not traced"
[ -s culprit.txt ] || fail "culprit.txt is empty or missing"
# The program may be written with its full path.
got=$(xargs -a culprit.txt 2>/dev/null | sed 's|^[^ ]*/||')
[ "$got" = "grep -q COMMIT /tmp/dumps/invoices.sql" ] || fail "culprit.txt is not the command that failed"
echo right
