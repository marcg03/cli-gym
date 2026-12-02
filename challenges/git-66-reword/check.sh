#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git log --format=%s | tr "\n" "|")" = "Add a TODO for retries|Use the production database|Pass the timeout through|Write the install notes|Point the database at staging|Add a login timeout|Start the project|" ] || fail "the history is: $(subjects)"
echo right
