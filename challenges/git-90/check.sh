#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
rm -rf ~/work/probe && mkdir -p ~/work/probe && cd ~/work/probe && git init -q
[ "$(git config user.email)" = sam@company.example ] || fail "a repository in ~/work does not get the work email"
rm -rf ~/work/probe
echo right
