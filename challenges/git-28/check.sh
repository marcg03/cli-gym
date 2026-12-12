#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(cat config.ini)" = "$(git show $(git rev-list --max-parents=0 HEAD):config.ini)" ] || fail "config.ini is not the first version"
[ "$(git rev-list --count HEAD)" = 7 ] || fail "the history changed"
echo right
