#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(nix eval .#answer 2>/dev/null)" = 63 ] || fail "the flake still uses the old helpers"
[ "$(git rev-list --count HEAD)" = 2 ] || fail "expected exactly one new commit after \"Add answer flake\""
[ "$(git diff --name-only HEAD~1 HEAD)" = flake.lock ] || fail "the new commit should change only flake.lock"
git log -1 --format=%B | grep -q "^• Updated input 'helpers':" || fail "the commit message doesn't have Nix's summary of the lock change"
git diff --quiet HEAD -- flake.lock || fail "flake.lock has changes that aren't committed"
echo right
