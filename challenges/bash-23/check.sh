#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(bash report.sh)" = "0 files" ] || fail "with no csv files it prints: $(bash report.sh)"
t=$(mktemp -d); cp report.sh "$t"; mkdir "$t/incoming"; touch "$t/incoming/a.csv" "$t/incoming/b.csv"
[ "$(cd "$t" && bash report.sh)" = "2 files" ] || fail "with 2 csv files it prints: $(cd "$t" && bash report.sh)"
echo right
