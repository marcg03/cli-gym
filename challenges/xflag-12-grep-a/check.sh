#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -f out.txt ] || fail "out.txt does not exist yet"
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
(cd "$w" && bash "$CHALLENGE/init.sh" && bash "$CHALLENGE/solution.sh") >/dev/null 2>&1
cmp -s out.txt "$w/out.txt" || fail "out.txt doesn't have the two lines with key= (try cat -v out.txt)"
echo right
