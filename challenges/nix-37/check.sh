#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is missing or empty"
got=$(cat out.txt)
rev=$(jq -r .nodes.helpers.locked.rev app/flake.lock)
[ "$rev" = "$(git -C helpers rev-parse HEAD~1)" ] || fail "app/flake.lock was changed"
at() { nix flake metadata --json "git+file://$PWD/helpers?rev=$1" 2>/dev/null | jq -r .path; }
[ "$got" != "$(at "$(git -C helpers rev-parse HEAD)")" ] || fail "that is the newest helpers, not the commit app pins"
[ "$got" = "$(at "$rev")" ] || fail "out.txt does not hold the store path of helpers' source"
nix-store --check-validity "$got" 2>/dev/null || fail "the path is right, but the source isn't in the store yet"
echo right
