#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ "$(git branch --show-current)" = release ] || fail "you are on $(git branch --show-current), not release"
[ "$(subj)" = "Fix the tax rounding" ] || fail "release's last commit is: $(subj)"
orig=$(git log main --format=%H --grep='Fix the tax rounding')
git log -1 --format=%B | grep -qx "(cherry picked from commit $orig)" || fail "the message doesn't name the original commit"
[ "$(git show HEAD:tax.py)" = "RATE = 0.21" ] || fail "tax.py is not right"
echo right
