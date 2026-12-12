#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -e secrets.env ] || fail "secrets.env was deleted from disk"
git ls-files --error-unmatch secrets.env >/dev/null 2>&1 && fail "secrets.env is still tracked"
[ -z "$(git diff --cached --name-only)" ] || fail "commit the change"
echo right
