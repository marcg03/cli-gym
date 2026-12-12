#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
git config -f .gitmodules submodule.vendor/textlib.path >/dev/null 2>&1 || fail ".gitmodules has no vendor/textlib"
[ -f vendor/textlib/text.py ] || fail "vendor/textlib is empty"
[ -z "$(git status --porcelain)" ] || fail "commit it"
echo right
