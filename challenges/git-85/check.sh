#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ -x .git/hooks/commit-msg ] || fail ".git/hooks/commit-msg is missing or not executable"
rm -rf /tmp/hk && cp -r . /tmp/hk && cd /tmp/hk
git commit -q --allow-empty -m "fix stuff" >/dev/null 2>&1 && fail "a message without a ticket went through"
git commit -q --allow-empty -m "SHOP-42: fix stuff" >/dev/null 2>&1 || fail "a message with a ticket was blocked"
echo right
