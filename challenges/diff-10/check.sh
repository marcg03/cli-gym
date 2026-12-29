#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
# Applies your fix.patch with git to a fresh copy of the config, and compares
# the result with what the original patch does to it.
fail() { echo "failed: $1"; exit 1; }

[ -f fix.patch ] || fail "fix.patch does not exist"
mine=$PWD/fix.patch
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/repo/config" || exit 1
cat "$CHALLENGE/start/config/app.conf" > "$tmp/repo/config/app.conf"
cat "$CHALLENGE/start/config/app.conf" > "$tmp/want"
patch -s "$tmp/want" < "$CHALLENGE/start/fix.patch" || exit 1

cd "$tmp/repo" && git init -q -b main || exit 1
git apply "$mine" || fail "git apply fix.patch does not work"
cmp -s config/app.conf "$tmp/want" || fail "fix.patch applies, but does not make your colleague's changes to config/app.conf"
[ "$(find . -path ./.git -prune -o -type f -print)" = ./config/app.conf ] || fail "fix.patch also changes other files"
echo right
