#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -e src ] && fail "src/ is still checked out"
[ -e tests ] && fail "tests/ is still checked out"
[ -f docs/api/index.md ] || fail "docs/ is missing"
[ -f README.md ] || fail "README.md is missing"
echo right
