#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
cp work.sh "$w/" || fail "work.sh is missing"
printf 'a 1\nb 2\n' > "$w/report.txt"
(cd "$w" && bash work.sh >/dev/null 2>&1) && fail "work.sh should still fail when report.txt has no total"
[ -e "$w/work.tmp" ] && fail "work.tmp is still left behind when the script fails"
printf 'a 1\ntotal 3\n' > "$w/report.txt"
(cd "$w" && bash work.sh >/dev/null 2>&1) || fail "work.sh should succeed when report.txt has a total"
[ -e "$w/work.tmp" ] && fail "work.tmp is left behind when the script succeeds"
[ "$(cat "$w/summary.txt" 2>/dev/null)" = "total 3" ] || fail "work.sh should still write summary.txt"
echo right
