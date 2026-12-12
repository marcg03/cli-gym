#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git --git-dir=/tmp/server.git log -1 --format=%s fix-login)" = "Retry the login three times" ] || fail "the server still has: $(git --git-dir=/tmp/server.git log -1 --format=%s fix-login)"
typed "force-with-lease" || fail "use the safe kind of force"
echo right
