#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git --git-dir=/tmp/server.git log -1 --format=%s fix-login 2>/dev/null)" = "Retry the login" ] || fail "the server has no fix-login branch with your commit"
[ "$(git rev-parse --abbrev-ref fix-login@{upstream} 2>/dev/null)" = origin/fix-login ] || fail "fix-login does not track origin/fix-login"
echo right
