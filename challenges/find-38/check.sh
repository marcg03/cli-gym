#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
for f in report.txt summary.txt -notes.txt; do
  [ -e "inbox/$f" ] || fail "inbox/$f is gone too"
done
n=$(find inbox -mindepth 1 -printf x | wc -c)
[ "$n" = 3 ] || fail "inbox still holds $n entries"
echo right
