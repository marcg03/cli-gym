#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -f out.txt ] || fail "out.txt does not exist yet"
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
(cd "$w" && HOME="$w" bash "$CHALLENGE/init.sh" && HOME="$w" bash "$CHALLENGE/solution.sh") >/dev/null 2>&1 || fail "the reference solution failed"
if true; then cmp -s <(sort "$w/out.txt") <(sort out.txt); else cmp -s "$w/out.txt" out.txt; fi || {
  echo "failed: out.txt is not right yet"
  echo "  expected (as shown by od -c):"; od -c "$w/out.txt" | sed 's/^/    /'
  echo "  got:"; od -c out.txt | sed 's/^/    /'; exit 1; }
echo right
