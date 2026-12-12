#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -f list ] || fail "list does not exist yet"
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
(cd "$w" && HOME="$w" bash "$CHALLENGE/init.sh" && HOME="$w" bash "$CHALLENGE/solution.sh") >/dev/null 2>&1 || fail "the reference solution failed"
if false; then cmp -s <(sort "$w/list") <(sort list); else cmp -s "$w/list" list; fi || {
  echo "failed: list is not right yet"
  echo "  expected (as shown by od -c):"; od -c "$w/list" | sed 's/^/    /'
  echo "  got:"; od -c list | sed 's/^/    /'; exit 1; }
echo right
