#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(git rev-list --count HEAD)" = 4 ] || fail "the history changed: leave it, the change is for the next commit"
want=$(git rev-parse stable:src)
idx=$(git write-tree --prefix=src/ 2>/dev/null)
[ "$idx" = "$want" ] || { echo "failed: the staging area's src is not the one of stable:"; git diff --cached --stat stable -- src | sed 's/^/  /'; exit 1; }
git diff --quiet -- src || fail "src in the working folder differs from what's staged"
[ -z "$(git ls-files -o --exclude-standard src)" ] || fail "src has files that stable didn't have: $(git ls-files -o src | tr '\n' ' ')"
git diff --cached --quiet HEAD -- README.md || fail "README.md should stay as it is"
echo right
